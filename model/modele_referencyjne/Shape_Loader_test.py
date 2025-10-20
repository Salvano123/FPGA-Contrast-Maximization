from ShapedLoader_fixed_point_numbers import ShapeLoader
from fxpmath import Fxp
import numpy as np
import cv2
import torch
from Tracker_fixed_point_numbers import Tracker

def display_iwe(image):
    """
    Wyświetla obraz IWE zapisany jako 2D lista obiektów Fxp,
    bez konwersji float, z integerową normalizacją.
    """

    def get_raw(px):
        """Obsługa różnic między wersjami fxpmath (.raw vs .raw())."""
        raw_attr = getattr(px, "raw", None)
        if callable(raw_attr):
            return raw_attr()
        else:
            return raw_attr

    # Pobierz dane jako inty
    img_raw = np.array([[get_raw(px) for px in row] for row in image], dtype=np.int64)

    # Debug zakresu
    min_val = np.min(img_raw)
    max_val = np.max(img_raw)
    print(f"[display_iwe] Raw range: min={min_val}, max={max_val}")

    # Jeśli wszystkie wartości są takie same — obraz będzie czarny
    if max_val == min_val:
        img_uint8 = np.zeros_like(img_raw, dtype=np.uint8)
    else:
        # Skalowanie do zakresu 0–255 bez floatów
        img_uint8 = ((img_raw - min_val) * 255) // (max_val - min_val)
        img_uint8 = np.clip(img_uint8, 0, 255).astype(np.uint8)

    # Wyświetlenie
    cv2.imshow("IWE Warped", img_uint8)
    cv2.waitKey(1)
# ---------------------------
# Ustawienia
# ---------------------------
pathEvents = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\events.txt"
pathCalib = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\calib.txt"
initialROI = (115, 29, 40, 40)  # (x, y, w, h)
startTime = 0
batch_size = 5000  # mały batch do szybkiego testu

device = "cuda" if torch.cuda.is_available() else "cpu"
print("Device:", device)

# ---------------------------
# Inicjalizacja trackera
# ---------------------------
tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)

# --- Pobranie pierwszego batcha zdarzeń ---
events = tracker.shape_loader.get_events_fxp(0, batch_size)

# --- Filtrowanie zdarzeń w ROI ---
x, y, w, h = initialROI
eventsROI = [e for e in events if (x <= e[1] < x + w and y <= e[2] < y + h)]
print("Events in ROI:", len(eventsROI))

# Debug: wypisz kilka przykładowych zdarzeń - współrzędne i polaryzację
for i, ev in enumerate(eventsROI[:10]):
    print(f"Event {i}: t={float(ev[0].val):.3f}, x={float(ev[1].val):.3f}, y={float(ev[2].val):.3f}, pol={ev[3]}")

if len(eventsROI) == 0:
    print("Brak zdarzeń w ROI – nie można kontynuować testu.")
    exit()

# --- Obliczenie IWE oryginalnego ---
iwe_original, _ = tracker.debug_calculate_iwe_and_iwe_deriv(eventsROI)

display_iwe(iwe_original)
# Zaznaczenie ROI
# imageBGR = cv2.cvtColor(image_np, cv2.COLOR_GRAY2BGR)
# cv2.rectangle(imageBGR, (x, y), (x + w, y + h), (0, 0, 255), 2)  # czerwona ramka ROI
#
# cv2.imshow("IWE Original with ROI", imageBGR)
# cv2.waitKey(0)

# --- Warping zdarzeń (przykładowy flow) ---
flow_test = [Fxp(0, True, 24, 16), Fxp(0, True, 24, 16)]
warped_events, dt = tracker.warp_events(eventsROI, flow_test, reference=Fxp(0.5, False,2,2))

# --- Obliczenie IWE dla zdarzeń po warpingu ---
iwe_warped, _ = tracker.debug_calculate_iwe_and_iwe_deriv(warped_events, dt)
display_iwe(iwe_warped)

# # Debug: sprawdź zakres wartości IWE po warpingu
# values_warped = [float(px.val) for row in iwe_warped for px in row]
# print(f"IWE Warped min: {min(values_warped)}, max: {max(values_warped)}")
#
# # --- Konwersja na obraz numpy i wyświetlenie ---
# image_np_warped = np.array([[float(px.val) for px in row] for row in iwe_warped], dtype=np.float32)
# image_np_warped = cv2.normalize(image_np_warped, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)

# Zaznaczenie ROI po warpingu
# x_new = x + float(flow_test[0].val)
# y_new = y + float(flow_test[1].val)
# imageBGR_warped = cv2.cvtColor(image_np_warped, cv2.COLOR_GRAY2BGR)
# cv2.rectangle(imageBGR_warped, (int(x_new), int(y_new)), (int(x_new + w), int(y_new + h)), (0, 0, 255), 2)
#
# cv2.imshow("IWE Warped with ROI", imageBGR_warped)
# cv2.waitKey(0)
# cv2.destroyAllWindows()


