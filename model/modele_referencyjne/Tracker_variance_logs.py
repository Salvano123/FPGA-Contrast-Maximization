import os
from torchvision.transforms.functional import gaussian_blur
from ShapeLoader_ref import ShapeLoader
import numpy as np
import cv2
import torch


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
        self.ROI = initialROI
        self.numberParameters = 2  # vx, vy
        self.maxIterations = 200
        self.blurSigma = 0
        self.saved_first_iwe = False  # flaga kontrolna
        self.saved_d_wrt_v_warped = False
        self.saved_iwe_deriv_warped = False

    def process_events(self):
        # Start flow
        flow = torch.zeros(self.numberParameters, dtype=torch.float64, device=self.device)
        batch_num = 0

        while self.current_index < self.shape_loader.num_events:
            batch_num += 1
            start_idx = self.current_index
            end_idx = min(self.current_index + self.batch_size, self.shape_loader.num_events)

            events = torch.tensor(
                self.shape_loader.get_events(start_idx, end_idx),
                dtype=torch.float64, device=self.device
            )
            self.current_index = end_idx

            # Debug: liczba eventów w batchu
            print(f"[DEBUG] Batch {batch_num}: {len(events)} total events")

            # Filtr ROI
            x, y, w, h = self.ROI
            mask = (events[:, 1] >= x) & (events[:, 1] < x + w) & (events[:, 2] >= y) & (events[:, 2] < y + h)
            eventsROI = events[mask]

            # Debug: ile eventów w ROI
            print(f"[DEBUG] Batch {batch_num}: {len(eventsROI)} events in ROI")

            # Pokaż pierwsze 5 eventów w ROI
            if len(eventsROI) > 0:
                print(f"[DEBUG] Sample events in ROI: {eventsROI[:5]}")

            if len(eventsROI) == 0:
                print(f"[DEBUG] Batch {batch_num}: No events in the ROI!")
                continue

            flow = self.optimize(eventsROI, flow, self.device, maxIterations=self.maxIterations)

            costOriginal, _ = self.calculate_cost(
                eventsROI, torch.zeros(self.numberParameters, dtype=torch.float64, device=self.device)
            )
            costWarped, _ = self.calculate_cost(eventsROI, flow)

            print(
                f"[DEBUG] Batch {batch_num}: Cost Original: {costOriginal.item():.6f}, Cost Warped: {costWarped.item():.6f}")

            iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
            warped_events, _ = self.warp_events(events, flow, reference=0.5)
            iweWarpedMiddle, _ = self.calculate_iwe_and_iwe_deriv(warped_events)

            # Update ROI
            x += flow[0].item()
            y += flow[1].item()
            oldROI = self.ROI
            self.ROI = (x, y, w, h)

            # Display IWE
            self.display_iwe_roi(iweOriginal, self.ROI, oldROI)
            self.display_iwe(iweWarpedMiddle)

            key = cv2.waitKey(1)
            if key == 27:  # ESC
                break

    def warp_events(self, events, flow, reference):
        print("\n==== DEBUG: warp_events (TORCH) ====")
        print(f"Total events: {len(events)}")

        ts = events[:, 0]
        x = events[:, 1]
        y = events[:, 2]

        maxTs = ts[-1]
        minTs = ts[0]
        print(f"minTs: {minTs.item()}, maxTs: {maxTs.item()}")
        tSpan = maxTs - minTs
        print(f"tSpan: {tSpan.item()}")
        self.tSpan = tSpan
        tsRef = minTs + tSpan * reference
        print(f"tsRef (reference time): {tsRef.item()}")

        # UWAGA: To jest ten sam BŁĄD co w Fxp.
        # dt powinno być znormalizowane przez tSpan dla pochodnych!
        # dt = (ts - tsRef) / tSpan
        dt = (ts - tsRef)  # Używam nieznormalizowanego dt, aby dopasować się do Fxp

        print("First 5 dt values (NIEZNORMALIZOWANE):")
        for i in range(min(5, len(dt))):
            print(f"  dt[{i}] = {dt[i].item()}")

        warpedEvents = events.clone()
        warpedEvents[..., 0] = dt
        warpedEvents[..., 1] = x - dt * flow[0]
        warpedEvents[..., 2] = y - dt * flow[1]

        print(f"Total warped events: {len(warpedEvents)}")
        print("\nDEBUG: Pierwsze 5 warped events:")
        for i in range(min(5, len(warpedEvents))):
            print(f"Event {i}: original x={x[i].item():.4f}, y={y[i].item():.4f}, t_dt={dt[i].item():.4f}")
            print(f"  Flow: ({flow[0].item():.4f}, {flow[1].item():.4f})")
            print(f"  New coords: x_new={warpedEvents[i, 1].item():.4f}, y_new={warpedEvents[i, 2].item():.4f}")

        print("==== END DEBUG (TORCH) ====\n")
        return warpedEvents, dt

    def calculate_iwe_and_iwe_deriv(self, events, dt=0):  # dt jest przekazywane z warp_events
        print("\n==== DEBUG: calculate_iwe_and_iwe_deriv (TORCH) ====")

        image = events.new_zeros((self.height * self.width))
        image_deriv = events.new_zeros((self.height * self.width, 2))

        floor_xy = torch.floor(events[..., 1:3])
        frac_xy = events[..., 1:3] - floor_xy
        floor_xy = floor_xy.long()
        x = floor_xy[..., 0]
        y = floor_xy[..., 1]

        print(f"DEBUG: Liczba zdarzeń: {len(events)}")
        print("DEBUG: Obliczanie floor i frac dla pierwszych 5 zdarzeń:")
        for i in range(min(5, len(events))):
            print(
                f"  Event {i}: x={events[i, 1].item():.4f}, y={events[i, 2].item():.4f}, "
                f"floor_x={x[i].item()}, floor_y={y[i].item()}, "
                f"frac_x={frac_xy[i, 0].item():.4f}, frac_y={frac_xy[i, 1].item():.4f}")

        inds_pos = [
            x + y * self.width,
            x + (y + 1) * self.width,
            (x + 1) + y * self.width,
            (x + 1) + (y + 1) * self.width
        ]
        inds = torch.cat(inds_pos, dim=-1)

        inds_mask_pos = [
            (0 <= x) * (x < self.width) * (0 <= y) * (y < self.height),
            (0 <= x) * (x < self.width) * (0 <= y + 1) * (y + 1 < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y) * (y < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y + 1) * (y + 1 < self.height)
        ]
        inds_mask = torch.cat(inds_mask_pos, dim=-1)

        print("\nDEBUG: Budowanie listy indeksów (inds), sprawdzanie pierwszych 5 zdarzeń i ich granic:")
        for i in range(min(5, len(events))):
            candidates = [inds_pos[j][i].item() for j in range(4)]
            masks = [inds_mask_pos[j][i].item() for j in range(4)]
            print(
                f"  Event {i}: floor_x={x[i].item()}, floor_y={y[i].item()}, "
                f"indices candidates={candidates}, in_bounds={masks}")

        inds = (inds * inds_mask).long()
        print(f"DEBUG: Całkowita liczba indeksów (po złączeniu): {inds.shape[0]} (powinna być 4 * liczba zdarzeń)")

        w_pos0 = (1 - frac_xy[..., 0]) * (1 - frac_xy[..., 1])
        w_pos1 = (1 - frac_xy[..., 0]) * frac_xy[..., 1]
        w_pos2 = frac_xy[..., 0] * (1 - frac_xy[..., 1])
        w_pos3 = frac_xy[..., 0] * frac_xy[..., 1]

        dx_pos0 = -(1 - frac_xy[..., 1])
        dx_pos1 = -frac_xy[..., 1]
        dx_pos2 = 1 - frac_xy[..., 1]
        dx_pos3 = frac_xy[..., 1]

        dy_pos0 = -(1 - frac_xy[..., 0])
        dy_pos1 = 1 - frac_xy[..., 0]
        dy_pos2 = -frac_xy[..., 0]
        dy_pos3 = frac_xy[..., 0]

        print("\nDEBUG: Pierwsze 5 wag i pochodnych:")
        for i in range(min(5, len(events))):
            print(
                f"  Event {i} wagi: w0={w_pos0[i].item():.4f}, w1={w_pos1[i].item():.4f}, w2={w_pos2[i].item():.4f}, w3={w_pos3[i].item():.4f}")
            print(
                f"  Event {i} dx: {dx_pos0[i].item():.4f}, {dx_pos1[i].item():.4f}, {dx_pos2[i].item():.4f}, {dx_pos3[i].item():.4f}")
            print(
                f"  Event {i} dy: {dy_pos0[i].item():.4f}, {dy_pos1[i].item():.4f}, {dy_pos2[i].item():.4f}, {dy_pos3[i].item():.4f}")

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
        self.saved_d_wrt_v = False
        if not self.saved_d_wrt_v:
            import numpy as np
            print("\n[DEBUG] ZAPISYWANIE D_WRT_V (TORCH) PRZED AKUMULACJĄ")

            # Zapisz wektory
            np.save("d_wrt_vx_torch.npy", d_wrt_vx.cpu().numpy())
            np.save("d_wrt_vy_torch.npy", d_wrt_vy.cpu().numpy())


            self.saved_d_wrt_v = True
            print(f"Zapisano d_wrt_vx_torch.npy (Długość: {d_wrt_vx.shape[0]})")
        # ===============================================================

        vals = torch.cat([w_pos0, w_pos1, w_pos2, w_pos3], dim=-1)
        vals = vals * inds_mask

        print(f"\nDEBUG: Length inds={inds.shape[0]}, vals={vals.shape[0]}, d_wrt_vx={d_wrt_vx.shape[0]}")

        print(
            "\nDEBUG: Sumowanie wartości do obrazu (image) i jego pochodnych (image_deriv) - pierwsze 10 elementów (z płaskiej listy):")
        for i in range(min(10, inds.shape[0])):
            print(f"  idx={inds[i].item()}, val={vals[i].item():.4f}")

        image.scatter_add_(0, inds, vals)

        image = image.reshape((self.height, self.width))

        image = image[None, ...]
        if self.blurSigma > 0:
            image = gaussian_blur(image, kernel_size=3, sigma=self.blurSigma)

        vals_deriv = torch.stack([d_wrt_vx, d_wrt_vy], dim=-1)  # (N*4, 2)
        vals_deriv = vals_deriv * inds_mask[..., None]

        # Debug sumowania pochodnych
        for i in range(min(10, inds.shape[0])):
            print(
                f"  Indeks derivative {i}: idx={inds[i].item()}, d_wrt_vx={vals_deriv[i, 0].item():.4f}, d_wrt_vy={vals_deriv[i, 1].item():.4f}")

        # scatter_add dla obu kanałów
        # Musimy zreplikować logikę Fxp, która jest iteracyjna
        # PyTorch robi to inaczej. Zmieniamy kształt `inds` i `vals_deriv`
        # vals_deriv ma kształt (N*4, 2). Musimy go spłaszczyć do (N*4*2) ? Nie.
        # `inds` ma (N*4). Rozszerzamy go do (N*4, 2)
        # `vals_deriv` ma (N*4, 2). Spłaszczamy go do (N*4*2)? Nie.

        # Kształt inds: (N*4)
        # Kształt vals_deriv: (N*4, 2)
        # Rozszerzamy inds, aby pasował do vals_deriv

        # Poprawka: scatter_add_ dla 2D indeksowania (dim=0)
        # image_deriv ma (H*W, 2)
        # inds ma (N*4)
        # vals_deriv ma (N*4, 2)

        # Używamy indeksowania zaawansowanego, co jest wolniejsze, ale bliższe Fxp
        # for i in range(len(inds)):
        #     idx = inds[i]
        #     if inds_mask[i]: # Upewnij się, że maska jest zastosowana
        #         image_deriv[idx, 0] += d_wrt_vx[i]
        #         image_deriv[idx, 1] += d_wrt_vy[i]

        # Poprawna wektorowa metoda scatter_add_
        image_deriv.scatter_add_(0, inds.unsqueeze(-1).expand(-1, 2), vals_deriv)

        image_deriv = image_deriv.reshape((self.height, self.width, 2))

        image_deriv = image_deriv[None, ...]

        if self.blurSigma > 0:
            image_deriv = gaussian_blur(image_deriv, kernel_size=3, sigma=self.blurSigma)

        print("DEBUG: Konwersja na 2D listę obrazu i pochodnej zakończona.")
        print("==== END DEBUG (TORCH) ====\n")
        return torch.squeeze(image), torch.squeeze(image_deriv)

    def calculate_cost(self, events, flow):
        iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
        eventsWarpedMiddle, dt = self.warp_events(events, flow, reference=0.5)
        iweMiddle, iweDerivMiddle = self.calculate_iwe_and_iwe_deriv(eventsWarpedMiddle, dt)
        # ===============================================================
        # BLOK ZAPISU IMAGE_DERIV (TORCH) - PO WARPOWANIU
        # ===============================================================
        if not self.saved_iwe_deriv_warped:
            import numpy as np
            print("\n[DEBUG] ZAPISYWANIE ZAKUMULOWANEGO IMAGE_DERIV (TORCH) PO WARPOWANIU")
            # Tensor iweDerivMiddle ma kształt (1, H, W, 2). Musimy usunąć wymiar 1.
            image_deriv_np = iweDerivMiddle.squeeze(0).cpu().numpy()
            np.save("image_deriv_torch_warped_final.npy", image_deriv_np)
            self.saved_iwe_deriv_warped = True
            print("Zapisano image_deriv_torch_warped_final.npy")
        # ===============================================================

        lossWarpedMiddle = self.variance_loss(iweMiddle)
        gradDerivMiddle = self.variance_deriv(iweMiddle, iweDerivMiddle)
        return lossWarpedMiddle, gradDerivMiddle
    def variance_loss(self, iwe):
        print("\n--- DEBUG START: variance_loss (TORCH) ---")
        flattened = iwe.view(-1)

        # --- Krok 1: N ---
        n = flattened.numel()
        print(f"[TORCH] Krok 1: N = {n}")

        # --- Krok 2: Total ---
        total = torch.sum(flattened)
        print(f"[TORCH] Krok 2: Total (final) = {total.item():.10f}")

        # --- Krok 3: Mean ---
        mean = total / n
        print(f"[TORCH] Krok 3: Mean = {mean.item():.10f}")

        # --- Krok 4: Squared Diffs Sum ---
        # Dla debugowania, używamy pętli, aby dopasować logi z FXP
        # squared_diffs_sum = torch.tensor(0.0, dtype=torch.float64, device=iwe.device)
        # for i, val in enumerate(flattened):
        #     diff = val - mean
        #     sq = diff * diff
        #     squared_diffs_sum = squared_diffs_sum + sq
        #     # if i < 5:  # Drukuj pierwsze 5 wartości
        #     #     print(
        #     #         f"  [TORCH] SqSum iter {i}: diff={diff.item():.10f}, sq={sq.item():.10f}, sum={squared_diffs_sum.item():.10f}")

        # Oryginalna szybsza wersja:
        squared_diffs_sum = torch.sum((flattened - mean) ** 2)
        print(f"[TORCH] Krok 4: Squared_diff_sum (final) = {squared_diffs_sum.item():.10f}")

        # --- Krok 5: Variance ---
        variance = squared_diffs_sum / n
        print(f"[TORCH] Krok 5: Variance = {variance.item():.10f}")
        print("--- DEBUG KONIEC: variance_loss (TORCH) ---\n")

        return variance

    def variance_deriv(self, iwe, iwe_deriv):
        print("\n--- DEBUG START: variance_deriv (TORCH) ---")
        I = iwe.view(-1)
        dI = iwe_deriv.view(-1, 2)
        N = I.numel()
        print(f"[TORCH] Krok 1: N = {N}")

        I_mean = torch.mean(I)
        print(f"[TORCH] Krok 2: Mean = {I_mean.item():.10f}")

        dI_mean = torch.mean(dI, dim=0)

        print(f"[TORCH] Krok 3: dI Mean = {dI_mean}")
        # ----------------------------------------------------------------------------------

        diff = (I - I_mean).unsqueeze(1)

        # --- New Debugging Print ---
        print("\n[TORCH] Krok 4: Pierwsze 5 wartości 'diff':")
        # Use 'min(5, N)' in case N is less than 5
        for i in range(min(5, N)):
            print(f"Index {i}: {diff[i].item():.10f}")
        print("------------------------------------------")
        # ---------------------------

        grad = (2.0 / N) * torch.sum(diff * (dI - dI_mean), dim=0)
        print(f"Debug: GRADIENTY = {grad}")
        return grad

    def optimize(self, events, flow0, device, maxIterations=200, lr=5):
        flow = flow0.clone().to(device).double()
        flow.requires_grad = False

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
    pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    initialROI = (115, 29, 40, 40)  # (x, y, width, height)
    startTime = 0

    # Rotation shapes dataset
    # pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "events.txt")
    # pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "calib.txt")
    # initialROI = (117, 17, 40, 40) # (x, y, width, height)
    # startTime = 7.61

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)
    tracker.process_events()
