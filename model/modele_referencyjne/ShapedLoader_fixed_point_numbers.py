from fxpmath import Fxp


class ShapeLoader:
    def __init__(self, pathEvents, startTime, device="cpu"):
        self.pathEvents = pathEvents
        self.startTime = startTime
        self.device = device

    def load_events(self):
        self.sensor_shape = (Fxp(180, False, 8, 0), Fxp(240, False, 8, 0))  # (8c0u, 8c0u)
        events = []

        with open(self.pathEvents, 'r') as file:
            for line in file:
                if line.startswith("#") or line.strip() == "":
                    continue
                parts = line.strip().split()
                if len(parts) != 4:
                    continue
                t = Fxp(float(parts[0]), signed=False, n_word=24, n_frac=16)  # (8c16u)
                x = Fxp(float(parts[1]), signed=False, n_word=16, n_frac=8)   # (8c8u)
                y = Fxp(float(parts[2]), signed=False, n_word=16, n_frac=8)   # (8c8u)
                p = Fxp(float(parts[3]), signed=False, n_word=1, n_frac=0)   # (1c0u)
                if self.startTime is None or t >= self.startTime:
                    events.append([t, x, y, p])

        # Przechowujemy dane w liście
        self.events = events
        self.num_events = len(events)

    def get_events(self, idx_start, idx_end):
        return self.events[idx_start:idx_end]

