from torchvision.transforms.functional import gaussian_blur
from ShapedLoader_fixed_point_numbers import ShapeLoader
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
            events = self.shape_loader.get_events_fxp(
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

            # Obliczamy koszt dla oryginalnych zdarzeń
            flow_zero = [Fxp(0, signed=True, n_word=32, n_frac=16) for _ in range(self.numberParameters)]
            costOriginal, gradOriginal = self.calculate_cost(eventsROI, flow_zero)

            # Obliczamy koszt dla zdarzeń po przekształceniu flow
            costWarped, gradWarped = self.calculate_cost(eventsROI, flow)

            # Wyświetlamy wartości wariancji (Fxp -> float dla debug)
            print(f"Cost Original: {float(costOriginal.val)}, Cost Warped: {float(costWarped.val)}")

            # Obliczamy IWE dla wyświetlenia
            iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
            warped_events, _ = self.warp_events(events, flow, reference=0.5)
            iweWarpedMiddle, _ = self.calculate_iwe_and_iwe_deriv(warped_events)

            # Update ROI na podstawie flow (Fxp -> float)
            x += float(flow[0].val)
            y += float(flow[1].val)
            oldROI = self.ROI
            self.ROI = (x, y, w, h)

            # Wyświetlamy obrazy
            self.display_iwe_roi(iweOriginal, self.ROI, oldROI)
            self.display_iwe(iweWarpedMiddle)

            # Czekamy na naciśnięcie klawisza
            key = cv2.waitKey(0)
            if key == 27:  # ESC
                break

    def warp_events(self, events, flow, reference):
        print("==== DEBUG: warp_events ====")
        print(f"Total events: {len(events)}")

        ts = [e[0] for e in events]  # 32c0u
        print(f"First 5 timestamps original: {[t for t in ts[:5]]}")

        maxTs = ts[-1]  # 32c0u
        minTs = ts[0]  # 32c0u
        print(f"minTs: {minTs}, maxTs: {maxTs}")
        tSpan = maxTs - minTs  # 32c0u
        print(f"tSpan: {tSpan}")

        tsRef = minTs + tSpan * reference  # 9c17u
        print(f"tsRef (reference time): {tsRef}")

        dt = [(Fxp(t, True, 15, 0) - Fxp(tsRef, True, 15, 0)) for t in ts]  # z15c0u
        print("First 5 dt values:")
        for i in range(min(5, len(dt))):
            print(f"  dt[{i}] = {(dt[i])}")

        warpedEvents = []

        for i, e in enumerate(events[:10]):  # debug tylko pierwszych 10 zdarzeń
            t = dt[i]  # z24c25u
            x_new = e[1] - t * flow[0]  # 8c0u - z24c25u * z8c16u
            y_new = e[2] - t * flow[1]

            print(f"Event {i}: original x={e[1]}, y={e[2]}, t={t}")
            print(f"  Flow: ({flow[0]}, {flow[1]})")
            print(f"  New coords: x_new={x_new}, y_new={y_new}")

            warpedEvents.append([
                Fxp(t, signed=True, n_word=15, n_frac=0),
                Fxp(x_new, signed=False, n_word=19, n_frac=8),
                Fxp(y_new, signed=False, n_word=18, n_frac=8),
                e[3]
            ])

        for i, e in enumerate(events[10:]):
            t = dt[i]  # z24c25u
            x_new = e[1] - t * flow[0]  # 8c0u - z24c25u * z8c16u
            y_new = e[2] - t * flow[1]

            warpedEvents.append([
                Fxp(t, signed=True, n_word=15, n_frac=0),
                Fxp(x_new, signed=False, n_word=19, n_frac=8),
                Fxp(y_new, signed=False, n_word=18, n_frac=8),
                e[3]
            ])
        print(f"Total warped events: {len(warpedEvents)}")
        print("==== END DEBUG ====")
        print(warpedEvents)
        return warpedEvents, dt

    def calculate_iwe_and_iwe_deriv(self, events, dt=None):
        if dt is None:
            dt = [Fxp(0, signed=True, n_word=15, n_frac=0) for _ in range(len(events))]
        image = [Fxp(0, False, 32, 16) for _ in range(int(self.height * self.width))]
        image_deriv = [[Fxp(0, False, 32, 16), Fxp(0, False, 32, 16)] for _ in range(int(self.height * self.width))]

        floor_xy = []
        frac_xy = []

        # Obliczamy floor i frac dla każdego zdarzenia
        for e in events:
            x = Fxp(e[1], signed=False, n_word=11, n_frac=0, rounding='floor')
            y = Fxp(e[2], signed=False, n_word=10, n_frac=0, rounding='floor')
            floor_xy.append([x, y])

            frac_x = Fxp((e[1] - x), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_y = Fxp((e[2] - y), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_xy.append([frac_x, frac_y])

        inds = []
        for i in range(len(floor_xy)):
            x0 = floor_xy[i][0]
            y0 = floor_xy[i][1]

            # cztery sąsiednie indeksy
            candidates = [
                x0 + y0 * self.width,  # 22c0u
                x0 + (y0 + Fxp(1, False, 1, 0)) * self.width,  # 22c0u
                (x0 + Fxp(1, False, 1, 0)) + y0 * self.width,  # 22c0u
                (x0 + Fxp(1, False, 1, 0)) + (y0 + Fxp(1, False, 1, 0)) * self.width  # 22c0u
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

        d_wrt_vx = []
        d_wrt_vy = []

        for i in range(len(frac_xy)):
            d_wrt_vx.extend([
                dx_pos0[i] * dt[i],
                dx_pos1[i] * dt[i],
                dx_pos2[i] * dt[i],
                dx_pos3[i] * dt[i]
            ])

            d_wrt_vy.extend([
                dy_pos0[i] * dt[i],
                dy_pos1[i] * dt[i],
                dy_pos2[i] * dt[i],
                dy_pos3[i] * dt[i]
            ])
        vals = []
        for i in range(len(events)):
            vals.extend([w_pos0[i], w_pos1[i], w_pos2[i], w_pos3[i]])
        for idx, val in zip(inds, vals):
            image[int(idx)] = image[int(idx)] + val

        # 7. Scatter-add dla pochodnych
        for i, idx in enumerate(inds):
            image_deriv[int(idx)][0] = image_deriv[int(idx)][0] + d_wrt_vx[i]
            image_deriv[int(idx)][1] = image_deriv[int(idx)][1] + d_wrt_vy[i]

        # 8. Konwersja na 2D listę dla wygody
        image_2d = [image[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]
        image_deriv_2d = [image_deriv[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]

        return image_2d, image_deriv_2d

    def variance_loss(self, iwe):
        flattened = [pixel for row in iwe for pixel in row]  # lista Fxp
        n = Fxp(len(flattened), signed=False, n_word=32, n_frac=16)
        total = Fxp(0, signed=False, n_word=32, n_frac=16)
        for val in flattened:
            total = total + val
        mean = total / n
        squared_diffs_sum = Fxp(0, signed=False, n_word=32, n_frac=16)
        for val in flattened:
            diff = val - mean
            squared_diffs_sum = squared_diffs_sum + diff * diff
        variance = squared_diffs_sum / n
        return variance

    def variance_deriv(self, iwe, iwe_deriv):
        I = [pixel for row in iwe for pixel in row]  # lista Fxp
        dI = [grad for row in iwe_deriv for grad in row]  # lista [Fxp_vx, Fxp_vy]

        N = Fxp(len(I), signed=False, n_word=32, n_frac=16)

        total_I = Fxp(0, signed=False, n_word=32, n_frac=16)
        total_dI_vx = Fxp(0, signed=False, n_word=32, n_frac=16)
        total_dI_vy = Fxp(0, signed=False, n_word=32, n_frac=16)
        for i, val in enumerate(I):
            total_I = total_I + val
            total_dI_vx = total_dI_vx + dI[i][0]
            total_dI_vy = total_dI_vy + dI[i][1]

        I_mean = total_I / N
        dI_mean_vx = total_dI_vx / N
        dI_mean_vy = total_dI_vy / N

        grad_vx = Fxp(0, signed=True, n_word=32, n_frac=16)
        grad_vy = Fxp(0, signed=True, n_word=32, n_frac=16)
        two = Fxp(2, signed=True, n_word=32, n_frac=16)

        for i, val in enumerate(I):
            diff = val - I_mean
            grad_vx = grad_vx + diff * (dI[i][0] - dI_mean_vx)
            grad_vy = grad_vy + diff * (dI[i][1] - dI_mean_vy)

        grad_vx = grad_vx * (two / N)
        grad_vy = grad_vy * (two / N)

        return [grad_vx, grad_vy]

    def calculate_cost(self, events, flow):
        iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
        eventsWarpedMiddle, dt = self.warp_events(events, flow, reference=0.5)
        iweMiddle, iweDerivMiddle = self.calculate_iwe_and_iwe_deriv(eventsWarpedMiddle, dt)
        lossWarpedMiddle = self.variance_loss(iweMiddle)
        gradDerivMiddle = self.variance_deriv(iweMiddle, iweDerivMiddle)
        return lossWarpedMiddle, gradDerivMiddle

    from fxpmath import Fxp

    def debug_calculate_iwe_and_iwe_deriv(self, events, dt=None):
        print("==== DEBUG: calculate_iwe_and_iwe_deriv ====")
        if dt is None:
            dt = [Fxp(0, signed=True, n_word=32, n_frac=16) for _ in range(len(events))]
        print(f"Events count: {len(events)}")
        print(f"dt count: {len(dt)}")
        print(f"Image size expected: {self.height * self.width}")

        image = [Fxp(0, False, 32, 16) for _ in range(int(self.height * self.width))]
        image_deriv = [[Fxp(0, False, 32, 16), Fxp(0, False, 32, 16)] for _ in range(int(self.height * self.width))]

        floor_xy = []
        frac_xy = []

        print("First 5 events floor/frac debug:")
        for i, e in enumerate(events[:5]):
            x = Fxp(e[1], signed=False, n_word=11, n_frac=0, rounding='floor')
            y = Fxp(e[2], signed=False, n_word=10, n_frac=0, rounding='floor')
            floor_xy.append([x, y])
            frac_x = Fxp((e[1] - x), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_y = Fxp((e[2] - y), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_xy.append([frac_x, frac_y])
            print(
                f"  Event {i}: x={e[1]}, y={e[2]}, floor_x={x.val}, floor_y={y}, frac_x={frac_x.val}, frac_y={frac_y}")

        # Uzupełnij floor_xy i frac_xy dla pozostałych eventów
        for e in events[5:]:
            x = Fxp(e[1], signed=False, n_word=11, n_frac=0, rounding='floor')
            y = Fxp(e[2], signed=False, n_word=10, n_frac=0, rounding='floor')
            floor_xy.append([x, y])
            frac_x = Fxp((e[1] - x), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_y = Fxp((e[2] - y), signed=False, n_word=8, n_frac=8, rounding='floor')
            frac_xy.append([frac_x, frac_y])

        inds = []
        print("First 5 candidate indices debug:")
        for i in range(min(5, len(floor_xy))):
            x0 = floor_xy[i][0]
            y0 = floor_xy[i][1]
            print(x0, y0)
            candidates = [
                x0 + y0 * self.width,
                x0 + (y0 + Fxp(1, False, 1, 0)) * self.width,
                (x0 + Fxp(1, False, 1, 0)) + y0 * self.width,
                (x0 + Fxp(1, False, 1, 0)) + (y0 + Fxp(1, False, 1, 0)) * self.width
            ]
            for c in candidates:
                idx = int(c)
                x0_int = int(x0)
                y0_int = int(y0)
                in_bounds = (
                            0 <= x0_int < self.width and 0 <= y0_int < self.height and 0 <= idx < self.width * self.height)
                print(f"  Event {i}: candidate idx={idx}, x0={x0_int}, y0={y0_int}, in_bounds={in_bounds}")
                if in_bounds:
                    inds.append(c)

        # Uzupełnij inds dla pozostałych eventów
        for i in range(5, len(floor_xy)):
            x0 = floor_xy[i][0]
            y0 = floor_xy[i][1]
            candidates = [
                x0 + y0 * self.width,
                x0 + (y0 + Fxp(1, False, 1, 0)) * self.width,
                (x0 + Fxp(1, False, 1, 0)) + y0 * self.width,
                (x0 + Fxp(1, False, 1, 0)) + (y0 + Fxp(1, False, 1, 0)) * self.width
            ]
            for c in candidates:
                idx = int(c.val)
                x0_int = int(x0.val)
                y0_int = int(y0.val)
                in_bounds = (
                            0 <= x0_int < self.width and 0 <= y0_int < self.height and 0 <= idx < self.width * self.height)
                if in_bounds:
                    inds.append(c)

        print(f"Total indices: {len(inds)} (should be 4 * liczba eventów)")

        # Wagi i pochodne
        w_pos0, w_pos1, w_pos2, w_pos3 = [], [], [], []
        dx_pos0, dx_pos1, dx_pos2, dx_pos3 = [], [], [], []
        dy_pos0, dy_pos1, dy_pos2, dy_pos3 = [], [], [], []

        print("First 5 weights debug:")
        for i, (fx, fy) in enumerate(frac_xy[:5]):
            print(f"THATS FX AND FY {fx}, {fy}")
            w01 = Fxp(1, False, 1, 0) - fx
            w02 = Fxp(1, False, 1, 0) - fy
            print(w01, w02, Fxp(1, False, 1, 0))
            w0 = w01 * w02
            w1 = (Fxp(1, False, 1, 0) - fx) * fy
            w2 = fx * (Fxp(1, False, 1, 0) - fy)
            w3 = fx * fy
            w_pos0.append(w0)
            w_pos1.append(w1)
            w_pos2.append(w2)
            w_pos3.append(w3)
            dx_pos0.append(-(Fxp(1, False, 1, 0) - fy))
            dx_pos1.append(-fy)
            dx_pos2.append(Fxp(1, False, 1, 0) - fy)
            dx_pos3.append(fy)
            dy_pos0.append(-(Fxp(1, False, 1, 0) - fx))
            dy_pos1.append(Fxp(1, False, 1, 0) - fx)
            dy_pos2.append(-fx)
            dy_pos3.append(fx)
            print(
                f"  Event {i}: w0={w0}, w1={w1}, w2={w2}, w3={w3}")

        # Uzupełnij dla pozostałych eventów
        for fx, fy in frac_xy[5:]:
            w_pos0.append((Fxp(1, False, 1, 0) - fx) * (Fxp(1, False, 1, 0) - fy))
            w_pos1.append((Fxp(1, False, 1, 0) - fx) * fy)
            w_pos2.append(fx * (Fxp(1, False, 1, 0) - fy))
            w_pos3.append(fx * fy)
            dx_pos0.append(-(Fxp(1, False, 1, 0) - fy))
            dx_pos1.append(-fy)
            dx_pos2.append(Fxp(1, False, 1, 0) - fy)
            dx_pos3.append(fy)
            dy_pos0.append(-(Fxp(1, False, 1, 0) - fx))
            dy_pos1.append(Fxp(1, False, 1, 0) - fx)
            dy_pos2.append(-fx)
            dy_pos3.append(fx)

        d_wrt_vx, d_wrt_vy = [], []
        for i in range(len(frac_xy)):
            d_wrt_vx.extend([
                dx_pos0[i] * dt[i],
                dx_pos1[i] * dt[i],
                dx_pos2[i] * dt[i],
                dx_pos3[i] * dt[i]
            ])
            d_wrt_vy.extend([
                dy_pos0[i] * dt[i],
                dy_pos1[i] * dt[i],
                dy_pos2[i] * dt[i],
                dy_pos3[i] * dt[i]
            ])

        vals = []
        for i in range(len(events)):
            vals.extend([w_pos0[i], w_pos1[i], w_pos2[i], w_pos3[i]])

        print(f"Length inds: {len(inds)}, length vals: {len(vals)}, length d_wrt_vx: {len(d_wrt_vx)}")

        # Debug: wypisz pierwsze 10 indeksów i wartości
        for i in range(min(10, len(inds))):
            print(f"  inds[{i}]={inds[i]}, vals[{i}]={vals[i]}")

        for idx, val in zip(inds, vals):
            image[int(idx)] = image[int(idx)] + val

        for i, idx in enumerate(inds):
            image_deriv[int(idx)][0] = image_deriv[int(idx)][0] + d_wrt_vx[i]
            image_deriv[int(idx)][1] = image_deriv[int(idx)][1] + d_wrt_vy[i]

        image_2d = [image[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]
        # Wyświetlenie tylko niezerowych pikseli image_2d
        for r, row in enumerate(image_2d):
            for c, px in enumerate(row):

                if px != 0:
                    print(f"Pixel at ({r}, {c}) = {px}")

        image_deriv_2d = [image_deriv[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]

        print(f"Image 2D shape: {len(image_2d)} rows, {len(image_2d[0]) if image_2d else 0} cols")
        print("==== END DEBUG ====")
        return image_2d, image_deriv_2d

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
        # image: 2D lista Fxp
        image_np = np.array([[float(px.val) for px in row] for row in image], dtype=np.float32)
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        cv2.imshow("IWE Warped", image_np)
        cv2.waitKey(1)

    def display_iwe_roi(self, image, roi, oldROI):
        # image: 2D lista Fxp
        image_np = np.array([[float(px.val) for px in row] for row in image], dtype=np.float32)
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
