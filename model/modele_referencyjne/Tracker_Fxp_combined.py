import os
from torchvision.transforms.functional import gaussian_blur
from ShapedLoader_fixed_point_numbers import ShapeLoader
import numpy as np
import cv2
import time
import torch
from fxpmath import Fxp


# usuwanie dystorsji, wariancja, 1 czas ref, gradient ascent, bilinear voting
class Tracker:

    def __init__(self, pathEvents, pathCalib, device, batch_size, initialROI, startTime):
        self.path = pathEvents
        self.shape_loader = ShapeLoader(pathEvents, pathCalib, startTime)
        self.shape_loader.load_events()
        self.height, self.width = self.shape_loader.sensor_shape
        self.current_index = 0
        self.device = device
        self.batch_size = batch_size
        self.ROI_comp = initialROI
        self.ROI_fxp = Fxp(initialROI, signed=True, n_word=64, n_frac=32)
        self.numberParameters = 2  # vx, vy
        self.maxIterations = 200
        self.blurSigma = 0
        self.saved_iwe_deriv_warped = False

    def process_events(self):
        # Get the events between the specified indices
        flow_fxp = Fxp(np.zeros(self.numberParameters), signed=True, n_word=64, n_frac=32)
        flow_comp = torch.zeros(self.numberParameters, dtype=torch.float64, device=torch.device(self.device))
        while self.current_index < self.shape_loader.num_events:
            events_fxp = self.shape_loader.get_events_fxp(
                self.current_index,
                self.current_index + self.batch_size
            )
            events_comp = self.shape_loader.get_events(
                self.current_index,
                self.current_index + self.batch_size
            )
            events_diff = np.abs(np.array(events_fxp['t'], dtype=np.float64) - events_comp[:, 0]).sum()
            events_comp = torch.from_numpy(events_comp).to(dtype=torch.float64, device=torch.device(self.device))
            self.current_index += self.batch_size
            # print(f"[DEBUG] Batch {len(events)} total events")

            # Select events within the ROI
            x_comp, y_comp, w, h = self.ROI_comp
            x_fxp, y_fxp, w_fxp, h_fxp = self.ROI_fxp
            
            mask_x_fxp = (events_fxp['x'] >= x_fxp) & (events_fxp['x'] < x_fxp + w)
            mask_y_fxp = (events_fxp['y'] >= y_fxp) & (events_fxp['y'] < y_fxp + h)

            mask_x_comp = (events_comp[:, 1] >= x_comp) & (events_comp[:, 1] < x_comp + w)
            mask_y_comp = (events_comp[:, 2] >= y_comp) & (events_comp[:, 2] < y_comp + h)
            mask_xy_comp = mask_x_comp & mask_y_comp
            mask_xy_comp_np = mask_xy_comp.cpu().numpy()

            # eventsROI_fxp = {
            #     't': events_fxp['t'][mask_x_fxp & mask_y_fxp],
            #     'x': events_fxp['x'][mask_x_fxp & mask_y_fxp],
            #     'y': events_fxp['y'][mask_x_fxp & mask_y_fxp],
            #     'p': events_fxp['p'][mask_x_fxp & mask_y_fxp]
            # }
            eventsROI_fxp = {
                't': events_fxp['t'][mask_xy_comp_np],
                'x': events_fxp['x'][mask_xy_comp_np],
                'y': events_fxp['y'][mask_xy_comp_np],
                'p': events_fxp['p'][mask_xy_comp_np]
            }
            eventsROI_comp = events_comp[mask_xy_comp]

            # print(f"[DEBUG] Batch : {len(eventsROI)} events in ROI")
            if len(eventsROI_fxp["t"]) == 0:
                print("No events in the ROI!")
                continue

            flow_fxp, flow_comp = self.optimize(eventsROI_fxp, eventsROI_comp, flow_fxp, flow_comp, maxIterations=self.maxIterations)

            # Obliczamy koszt dla oryginalnych zdarzeń
            flow_zero_fxp = Fxp(np.zeros(self.numberParameters), signed=True, n_word=64, n_frac=32)
            flow_zero_comp = torch.zeros(self.numberParameters, dtype=torch.float64, device=torch.device(self.device))
            costOriginal_fxp, costOriginal_comp, gradOriginal_fxp, gradOriginal_comp = self.calculate_cost(eventsROI_fxp, eventsROI_comp, flow_zero_fxp, flow_zero_comp)

            # Obliczamy koszt dla zdarzeń po przekształceniu flow
            costWarped_fxp, costWarped_comp, gradWarped_fxp, gradWarped_comp = self.calculate_cost(eventsROI_fxp, eventsROI_comp, flow_fxp, flow_comp)

            # Wyświetlamy wartości wariancji (Fxp -> float dla debug)
            print(f"Cost Original Fxp: {costOriginal_fxp}, Cost Warped Fxp: {costWarped_fxp}")
            print(f"Cost Original Comp: {costOriginal_comp}, Cost Warped Comp: {costWarped_comp}")

            # Obliczamy IWE dla wyświetlenia
            iweOriginal_fxp, iweOriginal_comp, _, _  = self.calculate_iwe_and_iwe_deriv(events_fxp, events_comp)
            warped_events, warped_events_comp, _, _ = self.warp_events(events_fxp, events_comp, flow_fxp, flow_comp, reference=0.5)
            iweWarpedMiddle_fxp, iweWarpedMiddle_comp, _, _ = self.calculate_iwe_and_iwe_deriv(warped_events, warped_events_comp)

            # Update ROI na podstawie flow (Fxp -> float)
            ts_comp = eventsROI_comp[:, 0]

            maxTs_comp = ts_comp[-1]
            minTs_comp = ts_comp[0]
            tSpan_comp = maxTs_comp - minTs_comp

            # x += flow[0].item() * tSpan
            # y += flow[1].item() * tSpan
            x_comp += flow_comp[0].item() * tSpan_comp/1024
            y_comp += flow_comp[1].item() * tSpan_comp/1024
            oldROI_comp = self.ROI_comp
            self.ROI_comp = (x_comp, y_comp, w, h)

            ts_fxp = eventsROI_fxp['t']
            maxTs_fxp = ts_fxp[-1]
            minTs_fxp = ts_fxp[0]
            tSpan_fxp = maxTs_fxp - minTs_fxp
            x_fxp += flow_fxp[0] * tSpan_fxp/1024
            y_fxp += flow_fxp[1] * tSpan_fxp/1024

            x_diff = np.abs(np.array(x_fxp, dtype=np.float64) - x_comp.cpu().numpy())
            y_diff = np.abs(np.array(y_fxp, dtype=np.float64) - y_comp.cpu().numpy())

            # Wyświetlamy obrazy
            self.display_iwe_roi(iweOriginal_comp, self.ROI_comp, oldROI_comp)
            self.display_iwe(iweWarpedMiddle_comp)

            # Czekamy na naciśnięcie klawisza
            key = cv2.waitKey(0)
            if key == 27:  # ESC
                break

    def warp_events(self, events, events_comp, flow, flow_comp, reference):

        ts = events['t']  # lista Fxp

        maxTs = ts[-1]  # 32c0u
        maxTs_comp = events_comp[-1, 0]  # float
        minTs = ts[0]  # 32c0u
        minTs_comp = events_comp[0, 0]  # float
        tSpan = maxTs - minTs  # 32c0u
        tSpan_comp = maxTs_comp - minTs_comp  # float
        self.tSpan = tSpan
        reference_fxp = Fxp(reference, signed=False, n_word=1, n_frac=1)

        tsRef = minTs + tSpan * reference_fxp
        tsRef = Fxp(tsRef, signed=True, n_word=32, n_frac=1)  # z31c0u
        tsRef_comp = minTs_comp + tSpan_comp * reference  # float

        dt = Fxp(ts - tsRef, signed=True, n_word=32, n_frac=11) / 1024  # 19c0u
        # dt = (ts - tsRef) / 1024
        dt = Fxp(dt, signed=True, n_word=20, n_frac=11)  # z18c0u
        dt_comp = (events_comp[:, 0] - tsRef_comp) / 1024  # float

        dt_np = np.array(dt, dtype=np.float64)
        dt_diff = np.abs(dt_np - dt_comp.cpu().numpy()).sum()

        x_warped = events['x'] - dt * flow[0]
        y_warped = events['y'] - dt * flow[1]
        x_warped = Fxp(x_warped, signed=False, n_word=42, n_frac=32)
        y_warped = Fxp(y_warped, signed=False, n_word=42, n_frac=32)
        x_warped_comp = events_comp[:, 1] - dt_comp * flow_comp[0]
        y_warped_comp = events_comp[:, 2] - dt_comp * flow_comp[1]

        x_warped_diff = np.abs(np.array(x_warped, dtype=np.float64) - x_warped_comp.cpu().numpy()).sum()
        y_warped_diff = np.abs(np.array(y_warped, dtype=np.float64) - y_warped_comp.cpu().numpy()).sum()

        warpedEvents = {"t": dt, "x": x_warped, "y": y_warped, "p": events['p']}
        warpedEvents_comp = events_comp.clone()
        warpedEvents_comp[..., 0] = dt_comp
        warpedEvents_comp[..., 1] = x_warped_comp
        warpedEvents_comp[..., 2] = y_warped_comp

        return warpedEvents, warpedEvents_comp, dt, dt_comp

    def calculate_iwe_and_iwe_deriv(self, events, events_comp, dt=None, dt_comp=None):
        if dt is None:
            dt = Fxp(np.zeros(len(events["t"])), signed=True, n_word=19, n_frac=0)
        if dt_comp is None:
            dt_comp = torch.zeros(len(events_comp), dtype=torch.float64, device=torch.device(self.device))
        dt_diff = np.abs(np.array(dt, dtype=np.float64) - dt_comp.cpu().numpy()).sum()

        # image = Fxp(np.zeros(int(self.height * self.width)), signed=False, n_word=32, n_frac=16)
        # image_deriv = Fxp(np.zeros((int(self.height * self.width), 2)), signed=True, n_word=48, n_frac=20)
        image_np = np.zeros(int(self.height * self.width), dtype=np.float64)
        image_deriv_np = np.zeros((int(self.height * self.width), 2), dtype=np.float64)

        image_comp = events_comp.new_zeros((self.height * self.width))
        image_deriv_comp = events_comp.new_zeros((self.height * self.width, 2))

        x_fxp = events['x']
        y_fxp = events['y']

        x_floor_fxp = Fxp(x_fxp, signed=False, n_word=10, n_frac=0)
        y_floor_fxp = Fxp(y_fxp, signed=False, n_word=10, n_frac=0)

        xy_floor_comp = torch.floor(events_comp[..., 1:3] + 1e-6)

        x_floor_np = np.array(x_floor_fxp, dtype=np.int32)
        y_floor_np = np.array(y_floor_fxp, dtype=np.int32)

        x_frac_fxp = x_fxp - x_floor_fxp
        y_frac_fxp = y_fxp - y_floor_fxp
        x_frac_fxp = Fxp(x_frac_fxp, signed=True, n_word=33, n_frac=32)
        y_frac_fxp = Fxp(y_frac_fxp, signed=True, n_word=33, n_frac=32)

        xy_frac_comp = events_comp[..., 1:3] - xy_floor_comp
        x_frac_comp = xy_frac_comp[..., 0]
        y_frac_comp = xy_frac_comp[..., 1]

        x_frac_diff = np.abs(np.array(x_frac_fxp, dtype=np.float64) - x_frac_comp.cpu().numpy()).sum()
        y_frac_diff = np.abs(np.array(y_frac_fxp, dtype=np.float64) - y_frac_comp.cpu().numpy()).sum()

        x_floor_comp = xy_floor_comp[..., 0]
        y_floor_comp = xy_floor_comp[..., 1]

        # inds0 = x_floor + y_floor * int(self.width)
        # inds1 = x_floor + (y_floor + 1) * int(self.width)
        # inds2 = (x_floor + 1) + y_floor * int(self.width)
        # inds3 = (x_floor + 1) + (y_floor + 1) * int(self.width)

        # inds_mask0 = (0 <= x_floor) * (x_floor < self.width) * (0 <= y_floor) * (y_floor < self.height)
        # inds_mask1 = (0 <= x_floor) * (x_floor < self.width) * (0 <= y_floor + 1) * (y_floor + 1 < self.height)
        # inds_mask2 = (0 <= x_floor + 1) * (x_floor + 1 < self.width) * (0 <= y_floor) * (y_floor < self.height)
        # inds_mask3 = (0 <= x_floor + 1) * (x_floor + 1 < self.width) * (0 <= y_floor + 1) * (y_floor + 1 < self.height)

        inds = np.concatenate([
            x_floor_np + y_floor_np * int(self.width),
            x_floor_np + (y_floor_np + 1) * int(self.width),
            (x_floor_np + 1) + y_floor_np * int(self.width),
            (x_floor_np + 1) + (y_floor_np + 1) * int(self.width)
        ])
        inds_mask = np.concatenate([
            (0 <= x_floor_np) * (x_floor_np < self.width) * (0 <= y_floor_np) * (y_floor_np < self.height),
            (0 <= x_floor_np) * (x_floor_np < self.width) * (0 <= y_floor_np + 1) * (y_floor_np + 1 < self.height),
            (0 <= x_floor_np + 1) * (x_floor_np + 1 < self.width) * (0 <= y_floor_np) * (y_floor_np < self.height),
            (0 <= x_floor_np + 1) * (x_floor_np + 1 < self.width) * (0 <= y_floor_np + 1) * (y_floor_np + 1 < self.height)], axis=-1)
        inds = (inds * inds_mask).astype(np.int64)

        inds_comp = torch.cat([
            x_floor_comp + y_floor_comp * int(self.width),
            x_floor_comp + (y_floor_comp + 1) * int(self.width),
            (x_floor_comp + 1) + y_floor_comp * int(self.width),
            (x_floor_comp + 1) + (y_floor_comp + 1) * int(self.width)
        ], dim=-1)
        inds_mask_comp = torch.cat([
            (0 <= x_floor_comp) & (x_floor_comp < self.width) & (0 <= y_floor_comp) & (y_floor_comp < self.height),
            (0 <= x_floor_comp) & (x_floor_comp < self.width) & (0 <= y_floor_comp + 1) & (y_floor_comp + 1 < self.height),
            (0 <= x_floor_comp + 1) & (x_floor_comp + 1 < self.width) & (0 <= y_floor_comp) & (y_floor_comp < self.height),
            (0 <= x_floor_comp + 1) & (x_floor_comp + 1 < self.width) & (0 <= y_floor_comp + 1) & (y_floor_comp + 1 < self.height)
        ], dim=-1)
        inds_comp = (inds_comp * inds_mask_comp).long()

        w_pos0_fxp = (1- x_frac_fxp) * (1 - y_frac_fxp)
        w_pos1_fxp = (1 - x_frac_fxp) * y_frac_fxp
        w_pos2_fxp = x_frac_fxp * (1 - y_frac_fxp)
        w_pos3_fxp = x_frac_fxp * y_frac_fxp
        w_pos0_fxp = Fxp(w_pos0_fxp, signed=False, n_word=32, n_frac=32)
        w_pos1_fxp = Fxp(w_pos1_fxp, signed=False, n_word=32, n_frac=32)
        w_pos2_fxp = Fxp(w_pos2_fxp, signed=False, n_word=32, n_frac=32)
        w_pos3_fxp = Fxp(w_pos3_fxp, signed=False, n_word=32, n_frac=32)

        w_pos0_comp = (1 - xy_frac_comp[..., 0]) * (1 - xy_frac_comp[..., 1])
        w_pos1_comp = (1 - xy_frac_comp[..., 0]) * xy_frac_comp[..., 1]
        w_pos2_comp = xy_frac_comp[..., 0] * (1 - xy_frac_comp[..., 1])
        w_pos3_comp = xy_frac_comp[..., 0] * xy_frac_comp[..., 1]

        w_pos0_diff = np.abs(np.array(w_pos0_fxp, dtype=np.float64) - w_pos0_comp.cpu().numpy()).sum()
        w_pos1_diff = np.abs(np.array(w_pos1_fxp, dtype=np.float64) - w_pos1_comp.cpu().numpy()).sum()
        w_pos2_diff = np.abs(np.array(w_pos2_fxp, dtype=np.float64) - w_pos2_comp.cpu().numpy()).sum()
        w_pos3_diff = np.abs(np.array(w_pos3_fxp, dtype=np.float64) - w_pos3_comp.cpu().numpy()).sum()
        w_pos_diff = w_pos0_diff + w_pos1_diff + w_pos2_diff + w_pos3_diff

        dx_pos0_fxp = -1 + y_frac_fxp
        dx_pos1_fxp = -y_frac_fxp
        dx_pos2_fxp = 1 - y_frac_fxp
        dx_pos3_fxp = y_frac_fxp
        dx_pos0_fxp = Fxp(dx_pos0_fxp, signed=True, n_word=33, n_frac=32)
        dx_pos1_fxp = Fxp(dx_pos1_fxp, signed=True, n_word=33, n_frac=32)
        dx_pos2_fxp = Fxp(dx_pos2_fxp, signed=True, n_word=33, n_frac=32)
        dx_pos3_fxp = Fxp(dx_pos3_fxp, signed=True, n_word=33, n_frac=32)

        dx_pos0_comp = -(1-xy_frac_comp[..., 1])
        dx_pos1_comp = -xy_frac_comp[..., 1]
        dx_pos2_comp = 1 - xy_frac_comp[..., 1]
        dx_pos3_comp = xy_frac_comp[..., 1]

        dx_pos0_diff = np.abs(np.array(dx_pos0_fxp, dtype=np.float64) - dx_pos0_comp.cpu().numpy()).sum()
        dx_pos1_diff = np.abs(np.array(dx_pos1_fxp, dtype=np.float64) - dx_pos1_comp.cpu().numpy()).sum()
        dx_pos2_diff = np.abs(np.array(dx_pos2_fxp, dtype=np.float64) - dx_pos2_comp.cpu().numpy()).sum()
        dx_pos3_diff = np.abs(np.array(dx_pos3_fxp, dtype=np.float64) - dx_pos3_comp.cpu().numpy()).sum()
        dx_pos_diff = dx_pos0_diff + dx_pos1_diff + dx_pos2_diff + dx_pos3_diff

        dy_pos0_fxp = -1 + x_frac_fxp
        dy_pos1_fxp = 1 - x_frac_fxp
        dy_pos2_fxp = -x_frac_fxp
        dy_pos3_fxp = x_frac_fxp
        dy_pos0_fxp = Fxp(dy_pos0_fxp, signed=True, n_word=33, n_frac=32)
        dy_pos1_fxp = Fxp(dy_pos1_fxp, signed=True, n_word=33, n_frac=32)
        dy_pos2_fxp = Fxp(dy_pos2_fxp, signed=True, n_word=33, n_frac=32)
        dy_pos3_fxp = Fxp(dy_pos3_fxp, signed=True, n_word=33, n_frac=32)

        dy_pos0_comp = -(1-xy_frac_comp[..., 0])
        dy_pos1_comp = 1 - xy_frac_comp[..., 0]
        dy_pos2_comp = -xy_frac_comp[..., 0]
        dy_pos3_comp = xy_frac_comp[..., 0]

        dy_pos0_diff = np.abs(np.array(dy_pos0_fxp, dtype=np.float64) - dy_pos0_comp.cpu().numpy()).sum()
        dy_pos1_diff = np.abs(np.array(dy_pos1_fxp, dtype=np.float64) - dy_pos1_comp.cpu().numpy()).sum()
        dy_pos2_diff = np.abs(np.array(dy_pos2_fxp, dtype=np.float64) - dy_pos2_comp.cpu().numpy()).sum()
        dy_pos3_diff = np.abs(np.array(dy_pos3_fxp, dtype=np.float64) - dy_pos3_comp.cpu().numpy()).sum()
        dy_pos_diff = dy_pos0_diff + dy_pos1_diff + dy_pos2_diff + dy_pos3_diff

        d_wrt_vx0_fxp = dx_pos0_fxp * dt
        d_wrt_vx1_fxp = dx_pos1_fxp * dt
        d_wrt_vx2_fxp = dx_pos2_fxp * dt
        d_wrt_vx3_fxp = dx_pos3_fxp * dt
        d_wrt_vx0_fxp = Fxp(d_wrt_vx0_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vx1_fxp = Fxp(d_wrt_vx1_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vx2_fxp = Fxp(d_wrt_vx2_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vx3_fxp = Fxp(d_wrt_vx3_fxp, signed=True, n_word=64, n_frac=32)

        d_wrt_vy0_fxp = dy_pos0_fxp * dt
        d_wrt_vy1_fxp = dy_pos1_fxp * dt
        d_wrt_vy2_fxp = dy_pos2_fxp * dt
        d_wrt_vy3_fxp = dy_pos3_fxp * dt
        d_wrt_vy0_fxp = Fxp(d_wrt_vy0_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vy1_fxp = Fxp(d_wrt_vy1_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vy2_fxp = Fxp(d_wrt_vy2_fxp, signed=True, n_word=64, n_frac=32)
        d_wrt_vy3_fxp = Fxp(d_wrt_vy3_fxp, signed=True, n_word=64, n_frac=32)

        w_pos0_np = np.array(w_pos0_fxp, dtype=np.float64)
        w_pos1_np = np.array(w_pos1_fxp, dtype=np.float64)
        w_pos2_np = np.array(w_pos2_fxp, dtype=np.float64)
        w_pos3_np = np.array(w_pos3_fxp, dtype=np.float64)

        d_wrt_vx0_np = np.array(d_wrt_vx0_fxp, dtype=np.float64)
        d_wrt_vx1_np = np.array(d_wrt_vx1_fxp, dtype=np.float64)
        d_wrt_vx2_np = np.array(d_wrt_vx2_fxp, dtype=np.float64)
        d_wrt_vx3_np = np.array(d_wrt_vx3_fxp, dtype=np.float64)

        d_wrt_vx0_comp = dx_pos0_comp * dt_comp
        d_wrt_vx1_comp = dx_pos1_comp * dt_comp
        d_wrt_vx2_comp = dx_pos2_comp * dt_comp
        d_wrt_vx3_comp = dx_pos3_comp * dt_comp

        d_wrt_vx0_diff = np.abs(d_wrt_vx0_np - d_wrt_vx0_comp.cpu().numpy()).sum()
        d_wrt_vx1_diff = np.abs(d_wrt_vx1_np - d_wrt_vx1_comp.cpu().numpy()).sum()
        d_wrt_vx2_diff = np.abs(d_wrt_vx2_np - d_wrt_vx2_comp.cpu().numpy()).sum()
        d_wrt_vx3_diff = np.abs(d_wrt_vx3_np - d_wrt_vx3_comp.cpu().numpy()).sum()
        d_wrt_vx_diff = d_wrt_vx0_diff + d_wrt_vx1_diff + d_wrt_vx2_diff + d_wrt_vx3_diff

        d_wrt_vy0_np = np.array(d_wrt_vy0_fxp, dtype=np.float64)
        d_wrt_vy1_np = np.array(d_wrt_vy1_fxp, dtype=np.float64)
        d_wrt_vy2_np = np.array(d_wrt_vy2_fxp, dtype=np.float64)
        d_wrt_vy3_np = np.array(d_wrt_vy3_fxp, dtype=np.float64)

        d_wrt_vy0_comp = dy_pos0_comp * dt_comp
        d_wrt_vy1_comp = dy_pos1_comp * dt_comp
        d_wrt_vy2_comp = dy_pos2_comp * dt_comp
        d_wrt_vy3_comp = dy_pos3_comp * dt_comp

        d_wrt_vy0_diff = np.abs(d_wrt_vy0_np - d_wrt_vy0_comp.cpu().numpy()).sum()
        d_wrt_vy1_diff = np.abs(d_wrt_vy1_np - d_wrt_vy1_comp.cpu().numpy()).sum()
        d_wrt_vy2_diff = np.abs(d_wrt_vy2_np - d_wrt_vy2_comp.cpu().numpy()).sum()
        d_wrt_vy3_diff = np.abs(d_wrt_vy3_np - d_wrt_vy3_comp.cpu().numpy()).sum()
        d_wrt_vy_diff = d_wrt_vy0_diff + d_wrt_vy1_diff + d_wrt_vy2_diff + d_wrt_vy3_diff

        vals_np = np.concatenate([w_pos0_np, w_pos1_np, w_pos2_np, w_pos3_np], axis=-1)
        vals_np = vals_np * inds_mask
        np.add.at(image_np, inds, vals_np)
        image_np = image_np.reshape((self.height, self.width))

        vals_comp = torch.cat([w_pos0_comp, w_pos1_comp, w_pos2_comp, w_pos3_comp], dim=-1)
        vals_comp = vals_comp * inds_mask_comp
        image_comp.scatter_add_(0, inds_comp, vals_comp)
        image_comp = image_comp.reshape((self.height, self.width))

        image_diff = np.abs(image_np - image_comp.cpu().numpy()).sum()

        d_wrt_vx_np = np.concatenate([d_wrt_vx0_np, d_wrt_vx1_np, d_wrt_vx2_np, d_wrt_vx3_np], axis=-1)
        d_wrt_vy_np = np.concatenate([d_wrt_vy0_np, d_wrt_vy1_np, d_wrt_vy2_np, d_wrt_vy3_np], axis=-1)

        d_wrt_vx_comp = torch.cat([
            d_wrt_vx0_comp,
            d_wrt_vx1_comp,
            d_wrt_vx2_comp,
            d_wrt_vx3_comp
        ], dim=-1)

        d_wrt_vy_comp = torch.cat([
            d_wrt_vy0_comp,
            d_wrt_vy1_comp,
            d_wrt_vy2_comp,
            d_wrt_vy3_comp
        ], dim=-1)

        d_wrt_vx_diff = np.abs(d_wrt_vx_np - d_wrt_vx_comp.cpu().numpy()).sum()
        d_wrt_vy_diff = np.abs(d_wrt_vy_np - d_wrt_vy_comp.cpu().numpy()).sum()

        vals_np = np.stack([d_wrt_vx_np, d_wrt_vy_np], axis=-1)
        vals_np = vals_np * inds_mask[:, np.newaxis]

        vals_comp = torch.stack([d_wrt_vx_comp, d_wrt_vy_comp], dim=-1)
        vals_comp = vals_comp * inds_mask_comp[..., None]

        np.add.at(image_deriv_np, inds, vals_np)
        image_deriv_np = image_deriv_np.reshape((self.height, self.width, 2))

        image_deriv_comp.scatter_add_(0, inds_comp.unsqueeze(-1).expand(-1, 2), vals_comp.view(-1, 2))
        image_deriv_comp = image_deriv_comp.reshape((self.height, self.width, 2))

        image_deriv_diff = np.abs(image_deriv_np - image_deriv_comp.cpu().numpy()).sum()

        image_fxp = Fxp(image_np, signed=True, n_word=64, n_frac=32)
        image_deriv_fxp = Fxp(image_deriv_np, signed=True, n_word=64, n_frac=32)

        image_diff_final = np.abs(np.array(image_fxp, dtype=np.float64) - image_comp.cpu().numpy()).sum()
        image_deriv_diff_final = np.abs(np.array(image_deriv_fxp, dtype=np.float64) - image_deriv_comp.cpu().numpy()).sum()

        return image_fxp, image_comp, image_deriv_fxp, image_deriv_comp

    def variance_loss(self, iwe_fxp, iwe_comp):

        iwe_diff = np.abs(np.array(iwe_fxp, dtype=np.float64) - iwe_comp.cpu().numpy()).sum()

        iwe_mean_fxp = iwe_fxp.mean()
        iwe_mean_comp = iwe_comp.mean()

        iwe_mean_diff = np.abs(np.array(iwe_mean_fxp, dtype=np.float64) - iwe_mean_comp.cpu().numpy()).sum()

        N = Fxp(self.height * self.width, signed=False, n_word=24, n_frac=0)
        N_comp = self.height * self.width

        diff_fxp_test = iwe_fxp - iwe_mean_fxp
        diff_fxp = Fxp(diff_fxp_test, signed=True, n_word=65, n_frac=32)

        diff_comp = iwe_comp - iwe_mean_comp

        diff_diff = np.abs(np.array(diff_fxp, dtype=np.float64) - diff_comp.cpu().numpy()).sum()

        squared_diff_fxp = diff_fxp * diff_fxp
        squared_diff_fxp = Fxp(squared_diff_fxp, signed=False, n_word=64, n_frac=32)

        squared_diff_comp = diff_comp * diff_comp

        squared_diff_diff = np.abs(np.array(squared_diff_fxp, dtype=np.float64) - squared_diff_comp.cpu().numpy()).sum()

        variance_fxp = squared_diff_fxp.mean()
        variance_fxp = Fxp(variance_fxp, signed=False, n_word=64, n_frac=32)

        variance_comp = squared_diff_comp.mean()

        variance_diff = np.abs(np.array(variance_fxp, dtype=np.float64) - variance_comp.cpu().numpy()).sum()

        return variance_fxp, variance_comp

    def variance_deriv(self, iwe_fxp, iwe_comp, iwe_deriv_fxp, iwe_deriv_comp):
        N = Fxp(self.height * self.width, signed=False, n_word=24, n_frac=0)

        iwe_diff = np.abs(np.array(iwe_fxp, dtype=np.float64) - iwe_comp.cpu().numpy()).sum()
        iwe_deriv_diff = np.abs(np.array(iwe_deriv_fxp, dtype=np.float64) - iwe_deriv_comp.cpu().numpy()).sum()
        
        iwe_mean_fxp = iwe_fxp.mean()
        iwe_mean_fxp = Fxp(iwe_mean_fxp, signed=False, n_word=48, n_frac=32)

        iwe_mean_comp = iwe_comp.mean()

        iwe_mean_diff = np.abs(np.array(iwe_mean_fxp, dtype=np.float64) - iwe_mean_comp.cpu().numpy()).sum()

        iwe_diff_fxp = iwe_fxp - iwe_mean_fxp
        iwe_diff_fxp = Fxp(iwe_diff_fxp, signed=True, n_word=49, n_frac=32)

        iwe_diff_comp = iwe_comp - iwe_mean_comp

        iwe_diff_diff = np.abs(np.array(iwe_diff_fxp, dtype=np.float64) - iwe_diff_comp.cpu().numpy()).sum()

        iwe_deriv_x_fxp = iwe_deriv_fxp[:, :, 0]
        iwe_deriv_y_fxp = iwe_deriv_fxp[:, :, 1]

        iwe_deriv_x_mean_fxp = iwe_deriv_x_fxp.mean()
        iwe_deriv_x_mean_fxp = Fxp(iwe_deriv_x_mean_fxp, signed=True, n_word=49, n_frac=32)

        iwe_deriv_y_mean_fxp = iwe_deriv_y_fxp.mean()
        iwe_deriv_y_mean_fxp = Fxp(iwe_deriv_y_mean_fxp, signed=True, n_word=49, n_frac=32)

        iwe_deriv_xy_mean_comp = iwe_deriv_comp.mean(dim=(0, 1))

        iwe_deriv_x_mean_diff = np.abs(np.array(iwe_deriv_x_mean_fxp, dtype=np.float64) - iwe_deriv_xy_mean_comp[0].cpu().numpy()).sum()
        iwe_deriv_y_mean_diff = np.abs(np.array(iwe_deriv_y_mean_fxp, dtype=np.float64) - iwe_deriv_xy_mean_comp[1].cpu().numpy()).sum()

        iwe_deriv_x_diff_fxp = iwe_deriv_x_fxp - iwe_deriv_x_mean_fxp
        iwe_deriv_x_diff_fxp = Fxp(iwe_deriv_x_diff_fxp, signed=True, n_word=64, n_frac=32)

        iwe_deriv_y_diff_fxp = iwe_deriv_y_fxp - iwe_deriv_y_mean_fxp
        iwe_deriv_y_diff_fxp = Fxp(iwe_deriv_y_diff_fxp, signed=True, n_word=64, n_frac=32)

        iwe_deriv_xy_diff_comp = iwe_deriv_comp - iwe_deriv_xy_mean_comp

        iwe_deriv_x_diff_diff = np.abs(np.array(iwe_deriv_x_diff_fxp, dtype=np.float64) - iwe_deriv_xy_diff_comp[..., 0].cpu().numpy()).sum()
        iwe_deriv_y_diff_diff = np.abs(np.array(iwe_deriv_y_diff_fxp, dtype=np.float64) - iwe_deriv_xy_diff_comp[..., 1].cpu().numpy()).sum()

        iwe_mult_x_fxp = iwe_diff_fxp * iwe_deriv_x_diff_fxp
        iwe_mult_x_fxp = Fxp(iwe_mult_x_fxp, signed=True, n_word=64, n_frac=32)

        iwe_mult_y_fxp = iwe_diff_fxp * iwe_deriv_y_diff_fxp
        iwe_mult_y_fxp = Fxp(iwe_mult_y_fxp, signed=True, n_word=64, n_frac=32)

        iwe_mult_xy_comp = iwe_diff_comp.unsqueeze(-1) * iwe_deriv_xy_diff_comp

        iwe_mult_x_diff = np.abs(np.array(iwe_mult_x_fxp, dtype=np.float64) - iwe_mult_xy_comp[..., 0].cpu().numpy()).sum()
        iwe_mult_y_diff = np.abs(np.array(iwe_mult_y_fxp, dtype=np.float64) - iwe_mult_xy_comp[..., 1].cpu().numpy()).sum()

        iwe_mean_x_fxp = iwe_mult_x_fxp.mean()
        iwe_mean_x_fxp = Fxp(iwe_mean_x_fxp, signed=True, n_word=64, n_frac=32)

        iwe_mean_y_fxp = iwe_mult_y_fxp.mean()
        iwe_mean_y_fxp = Fxp(iwe_mean_y_fxp, signed=True, n_word=64, n_frac=32)

        iwe_mean_xy_comp = iwe_mult_xy_comp.mean(dim=(0, 1))

        iwe_mean_x_diff = np.abs(np.array(iwe_mean_x_fxp, dtype=np.float64) - iwe_mean_xy_comp[0].cpu().numpy()).sum()
        iwe_mean_y_diff = np.abs(np.array(iwe_mean_y_fxp, dtype=np.float64) - iwe_mean_xy_comp[1].cpu().numpy()).sum()

        grad_vx = iwe_mean_x_fxp * Fxp(2, signed=True, n_word=3, n_frac=0)
        grad_vx = Fxp(grad_vx, signed=True, n_word=64, n_frac=32)

        grad_vy = iwe_mean_y_fxp * Fxp(2, signed=True, n_word=3, n_frac=0)
        grad_vy = Fxp(grad_vy, signed=True, n_word=64, n_frac=32)

        grad_vxy_comp = iwe_mean_xy_comp * 2.0

        grad_vx_diff = np.abs(np.array(grad_vx, dtype=np.float64) - grad_vxy_comp[0].cpu().numpy()).sum()
        grad_vy_diff = np.abs(np.array(grad_vy, dtype=np.float64) - grad_vxy_comp[1].cpu().numpy()).sum()

        return [grad_vx, grad_vy], grad_vxy_comp

    def calculate_cost(self, events, events_comp, flow, flow_comp):
        # iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
        eventsWarpedMiddle, eventsWarpedMiddle_comp, dt, dt_comp = self.warp_events(events, events_comp, flow, flow_comp, reference=0.5)
         # Oblicz IWE i jego pochodną dla zdarzeń po warpowaniu
        iweMiddle_fxp, iweMiddle_comp, iweDerivMiddle_fxp, iweDerivMiddle_comp = self.calculate_iwe_and_iwe_deriv(eventsWarpedMiddle, eventsWarpedMiddle_comp, dt, dt_comp)
        lossWarpedMiddle_fxp, lossWarpedMiddle_comp = self.variance_loss(iweMiddle_fxp, iweMiddle_comp)
        gradDerivMiddle_fxp, gradDerivMiddle_comp = self.variance_deriv(iweMiddle_fxp, iweMiddle_comp, iweDerivMiddle_fxp, iweDerivMiddle_comp)
        
        lossWarpedMiddle_diff = np.abs(np.array(lossWarpedMiddle_fxp, dtype=np.float64) - lossWarpedMiddle_comp.cpu().numpy()).sum()
        gradDerivMiddle_x_diff = np.abs(np.array(gradDerivMiddle_fxp[0], dtype=np.float64) - gradDerivMiddle_comp[0].cpu().numpy()).sum()
        gradDerivMiddle_y_diff = np.abs(np.array(gradDerivMiddle_fxp[1], dtype=np.float64) - gradDerivMiddle_comp[1].cpu().numpy()).sum()
        
        return lossWarpedMiddle_fxp, lossWarpedMiddle_comp, gradDerivMiddle_fxp, gradDerivMiddle_comp

    def optimize(self, events, events_comp, flow0, flow_comp0, maxIterations=200, lr=1/(2**12)):
        flow_fxp = flow0
        flow_comp = flow_comp0

        for i in range(maxIterations):
            loss_fxp, loss_comp, grad_fxp, grad_comp = self.calculate_cost(events, events_comp, flow_fxp, flow_comp)

            loss_diff = np.abs(np.array(loss_fxp, dtype=np.float64) - loss_comp.cpu().numpy()).sum()
            grad_x_diff = np.abs(np.array(grad_fxp[0], dtype=np.float64) - grad_comp[0].cpu().numpy()).sum()
            grad_y_diff = np.abs(np.array(grad_fxp[1], dtype=np.float64) - grad_comp[1].cpu().numpy()).sum()

            lf_fxp = Fxp(lr, signed=True, n_word=64, n_frac=32)
            flow_fxp = flow_fxp - grad_fxp * lf_fxp
            flow_fxp = Fxp(flow_fxp, signed=True, n_word=64, n_frac=32)
            flow_comp = flow_comp - grad_comp * lr

            flow_diff_x = np.abs(np.array(flow_fxp[0], dtype=np.float64) - flow_comp[0].cpu().numpy()).sum()
            flow_diff_y = np.abs(np.array(flow_fxp[1], dtype=np.float64) - flow_comp[1].cpu().numpy()).sum()
            print(f"Iteration {i}, loss_fxp: {loss_fxp}, grad_fxp: ({grad_fxp[0]}, {grad_fxp[1]}), flow_fxp: ({flow_fxp[0]}, {flow_fxp[1]})")
            print(f"Iteration {i}, loss_comp: {loss_comp}, grad_comp: ({grad_comp[0]}, {grad_comp[1]}), flow_comp: ({flow_comp[0]}, {flow_comp[1]})")
            print(f"Iteration {i}, loss_diff: {loss_diff}, grad_diff: ({grad_x_diff}, {grad_y_diff}), flow_diff: ({flow_diff_x}, {flow_diff_y})")
            print("-----------------------------------------------------")
            # if i % 10 == 0 or i == maxIterations - 1:
                # print(f"Iteration {i}, Loss: {loss}, Flow: {flow}")
        
        flow_comp_cpu = flow_comp.cpu().numpy()
        
        print(f"Final Flow FXP: {flow_fxp}, Final Flow COMP: {flow_comp}")
        print(f"Relative difference: x: {np.abs(np.array(flow_fxp[0], dtype=np.float64) - flow_comp_cpu[0]).sum()}, y: {np.abs(np.array(flow_fxp[1], dtype=np.float64) - flow_comp_cpu[1]).sum()}")
        return flow_fxp, flow_comp

    def optimize_torch(self, events, flow0, device, maxIterations=200, lr=5):
        flow = flow0.clone().to(device).double()
        flow.requires_grad = True
        optimizer = torch.optim.Adam([flow], lr=lr)

        for i in range(maxIterations):
            optimizer.zero_grad()
            loss, _ = self.calculate_cost(events, flow)
            loss.backward()
            optimizer.step()
            if i % 10 == 0 or i == maxIterations - 1:
                print(f"Iteration {i}, Loss: {loss.item():.6f}, Flow: {flow.detach().cpu().numpy()}")
        return flow.detach()

    def display_iwe(self, image):
        # image: 2D lista Fxp
        image_np = image.cpu().detach().numpy()
        # image_np = np.array([[float(px.val) for px in row] for row in image], dtype=np.float32)
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        cv2.imshow("IWE Warped", image_np)
        cv2.waitKey(1)

    def display_iwe_roi(self, image, roi, oldROI):
        # image: 2D lista Fxp
        image_np = image.cpu().detach().numpy()
        # image_np = np.array([[float(px.val) for px in row] for row in image], dtype=np.float32)
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        x, y, w, h = roi
        old_x, old_y, old_w, old_h = oldROI
        imageBGR = cv2.cvtColor(image_np, cv2.COLOR_GRAY2BGR)
        cv2.rectangle(imageBGR, (int(x), int(y)), (int(x + w), int(y + h)), (0, 0, 255), 1)
        cv2.rectangle(imageBGR, (int(old_x), int(old_y)), (int(old_x + old_w), int(old_y + old_h)), (255, 0, 0), 1)
        cv2.imshow("IWE Original", imageBGR)
        cv2.waitKey(1)


if __name__ == "__main__":
    # Example usage

    cuda_available = torch.cuda.is_available()
    if cuda_available:
        device = "cuda"
    else:
        device = "cpu"
    print(device)

    batch_size = 5000

    # Translation shapes dataset
    # pathEvents = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    # pathCalib = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    # pathEvents = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    # pathCalib = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    pathEvents = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "eventsShort.txt")
    pathCalib = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    initialROI = [115, 29, 40, 40]  # (x, y, width, height)
    startTime = 0

    # Rotation shapes dataset
    # pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "events.txt")
    # pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "calib.txt")
    # initialROI = (117, 17, 40, 40) # (x, y, width, height)
    # startTime = 7.61

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)
    tracker.process_events()
