from fxpmath import Fxp


class ShapeLoader:
    def __init__(self, pathEvents, startTime, device="cpu"):
        self.pathEvents = pathEvents
        self.startTime = startTime
        self.device = device

    def load_events(self):
        self.sensor_shape = (Fxp(180, False, 10, 0), Fxp(240, False, 11, 0))  # (10c0u, 11c0u)
        events = []

        with open(self.pathEvents, 'r') as file:
            for line in file:
                if line.startswith("#") or line.strip() == "":
                    continue
                parts = line.strip().split()
                if len(parts) != 4:
                    continue
                t_us = float(parts[0]) * 1e6  # czas w mikrosekundach
                t = Fxp(t_us, signed=False, n_word=32, n_frac=0)  # (32c0u)
                x = Fxp(float(parts[1]), signed=False, n_word=11, n_frac=8)   # (11c0u)
                y = Fxp(float(parts[2]), signed=False, n_word=10, n_frac=8)   # (10c8u)
                p = Fxp(float(parts[3]), signed=False, n_word=1, n_frac=0)   # (1c0u)
                if self.startTime is None or t >= self.startTime:
                    events.append([t, x, y, p])

        # Przechowujemy dane w liście
        self.events = events
        self.num_events = len(events)

    def get_events(self, idx_start, idx_end):
        return self.events[idx_start:idx_end]

