from torchvision.transforms.functional import gaussian_blur
from ShapeLoader_ref import ShapeLoader
import numpy as np
import cv2
import torch
from fxpmath import Fxp



# usuwanie dystorsji, wariancja, 1 czas ref, gradient ascent, bilinear voting
class Tracker:

    def __init__(self, pathEvents, pathCalib, device, batch_size, initialROI, startTime):
        self.path = pathEvents
        self.shape_loader = ShapeLoader(pathEvents, startTime)
        self.shape_loader.load_events()
        self.height, self.width = self.shape_loader.sensor_shape
        self.current_index = 0
        self.device = device
        self.batch_size = batch_size
        self.ROI = initialROI
        self.numberParameters = 2  # vx, vy
        self.maxIterations = 200
        self.blurSigma = 0

    def process_events(self):
        # Get the events between the specified indices
        flow = [Fxp(0, True, 24, 16) for _ in range(self.numberParameters)]
        while self.current_index < self.shape_loader.num_events:
            events = self.shape_loader.get_events(
                self.current_index,
                self.current_index + self.batch_size
            )
            self.current_index += self.batch_size

            # Select events within the ROI
            x, y, w, h = self.ROI

            eventsROI = [
                e for e in events
                if (x <= e[1] < x + w and
                    y <= e[2] < y + h)
            ]

            if len(eventsROI) == 0:
                print("No events in the ROI!")
                continue

            flow = self.optimize(eventsROI, flow, self.device, maxIterations=self.maxIterations)

            costOriginal, _ = self.calculate_cost(
                eventsROI, torch.zeros(self.numberParameters, dtype=torch.float64, device=self.device)
            )
            costWarped, _ = self.calculate_cost(eventsROI, flow)

            print(f"Cost Original: {costOriginal.item()}, Cost Warped: {costWarped.item()}")

            iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
            warped_events, _ = self.warp_events(events, flow, reference=0.5)
            iweWarpedMiddle, _ = self.calculate_iwe_and_iwe_deriv(warped_events)

            # Update the ROI based on the flow
            x += flow[0].item()
            y += flow[1].item()
            oldROI = self.ROI
            self.ROI = (x, y, w, h)

            # Display the IWE images
            self.display_iwe_roi(iweOriginal, self.ROI, oldROI)
            self.display_iwe(iweWarpedMiddle)

            # Wait for a key press to continue
            key = cv2.waitKey(0)
            if key == 27:  # ESC key
                break

    def warp_events(self, events, flow, reference):
        ts = [e[0] for e in events]  # 8c16u

        maxTs = ts[-1]
        minTs = ts[0]
        tSpan = maxTs - minTs  # 8c16u
        tsRef = minTs + tSpan * reference  # 9c17u
        dt = [(t - tsRef) / tSpan for t in ts]  # z24c25u

        warpedEvents = []

        for i, e in enumerate(events):
            t = dt[i]  # z24c25u
            x_new = e[1] - t * flow[0]  # 8c0u - z24c25u * z8c16u (dużo i cały czas będzię się zwiększać)
            y_new = e[2] - t * flow[1]
            warpedEvents.append([
                t,
                x_new,
                y_new,
                e[3]
            ])

        return warpedEvents, dt

    def calculate_iwe_and_iwe_deriv(self, events, dt=0):
        image = [Fxp(0, False, 32, 16) for _ in range(int(self.height * self.width))]
        image_deriv = [[Fxp(0, False, 32, 16), Fxp(0, False, 32, 16)] for _ in range(int(self.height * self.width))]

        floor_xy = []
        frac_xy = []

        # Obliczamy floor i frac dla każdego zdarzenia
        for e in events:
            x = Fxp(e[1].floor().val, signed=False, n_word=8, n_frac=0)
            y = Fxp(e[2].floor().val, signed=False, n_word=8, n_frac=0)
            floor_xy.append([x, y])

            frac_x = Fxp((e[1] - e[1].floor()).val, signed=False, n_word=8, n_frac=8)
            frac_y = Fxp((e[2] - e[2].floor()).val, signed=False, n_word=8, n_frac=8)
            frac_xy.append([frac_x, frac_y])

        inds = []
        for i in range(len(floor_xy)):
            x0 = floor_xy[i][0]
            y0 = floor_xy[i][1]

            # cztery sąsiednie indeksy
            candidates = [
                x0 + y0 * self.width,  # 16c0u
                x0 + (y0 + Fxp(1, False, 1, 0)) * self.width,  # 16c0u
                (x0 + Fxp(1, False, 1, 0)) + y0 * self.width,  # 16c0u
                (x0 + Fxp(1, False, 1, 0)) + (y0 + Fxp(1, False, 1, 0)) * self.width  # 16c0u
            ]

            # maskowanie: tylko te, które mieszczą się w granicach
            for c in candidates:
                in_bounds = (
                        Fxp(0, False, 1, 0) <= x0 < self.width and
                        Fxp(0, False, 1, 0) <= y0 < self.height
                )
                if in_bounds:
                    inds.append(c)

        w_pos0 = []
        w_pos1 = []
        w_pos2 = []
        w_pos3 = []

        dx_pos0 = []
        dx_pos1 = []
        dx_pos2 = []
        dx_pos3 = []

        dy_pos0 = []
        dy_pos1 = []
        dy_pos2 = []
        dy_pos3 = []

        for fx, fy in frac_xy:
            w_pos0.append((Fxp(1, False, 1, 0) - fx) * (Fxp(1, False, 1, 0) - fy))  # 0c16u
            w_pos1.append((Fxp(1, False, 1, 0) - fx) * fy)  # 0c16u
            w_pos2.append(fx * (Fxp(1, False, 1, 0) - fy))  # 0c16u
            w_pos3.append(fx * fy)  # 0c16u

            dx_pos0.append(-(Fxp(1, False, 1, 0) - fy))  # z0c8u
            dx_pos1.append(-fy)  # z0c8u
            dx_pos2.append(Fxp(1, False, 1, 0) - fy)  # z0c8u
            dx_pos3.append(fy)  # z0c8u

            dy_pos0.append(-(Fxp(1, False, 1, 0) - fx))  # z0c8u
            dy_pos1.append(Fxp(1, False, 1, 0) - fx)  # z0c8u
            dy_pos2.append(-fx)  # z0c8u
            dy_pos3.append(fx)  # z0c8u

        d_wrt_vx = torch.cat([
            dx_pos0 * dt,
            dx_pos1 * dt,
            dx_pos2 * dt,
            dx_pos3 * dt
        ], dim=-1)

        d_wrt_vy = torch.cat([
            dy_pos0 * dt,
            dy_pos1 * dt,
            dy_pos2 * dt,
            dy_pos3 * dt
        ], dim=-1)
        vals = torch.cat([w_pos0, w_pos1, w_pos2, w_pos3], dim=-1)
        vals = vals * inds_mask
        image.scatter_add_(0, inds, vals)

        image = image.reshape((self.height, self.width))

        image = image[None, ...]
        if self.blurSigma > 0:
            image = gaussian_blur(image, kernel_size=3, sigma=self.blurSigma)

        vals = torch.stack([d_wrt_vx, d_wrt_vy], dim=-1)  # (N,4,2)
        vals = vals * inds_mask[..., None]

        # scatter_add dla obu kanałów
        image_deriv.scatter_add_(0, inds.unsqueeze(-1).expand(-1, 2), vals.view(-1, 2))

        image_deriv = image_deriv.reshape((self.height, self.width, 2))
        image_deriv = image_deriv[None, ...]

        # to psuje działanie skryptu
        if self.blurSigma > 0:
            image_deriv = gaussian_blur(image_deriv, kernel_size=3, sigma=self.blurSigma)

        return torch.squeeze(image), torch.squeeze(image_deriv)

    def variance_loss(self, iwe):
        flattened = iwe.view(-1)
        n = flattened.numel()
        total = torch.sum(flattened)
        mean = total / n
        squared_diffs = (flattened - mean) ** 2
        squared_diff_sum = torch.sum(squared_diffs)
        variance = squared_diff_sum / n
        return variance

    def variance_deriv(self, iwe, iwe_deriv):
        I = iwe.view(-1)
        dI = iwe_deriv.view(-1, 2)
        N = I.numel()
        I_mean = torch.mean(I)
        dI_mean = torch.mean(dI, dim=0)
        diff = (I - I_mean).unsqueeze(1)
        grad = (2.0 / N) * torch.sum(diff * (dI - dI_mean), dim=0)
        return grad

    def calculate_cost(self, events, flow):
        iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
        eventsWarpedMiddle, dt = self.warp_events(events, flow, reference=0.5)
        iweMiddle, iweDerivMiddle = self.calculate_iwe_and_iwe_deriv(eventsWarpedMiddle, dt)
        lossWarpedMiddle = self.variance_loss(iweMiddle)
        gradDerivMiddle = self.variance_deriv(iweMiddle, iweDerivMiddle)
        return lossWarpedMiddle, gradDerivMiddle

    def optimize(self, events, flow0, device, maxIterations=200, lr=5):
        flow = [f for f in flow0]

        for i in range(maxIterations):
            loss, grad = self.calculate_cost(events, flow)
            flow = flow - lr * grad
            if i % 10 == 0 or i == maxIterations - 1:
                print(f"Iteration {i}, Loss: {loss.item():.6f}, Flow: {flow.detach().cpu().numpy()}")
        return flow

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
        # Display the image
        image_np = image.cpu().detach().numpy()
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        cv2.imshow("IWE Warped", image_np)
        cv2.waitKey(1)

    def display_iwe_roi(self, image, roi, oldROI):
        # Display the image with a red bounding box around the ROI
        image_np = image.cpu().detach().numpy()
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
    pathEvents = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\events.txt"
    pathCalib = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\calib.txt"
    initialROI = (115, 29, 40, 40)  # (x, y, width, height)
    startTime = 0

    # Rotation shapes dataset
    # pathEvents = r"C:\Users\hp\Documents\inz\model\Shapes_Rotation\events.txt"
    # pathCalib = r"C:\Users\hp\Documents\inz\model\Shapes_Rotation\calib.txt"
    # initialROI = (117, 17, 40, 40) # (x, y, width, height)
    # startTime = 7.61

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)
    tracker.process_events()
