import pandas as pd
import numpy as np
import cv2

class ShapeLoader:
    def __init__(self, pathEvents, pathCalib, startTime):
        self.pathEvents = pathEvents
        self.pathCalib = pathCalib
        self.startTime = startTime

    def load_events(self):
        # Load the shapes from the file
        self.sensor_shape = (180, 240)
        with open(self.pathEvents, 'r') as file:
            self.events = pd.read_csv(self.pathEvents, comment='#', sep=r'\s+', names=["t", "x", "y", "p"])
            self.events = self.events.to_numpy()

        # Filter events based on the start time
        if self.startTime is not None:
            self.events = self.events[self.events[:, 0] >= self.startTime]
        self.num_events = len(self.events)

    def rectify_events(self):
        with open(self.pathCalib, "r") as f:
            line = f.readline().strip()
            calib = list(map(float, line.split()))
            if len(calib) != 9:
                raise ValueError(f"Niepoprawna liczba parametrów w {self.pathCalib} (oczekiwano 9, jest {len(calib)}).")
        
        fx, fy, cx, cy, k1, k2, p1, p2, k3 = calib
        cameraMatrix = np.array([[fx,  0, cx],
                                  [0,  fy, cy],
                                  [0,   0,  1]], dtype=np.float32)
        distCoeffs = np.array([k1, k2, p1, p2, k3], dtype=np.float32)
        pts = self.events[:, 1:3].astype(np.float32)
        pts = pts.reshape(-1, 1, 2)
        undistorted_pts = cv2.undistortPoints(pts, cameraMatrix, distCoeffs, P=cameraMatrix)
        undistorted_pts = undistorted_pts.reshape(-1, 2)
        self.rectified = self.events.copy()

        tR = self.rectified[:, 0]
        xR = undistorted_pts[:, 0]
        yR = undistorted_pts[:, 1]
        pR = self.rectified[:, 3]

        valid_mask = (xR >= 0) & (xR < self.sensor_shape[1]) & (yR >= 0) & (yR < self.sensor_shape[0])
        tR = tR[valid_mask]
        xR = xR[valid_mask]
        yR = yR[valid_mask]
        pR = pR[valid_mask]
        self.rectified = np.column_stack((tR, xR, yR, pR))

        self.num_rectified_events = len(self.rectified)

    def get_events(self, idx_start, idx_end):
        # Get the events between the specified indices
        return self.events[idx_start:idx_end]
    
    def get_rectified(self, idx_start, idx_end):
        # Get the events between the specified indices
        return self.rectified[idx_start:idx_end]
