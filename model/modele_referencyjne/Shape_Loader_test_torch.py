import os
import numpy as np
from fxpmath import Fxp
import cv2
import torch
from Tracker_variance_gradient_descent import Tracker

import numpy as np
from fxpmath import Fxp
import cv2
import torch

if __name__ == "__main__":
    # Ustawienia
    device = "cuda" if torch.cuda.is_available() else "cpu"
    print("Device:", device)

    batch_size = 5000
    pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    initialROI = (115, 29, 40, 40)  # (x, y, w, h)
    startTime = 0

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)

    # Pobranie pierwszego batcha zdarzeń jako tensory
    start_idx = 0
    end_idx = batch_size
    events_np = np.array(tracker.shape_loader.get_events(start_idx, end_idx))
    events = torch.tensor(events_np, dtype=torch.float64, device=device)

    # Filtrowanie zdarzeń w ROI
    x, y, w, h = initialROI
    mask = (events[:, 1] >= x) & (events[:, 1] < x + w) & (events[:, 2] >= y) & (events[:, 2] < y + h)
    eventsROI = events[mask]
    print("Events in ROI:", eventsROI.shape[0])

    # Debug: wypisz kilka przykładowych zdarzeń - współrzędne i czas
    for i in range(min(10, eventsROI.shape[0])):
        ev = eventsROI[i]
        print(f"Event {i}: t={float(ev[0]):.3f}, x={float(ev[1]):.3f}, y={float(ev[2]):.3f}")

    if eventsROI.shape[0] == 0:
        print("Brak zdarzeń w ROI – nie można kontynuować testu.")
        exit()

    # Obliczenie IWE oryginalnego z debugiem
    iwe_original, _ = tracker.debug_calculate_iwe_and_iwe_deriv_torch(eventsROI)

    # Debug: zakres wartości IWE
    print(f"IWE Original min: {iwe_original.min().item()}, max: {iwe_original.max().item()}")

    # Konwersja na obraz numpy i wyświetlenie
    image_np = iwe_original.cpu().numpy().astype(np.float32)
    image_np_norm = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)

    imageBGR = cv2.cvtColor(image_np_norm, cv2.COLOR_GRAY2BGR)
    cv2.rectangle(imageBGR, (x, y), (x + w, y + h), (0, 0, 255), 2)  # czerwona ramka ROI

    cv2.imshow("IWE Original with ROI - Torch Debug", imageBGR)
    cv2.waitKey(0)

    # Przykladowy flow do testu warpingu
    flow_test = torch.tensor([1.0, 0.5], dtype=torch.float64, device=device)

    # Warpowanie zdarzeń
    warped_events, dt = tracker.warp_events(eventsROI, flow_test, reference=0.5)

    # Obliczenie IWE po warpingu
    iwe_warped, _ = tracker.debug_calculate_iwe_and_iwe_deriv_torch(warped_events, dt)

    # Debug: zakres wartości IWE po warpingu
    print(f"IWE Warped min: {iwe_warped.min().item()}, max: {iwe_warped.max().item()}")

    # Konwersja i wyświetlenie obrazu po warpingu
    image_np_warped = iwe_warped.cpu().numpy().astype(np.float32)
    image_np_warped_norm = cv2.normalize(image_np_warped, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)

    x_new = x + flow_test[0].item()
    y_new = y + flow_test[1].item()
    imageBGR_warped = cv2.cvtColor(image_np_warped_norm, cv2.COLOR_GRAY2BGR)
    cv2.rectangle(imageBGR_warped, (int(x_new), int(y_new)), (int(x_new + w), int(y_new + h)), (0, 0, 255), 2)

    cv2.imshow("IWE Warped with ROI - Torch Debug", imageBGR_warped)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
