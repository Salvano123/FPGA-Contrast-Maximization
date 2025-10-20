import numpy as np
from fxpmath import Fxp
import time

class ShapeLoader:
    def __init__(self, pathEvents, startTime=0.0, device="cpu"):
        self.pathEvents = pathEvents
        self.startTime = startTime
        self.device = device
        self.sensor_shape = (Fxp(180, False, 11, 0), Fxp(240, False, 10, 0))  # wysokość, szerokość

    def load_events(self):
        t_start = time.time()
        events_list = []

        with open(self.pathEvents, 'r') as file:
            for i, line in enumerate(file):
                if line.startswith("#") or line.strip() == "":
                    continue
                parts = line.strip().split()
                if len(parts) != 4:
                    continue
                t = float(parts[0]) * 1e6
                x = float(parts[1])
                y = float(parts[2])
                p = int(parts[3])
                if t >= self.startTime:
                    events_list.append([t, x, y, p])
                if i % 100000 == 0:
                    print(f"[ShapeLoader] Processed line {i}, events collected: {len(events_list)}")

        self.events = np.array(events_list, dtype=np.float64)
        self.num_events = len(self.events)
        print(f"[ShapeLoader] Total events after startTime filter: {self.num_events}, loading time: {time.time() - t_start:.2f}s")

    def get_events(self, idx_start, idx_end):
        # zwraca tablicę NumPy
        return self.events[idx_start:idx_end]

    def get_events_fxp(self, idx_start, idx_end):
        # opcjonalnie konwertuje tylko potrzebny fragment do Fxp
        events_slice = self.get_events(idx_start, idx_end)
        fxp_events = []
        for t, x, y, p in events_slice:
            fxp_events.append([
                Fxp(t, signed=False, n_word=32, n_frac=0),
                Fxp(x, signed=False, n_word=11, n_frac=0),
                Fxp(y, signed=False, n_word=10, n_frac=0),
                Fxp(p, signed=False, n_word=1, n_frac=0)
            ])
        return fxp_events
