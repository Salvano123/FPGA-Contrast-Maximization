import os
from ShapeLoader import ShapeLoader
import cv2
import numpy as np
import matplotlib

matplotlib.use('TkAgg')  # lub 'QtAgg', 'Agg', zależnie od zainstalowanych bibliotek
import matplotlib.pyplot as plt

batch_size = 2000
pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")

shape_loader = ShapeLoader(pathEvents, pathCalib, 0)
shape_loader.load_events()
events = shape_loader.events

t = events[:, 0]
x = events[:, 1]
y = events[:, 2]
p = events[:, 3]

# === 1. Wczytaj parametry kalibracji ===
with open(pathCalib, "r") as f:
    line = f.readline().strip()
    calib = list(map(float, line.split()))
    if len(calib) != 9:
        raise ValueError(f"Niepoprawna liczba parametrów w {pathCalib} (oczekiwano 9, jest {len(calib)}).")

fx, fy, cx, cy, k1, k2, p1, p2, k3 = calib

cameraMatrix = np.array([[fx, 0, cx],
                         [0, fy, cy],
                         [0, 0, 1]], dtype=np.float32)

distCoeffs = np.array([k1, k2, p1, p2, k3], dtype=np.float32)

# === 2. Przygotuj dane zdarzeń ===
pts = events[:, 1:3].astype(np.float32)  # [N, 2]
pts = pts.reshape(-1, 1, 2)  # [N, 1, 2] dla OpenCV

# === 3. Korekcja zniekształceń ===
undistorted_pts = cv2.undistortPoints(pts, cameraMatrix, distCoeffs, P=cameraMatrix)
undistorted_pts = undistorted_pts.reshape(-1, 2)

# === 4. Podstawienie skorygowanych współrzędnych ===
corrected = events.copy()
corrected[:, 1] = undistorted_pts[:, 0]
corrected[:, 2] = undistorted_pts[:, 1]

# === 5. Wizualizacja ===
current_index = 0
batch_size = 2000
height, width = shape_loader.sensor_shape
i = 0
while current_index < shape_loader.num_events:
    i += 1
    # Load a batch of events
    events = shape_loader.get_events(current_index, current_index + batch_size)
    eventsRectified = corrected[current_index:current_index + batch_size]
    current_index += batch_size

    image = np.ones(shape_loader.sensor_shape, dtype=np.uint8) * 128
    imageR = np.ones(shape_loader.sensor_shape, dtype=np.uint8) * 128

    t = events[:, 0]
    x = events[:, 1].astype(int)
    y = events[:, 2].astype(int)
    p = events[:, 3]

    tR = eventsRectified[:, 0]
    xR = eventsRectified[:, 1].astype(int)
    yR = eventsRectified[:, 2].astype(int)
    pR = eventsRectified[:, 3]

    # Filtrowanie zdarzeń poza zakresem obrazu
    valid_mask = (xR >= 0) & (xR < width) & (yR >= 0) & (yR < height)
    xR = xR[valid_mask]
    yR = yR[valid_mask]
    pR = pR[valid_mask]

    pos_mask = p > 0
    neg_mask = ~pos_mask

    pos_maskR = pR > 0
    neg_maskR = ~pos_maskR

    image[y[pos_mask], x[pos_mask]] = 255
    image[y[neg_mask], x[neg_mask]] = 0

    imageR[yR[pos_maskR], xR[pos_maskR]] = 255
    imageR[yR[neg_maskR], xR[neg_maskR]] = 0

    fig, axes = plt.subplots(1, 2, figsize=(16, 8))

    axes[0].imshow(image, cmap='gray')
    axes[0].set_title("Events")

    axes[1].imshow(imageR, cmap='gray')
    axes[1].set_title("Rectified events")
    plt.tight_layout()
    plt.show()
