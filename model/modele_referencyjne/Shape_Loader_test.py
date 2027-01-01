import os
import torch
from fxpmath import Fxp
from Tracker_fixed_point_numbers import Tracker  # upewnij się, że Tracker_fixed_point_numbers.py jest w tym samym folderze

if __name__ == "__main__":
    cuda_available = torch.cuda.is_available()
    device = "cuda" if cuda_available else "cpu"
    print(f"Uruchamianie na urządzeniu: {device}")

    # Parametry inicjalne (identyczne jak w process_events)
    batch_size = 5000
    pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
    pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")
    initialROI = (115, 29, 40, 40)
    startTime = 0

    # Inicjalizacja trackera
    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)

    # Inicjalny flow (vx, vy)
    flow = [Fxp(0, True, 24, 16) for _ in range(tracker.numberParameters)]

    # Pętla jak w process_events
    while tracker.current_index < tracker.shape_loader.num_events:
        # 1️⃣ Pobierz batch zdarzeń
        events = tracker.shape_loader.get_events_fxp(
            tracker.current_index,
            tracker.current_index + tracker.batch_size
        )
        tracker.current_index += tracker.batch_size

        # 2️⃣ Filtrowanie zdarzeń w ROI
        x, y, w, h = tracker.ROI
        eventsROI = [
            e for e in events if (x <= e[1] < x + w and y <= e[2] < y + h)
        ]

        print(f"Batch {tracker.current_index//batch_size}:")
        print(f"  Łączna liczba zdarzeń: {len(events)}")
        print(f"  Zdarzenia w ROI: {len(eventsROI)}")

        if len(eventsROI) == 0:
            print("Brak zdarzeń w ROI — pomijam batch.")
            continue

        # 3️⃣ Zamiast optymalizacji: użyj debugowej kalkulacji kosztu (pełne śledzenie)
        print("\n=== DEBUG CALCULATE COST ===")
        loss, grad = tracker.debug_calculate_cost(eventsROI, flow)

        print("\n=== WYNIK BATCHA ===")
        print(f"Koszt wariancji: {loss}")
        print(f"Gradient: vx={grad[0]}, vy={grad[1]}")

        # 4️⃣ Dla uproszczenia tylko jeden batch testowy
        break

    print("\n=== TEST ZAKOŃCZONY ===")
