import os
from torchvision.transforms.functional import gaussian_blur
from ShapedLoader_fixed_point_numbers_debug import ShapeLoader
import numpy as np
import cv2
import torch
import time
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
        self.ROI = initialROI
        self.numberParameters = 2  # vx, vy
        self.maxIterations = 200
        self.blurSigma = 0
        self.saved_iwe_deriv_warped = False

    def process_events(self):
        # Get the events between the specified indices
        flow = [Fxp(0, True, 32, 32) for _ in range(self.numberParameters)]
        while self.current_index < self.shape_loader.num_events:
            events = self.shape_loader.get_events_fxp(
                self.current_index,
                self.current_index + self.batch_size
            )
            self.current_index += self.batch_size
            print(f"[DEBUG] Batch {len(events)} total events")

            # Select events within the ROI
            x, y, w, h = self.ROI

            eventsROI = [
                e for e in events
                if (x <= e[1] < x + w and
                    y <= e[2] < y + h)
            ]
            print(f"[DEBUG] Batch : {len(eventsROI)} events in ROI")
            if len(eventsROI) == 0:
                print("No events in the ROI!")
                continue

            flow = self.optimize(eventsROI, flow, self.device, maxIterations=self.maxIterations)

            # Obliczamy koszt dla oryginalnych zdarzeń
            flow_zero = [Fxp(0, signed=True, n_word=32, n_frac=32) for _ in range(self.numberParameters)]
            costOriginal, gradOriginal = self.calculate_cost(eventsROI, flow_zero)

            # Obliczamy koszt dla zdarzeń po przekształceniu flow
            costWarped, gradWarped = self.calculate_cost(eventsROI, flow)

            # Wyświetlamy wartości wariancji (Fxp -> float dla debug)
            print(f"Cost Original: {costOriginal}, Cost Warped: {costWarped}")

            # Obliczamy IWE dla wyświetlenia
            iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
            warped_events, _ = self.warp_events(events, flow, reference=Fxp(0.5,signed=False, n_word=1, n_frac=1))
            iweWarpedMiddle, _ = self.calculate_iwe_and_iwe_deriv(warped_events)

            # Update ROI na podstawie flow (Fxp -> float)
            x += flow[0]
            y += flow[1]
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
        self.tSpan = tSpan
        tsRef = Fxp(minTs + tSpan * reference, signed=True, n_word=32, n_frac=1)  # 9c17u
        print(f"tsRef (reference time): {tsRef}")

        dt = [(Fxp(t, True, 32, 0) - Fxp(tsRef, True, 32, 1)) for t in ts]  # z19c1u
        print("First 5 dt values:")
        for i in range(min(5, len(dt))):
            print(f"  dt[{i}] = {(dt[i])}")

        warpedEvents = []

        for i, e in enumerate(events[:10]):  # debug tylko pierwszych 10 zdarzeń
            t = dt[i]  # z18c0u
            x_new = e[1] - t * flow[0]
            y_new = e[2] - t * flow[1]

            print(f"Event {i}: original x={e[1]}, y={e[2]}, t={t}")
            print(f"  Flow: ({flow[0]}, {flow[1]})")
            print(f"  New coords: x_new={x_new}, y_new={y_new}")

            warpedEvents.append([
                Fxp(t, signed=True, n_word=19, n_frac=1),
                Fxp(x_new, signed=False, n_word=27, n_frac=16),
                Fxp(y_new, signed=False, n_word=26, n_frac=16),
                e[3]
            ])

        for i, e in enumerate(events[10:]):
            t = dt[i]  # z24c25u
            x_new = e[1] - t * flow[0]  # 8c0u - z24c25u * z8c16u
            y_new = e[2] - t * flow[1]

            warpedEvents.append([
                Fxp(t, signed=True, n_word=19, n_frac=1),
                Fxp(x_new, signed=False, n_word=27, n_frac=16),
                Fxp(y_new, signed=False, n_word=26, n_frac=16),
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
        image_deriv = [[Fxp(0, True, 48, 20), Fxp(0, True, 48, 20)] for _ in range(int(self.height * self.width))]

        floor_xy = []
        frac_xy = []

        print(f"DEBUG: Liczba zdarzeń: {len(events)}")
        print("DEBUG: Obliczanie floor i frac dla pierwszych 5 zdarzeń:")

        # Obliczamy floor i frac dla każdego zdarzenia
        for i, e in enumerate(events):
            # ... (ta część była poprawna) ...
            x = Fxp(e[1], signed=False, n_word=11, n_frac=0, rounding='floor')
            y = Fxp(e[2], signed=False, n_word=10, n_frac=0, rounding='floor')
            floor_xy.append([x, y])
            frac_x = Fxp((e[1] - x), signed=True, n_word=16, n_frac=16, rounding='floor')
            frac_y = Fxp((e[2] - y), signed=True, n_word=16, n_frac=16, rounding='floor')
            frac_xy.append([frac_x, frac_y])
            if i < 5:
                print(f"  Event {i}: x={e[1]}, y={e[2]}, floor_x={x}, floor_y={y}, frac_x={frac_x}, frac_y={frac_y}")

        # ==================================================================
        # === POCZĄTEK ZMODYFIKOWANEGO BLOKU (inds i inds_mask) ===
        # ==================================================================
        inds = []
        inds_mask = []
        Fxp_1 = Fxp(1, False, 1, 0)

        # Użyj intów do porównań granic
        W_int = int(self.width)
        H_int = int(self.height)

        print("\nDEBUG: Budowanie listy indeksów (inds) i masek (inds_mask):")
        for i in range(len(floor_xy)):
            x0 = floor_xy[i][0]
            y0 = floor_xy[i][1]
            x1 = x0 + Fxp_1
            y1 = y0 + Fxp_1

            # 1. Oblicz indeksy (zawsze 4 na zdarzenie)
            # Musimy rzutować na int, aby uniknąć mnożenia Fxp * int
            idx0 = int(x0) + int(y0) * W_int
            idx1 = int(x0) + int(y1) * W_int
            idx2 = int(x1) + int(y0) * W_int
            idx3 = int(x1) + int(y1) * W_int

            inds.extend([idx0, idx1, idx2, idx3])

            # 2. Oblicz maski (osobno dla każdego narożnika)
            x0_int, y0_int = int(x0), int(y0)
            x1_int, y1_int = int(x1), int(y1)

            mask0 = (0 <= x0_int < W_int) and (0 <= y0_int < H_int)
            mask1 = (0 <= x0_int < W_int) and (0 <= y1_int < H_int)
            mask2 = (0 <= x1_int < W_int) and (0 <= y0_int < H_int)
            mask3 = (0 <= x1_int < W_int) and (0 <= y1_int < H_int)

            inds_mask.extend([mask0, mask1, mask2, mask3])

            if i < 5:
                print(f"  Event {i}: floor_x={x0}, floor_y={y0}")
                print(f"    Indices: {[idx0, idx1, idx2, idx3]}")
                print(f"    Masks:   {[mask0, mask1, mask2, mask3]}")

        print(f"\nDEBUG: Całkowita liczba indeksów (powinna być 4 * N): {len(inds)}")
        print(f"DEBUG: Całkowita liczba masek (powinna być 4 * N): {len(inds_mask)}")
        # ==================================================================
        # === KONIEC ZMODYFIKOWANEGO BLOKU ===
        # ==================================================================

        # Debug wag i pochodnych
        print("DEBUG: Pierwsze 5 wag i pochodnych:")
        w_pos0, w_pos1, w_pos2, w_pos3 = [], [], [], []
        dx_pos0, dx_pos1, dx_pos2, dx_pos3 = [], [], [], []
        dy_pos0, dy_pos1, dy_pos2, dy_pos3 = [], [], [], []

        for i, (fx, fy) in enumerate(frac_xy):
            w0 = (Fxp(1, False, 1, 0) - fx) * (Fxp(1, False, 1, 0) - fy)
            w1 = (Fxp(1, False, 1, 0) - fx) * fy
            w2 = fx * (Fxp(1, False, 1, 0) - fy)
            w3 = fx * fy

            w_pos0.append(w0)
            w_pos1.append(w1)
            w_pos2.append(w2)
            w_pos3.append(w3)

            dx_pos0.append(Fxp((Fxp(-1, True, 1, 0) + fy), signed=True, n_word=17, n_frac=16))
            dx_pos1.append(Fxp(-fy, signed=True, n_word=17, n_frac=16))
            dx_pos2.append(Fxp(1, False, 1, 0) - fy)
            dx_pos3.append(fy)

            dy_pos0.append(Fxp((Fxp(-1, True, 1, 0) + fx), signed=True, n_word=17, n_frac=16))
            dy_pos1.append(Fxp(1, False, 1, 0) - fx)
            dy_pos2.append(Fxp(-fx, signed=True, n_word=17, n_frac=16))
            dy_pos3.append(fx)

            if i < 5:
                print(f"  Event {i} wagi: w0={w0}, w1={w1}, w2={w2}, w3={w3}")
                print(f"  Event {i} dx: {dx_pos0[-1]}, {dx_pos1[-1]}, {dx_pos2[-1]}, {dx_pos3[-1]}")
                print(f"  Event {i} dy: {dy_pos0[-1]}, {dy_pos1[-1]}, {dy_pos2[-1]}, {dy_pos3[-1]}")
        print(len(dx_pos0),len(dx_pos1),len(dx_pos2),len(dx_pos3))
        # Rozwijanie pochodnych
        d_wrt_vx, d_wrt_vy = [], []
        for i in range(len(frac_xy)):
            d_wrt_vx.extend([
                Fxp(dx_pos0[i] * dt[i], True, 40, 20),
                Fxp(dx_pos1[i] * dt[i], True, 40, 20),
                Fxp(dx_pos2[i] * dt[i], True, 40, 20),
                Fxp(dx_pos3[i] * dt[i], True, 40, 20),
            ])

            d_wrt_vy.extend([
                Fxp(dy_pos0[i] * dt[i], True, 40, 20),
                Fxp(dy_pos1[i] * dt[i], True, 40, 20),
                Fxp(dy_pos2[i] * dt[i], True, 40, 20),
                Fxp(dy_pos3[i] * dt[i], True, 40, 20),
            ])

        # ===============================================================
        # BLOK ZAPISU D_WRT_V (FXP) - OSTATECZNA WERSJA
        # ===============================================================
        if not hasattr(self, 'saved_d_wrt_v_warped'):
            self.saved_d_wrt_v_warped = False

        # ===============================================================
        # BLOK ZAPISU D_WRT_V (FXP) - PO WARPOWANIU
        # ===============================================================
        # dt jest ustawiane tylko przy warpowaniu
        if dt != [Fxp(0, signed=True, n_word=15, n_frac=0) for _ in range(len(events))] and not self.saved_d_wrt_v_warped:
            print("\n[DEBUG] ZAPISYWANIE D_WRT_V (FXP) PO WARPOWANIU")

            # Konwersja Fxp na float numpy arrays
            d_wrt_vx_float = np.array([d.__float__() for d in d_wrt_vx], dtype=np.float64)
            d_wrt_vy_float = np.array([d.__float__() for d in d_wrt_vy], dtype=np.float64)
            print(d_wrt_vx)
            np.save("d_wrt_vx_fxp_warped.npy", d_wrt_vx_float)
            np.save("d_wrt_vy_fxp_warped.npy", d_wrt_vy_float)

            self.saved_d_wrt_v_warped = True
            print(f"Zapisano d_wrt_vx_fxp_warped.npy (Długość: {len(d_wrt_vx_float)})")
            # ===============================================================

        vals = []
        for i in range(len(events)):
            vals.extend([w_pos0[i], w_pos1[i], w_pos2[i], w_pos3[i]])

        # Debug: długości list
        print(f"DEBUG: Length inds={len(inds)}, vals={len(vals)}, d_wrt_vx={len(d_wrt_vx)}")

        for i in range(len(inds)):
            if inds_mask[i]:  # <- KLUCZOWA POPRAWKA! Sprawdź maskę
                idx = inds[i]  # inds[i] to już jest int

                # Debugowanie tylko kilku pierwszych
                if i < 20:  # (4 * 5 zdarzeń)
                    print(f"  Akumulacja: i_global={i}, idx={idx}, val={vals[i]}")
                    print(f"    d_wrt_vx={d_wrt_vx[i]}, d_wrt_vy={d_wrt_vy[i]}")

                image[idx] = image[idx] + vals[i]
                image_deriv[idx][0] = Fxp(image_deriv[idx][0] + d_wrt_vx[i], True, 48, 20)
                image_deriv[idx][1] = Fxp(image_deriv[idx][1] + d_wrt_vy[i], True, 48, 20)
        output_filename = "image_deriv_fxp_debug.txt"
        H_int = int(self.height)
        W_int = int(self.width)

        # --- Kluczowy blok zapisu do pliku ---
        try:
            with open(output_filename, 'w') as f:
                f.write("--- Pełny wydruk image_deriv (FXP po akumulacji) ---\n")
                f.write(f"Kształt: {H_int * W_int} pikseli (Wierszowo [vx, vy])\n")
                f.write("-----------------------------------------------------\n")

                # Iterujemy przez listę par [vx, vy]
                for idx, pair in enumerate(image_deriv):
                    # Konwersja obiektów Fxp na float
                    vx_float = pair[0]
                    vy_float = pair[1]

                    # Zapis w formacie wierszowym (jedna para na wiersz)
                    # Używamy formatowania .10f dla wysokiej precyzji
                    f.write(f"Piksel {idx}: vx={vx_float}, vy={vy_float}\n")

            print(f"\n✅ Pomyślnie zapisano sformatowany tensor do: {output_filename}")
        except Exception as e:
            print(f"BŁĄD: Nie udało się zapisać pliku: {e}")

        print("DEBUG: Akumulacja zakończona.")

        # ==================================================================
        # === KONIEC ZMODYFIKOWANEGO BLOKU ===
        # ==================================================================



        # ===============================================================
        # BLOK ZAPISU IMAGE_DERIV (FXP) - POPRAWIONY
        # ===============================================================
        if not hasattr(self, 'saved_final_iwe_deriv'):
            self.saved_final_iwe_deriv = False

        if not self.saved_final_iwe_deriv:
            print("\n[DEBUG] ZAPISYWANIE KOŃCOWEGO IMAGE_DERIV (FXP)")

            # 1. Konwersja list FXP na NumPy array float64 (lista ma kształt [H*W, 2])
            image_deriv_np = np.array([
                [px[0].__float__(), px[1].__float__()]
                for px in image_deriv
            ], dtype=np.float64)

            # 2. POPRAWKA BŁĘDU: Konwersja self.height i self.width na int przed reshape
            H_int = int(self.height)
            W_int = int(self.width)

            # 3. Zmiana kształtu na (H, W, 2)
            image_deriv_np = image_deriv_np.reshape((H_int, W_int, 2))

            np.save("image_deriv_fxp_final.npy", image_deriv_np)
            self.saved_final_iwe_deriv = True
            print("Zapisano image_deriv_fxp_final.npy")
            # ===============================================================
        image_2d = [image[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]
        image_deriv_2d = [image_deriv[r * int(self.width):(r + 1) * int(self.width)] for r in range(int(self.height))]

        print("DEBUG: Konwersja na 2D listę obrazu i pochodnej zakończona.")
        return image_2d, image_deriv_2d


    def variance_loss(self, iwe):
        print("\n--- DEBUG START: variance_loss (FXP Wersja Ostateczna-FIXED 3) ---")
        flattened = [pixel for row in iwe for pixel in row]  # lista Fxp (n_frac=16)

        # --- Krok 1: N ---
        n_val = len(flattened)
        n = Fxp(n_val, signed=False, n_word=24, n_frac=0)
        print(f"[FXP] Krok 1: N = {n} (Oczekiwano: 43200)")

        # --- Krok 2: Total ---
        # Ta część działała idealnie
        total = Fxp(0, signed=False, n_word=64, n_frac=16)
        for val in flattened:
            total = Fxp(total + val, signed=False, n_word=64, n_frac=16)
        print(f"[FXP] Krok 2: Total (final) = {total} (Oczekiwano: ~795.0)")
        print(f"       Status: {total.status}")

        # --- Krok 3: Mean ---
        mean = Fxp(total/n, signed=False, n_word=32, n_frac=24)
        print(f"[FXP] Krok 3: Mean = {mean} (Oczekiwano: ~0.0184)")

        # --- Krok 4: Squared Diffs Sum ---
        squared_diffs_sum = Fxp(0, signed=False, n_word=64, n_frac=32)
        for val in flattened:
            diff = Fxp(Fxp(val, signed=True, n_word=32, n_frac=16) - Fxp(mean, signed=True, n_word=32, n_frac=16), signed=True, n_word=32, n_frac=16)
            sq = Fxp(diff * diff, signed=False, n_word=64, n_frac=32)
            squared_diffs_sum = Fxp(squared_diffs_sum + sq, signed=False, n_word=64, n_frac=32)
        print(f"[FXP] Krok 4: Squared_diff_sum (final) = {squared_diffs_sum} (Oczekiwano: ~4030.3)")
        print(f"       Status: {squared_diffs_sum.status}")

        # --- Krok 5: Variance ---
        squared_diffs_sum_float = squared_diffs_sum.get_val()
        n_float = n.get_val()

        # Wykonanie dzielenia na float:
        variance_float = squared_diffs_sum_float / n_float

        # Rzutowanie wyniku z powrotem na obiekt Fxp z docelowym formatem:
        variance = Fxp(variance_float, signed=False, n_word=64, n_frac=32)

        print(f"[FXP] Krok 5: Variance = {variance} (Oczekiwano: ~0.0932)")
        print("--- DEBUG KONIEC: variance_loss (FXP) ---\n")

        return variance
    def variance_deriv(self, iwe, iwe_deriv):
        print("\n--- DEBUG START: variance_deriv (FXP) ---")
        I = [pixel for row in iwe for pixel in row]  # lista Fxp
        dI = [grad for row in iwe_deriv for grad in row]  # lista [Fxp_vx, Fxp_vy]

        N = Fxp(len(I), signed=False, n_word=24, n_frac=0)
        print(f"[FXP] Krok 1: N = {N}")
        total_I = Fxp(0, signed=False, n_word=64, n_frac=16)
        total_dI_vx = Fxp(0, signed=True, n_word=64, n_frac=16)
        total_dI_vy = Fxp(0, signed=True, n_word=64, n_frac=16)
        for i, val in enumerate(I):
            total_I = Fxp(total_I + val, signed=False, n_word=64, n_frac=16)
            total_dI_vx = Fxp(total_dI_vx + Fxp(dI[i][0], signed=True, n_word=48, n_frac=20), signed=True, n_word=64, n_frac=20)
            total_dI_vy = Fxp(total_dI_vy + Fxp(dI[i][1], signed=True, n_word=48, n_frac=20), signed=True, n_word=64, n_frac=20)

        I_mean = Fxp(total_I / N, signed=False, n_word=32, n_frac=24)
        print(f"[FXP] Krok 2: Mean = {I_mean}")
        dI_mean_vx = Fxp(total_dI_vx / Fxp(N, signed=True, n_word=24, n_frac=0), signed=True, n_word=32, n_frac=24)
        dI_mean_vy = Fxp(total_dI_vy / Fxp(N, signed=True, n_word=24, n_frac=0), signed=True, n_word=32, n_frac=24)
        print(f"[FXP] Krok 3: dI Mean = [{dI_mean_vx}, {dI_mean_vy}]")
        grad_vx = Fxp(0, signed=True, n_word=64, n_frac=32)
        grad_vy = Fxp(0, signed=True, n_word=64, n_frac=32)
        two = Fxp(2, signed=True, n_word=17, n_frac=16)
        print("\n[FXP] Krok 4: Pierwsze 5 wartości 'diff':")
        for i, val in enumerate(I):
            diff = Fxp(Fxp(val, signed=True, n_word=32, n_frac=16) - Fxp(I_mean, signed=True, n_word=32, n_frac=24), signed=True, n_word=24, n_frac=16)
            grad_vx = Fxp(grad_vx + Fxp(diff * (Fxp(Fxp(dI[i][0], signed=True, n_word=48, n_frac=20) - dI_mean_vx, signed=True, n_word=32, n_frac=16)), signed=True, n_word=64, n_frac=32), signed=True, n_word=64, n_frac=32)
            grad_vy = Fxp(grad_vy + Fxp(diff * (Fxp(Fxp(dI[i][1], signed=True, n_word=48, n_frac=20) - dI_mean_vy, signed=True, n_word=32, n_frac=16)), signed=True, n_word=64, n_frac=32), signed=True, n_word=64, n_frac=32)
            if i < 5:
                print(f"Index {i}: {diff}")
        grad_vx = Fxp(grad_vx * Fxp(two / Fxp(N, signed=True, n_word=24, n_frac=0), signed=True, n_word=17, n_frac=16), signed=True, n_word=64, n_frac=32)
        grad_vy = Fxp(grad_vy * Fxp(two / Fxp(N, signed=True, n_word=24, n_frac=0), signed=True, n_word=17, n_frac=16), signed=True, n_word=64, n_frac=32)
        print(f"DEBUG: gradienty = {grad_vx}, {grad_vy}")
        return [grad_vx, grad_vy]

    def calculate_cost(self, events, flow):
        # iweOriginal, _ = self.calculate_iwe_and_iwe_deriv(events)
        # timeStart = time.perf_counter()
        eventsWarpedMiddle, dt = self.warp_events(events, flow, reference=Fxp(0.5, signed=False, n_word=1, n_frac=1))
        # timeEnd = time.perf_counter()
        # print(f"[DEBUG] Czas warpowania zdarzeń: {timeEnd - timeStart:.6f} sekund")
        iweMiddle, iweDerivMiddle = self.calculate_iwe_and_iwe_deriv(eventsWarpedMiddle, dt)
        if not self.saved_iwe_deriv_warped:
            import numpy as np
            print("\n[DEBUG] ZAPISYWANIE ZAKUMULOWANEGO IMAGE_DERIV (FXP) PO WARPOWANIU")

            # Konwersja listy list list FXP na (H, W, 2) float NumPy array
            image_deriv_np = np.array(
                [[[px[0].__float__(), px[1].__float__()] for px in row] for row in iweDerivMiddle],
                dtype=np.float64
            )

            np.save("image_deriv_fxp_warped_final.npy", image_deriv_np)
            self.saved_iwe_deriv_warped = True
            print("Zapisano image_deriv_fxp_warped_final.npy")
        # ===============================================================
        lossWarpedMiddle = self.variance_loss(iweMiddle)
        gradDerivMiddle = self.variance_deriv(iweMiddle, iweDerivMiddle)
        return lossWarpedMiddle, gradDerivMiddle

    def optimize(self, events, flow0, device, maxIterations=200, lr=Fxp(2, signed=True, n_word=2, n_frac=0)):
        flow = [f for f in flow0]

        for i in range(maxIterations):
            loss, grad = self.calculate_cost(events, flow)
            print(f"Iteration {i}, Loss: {loss}, Grad: {grad}")
            flow = [f - g * lr for f, g in zip(flow, grad)]
            if i % 10 == 0 or i == maxIterations - 1:
                print(f"Iteration {i}, Loss: {loss}, Flow: {flow}")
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
    pathEvents = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    pathCalib = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    initialROI = (115, 29, 40, 40)  # (x, y, width, height)
    startTime = 0

    # Rotation shapes dataset
    # pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "events.txt")
    # pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Rotation", "calib.txt")
    # initialROI = (117, 17, 40, 40) # (x, y, width, height)
    # startTime = 7.61

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)
    tracker.process_events()
