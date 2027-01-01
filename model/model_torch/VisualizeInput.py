import os
from ShapeLoader import ShapeLoader
import matplotlib
import numpy as np
matplotlib.use('TkAgg')  # lub 'QtAgg', 'Agg', zależnie od zainstalowanych bibliotek
import matplotlib.pyplot as plt
batch_size = 2000


pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")

shape_loader = ShapeLoader(pathEvents, pathCalib, 0)
shape_loader.load_events()

current_index = 0

while current_index < shape_loader.num_events:
    # Load a batch of events
    events = shape_loader.get_events(current_index, current_index + batch_size)
    current_index += batch_size

    image = np.ones(shape_loader.sensor_shape, dtype=np.uint8) * 128

    t = events[:, 0]
    x = events[:, 1].astype(int)
    y = events[:, 2].astype(int)
    p = events[:, 3]

    pos_mask = p > 0
    neg_mask = ~pos_mask

    image[y[pos_mask], x[pos_mask]] = 255
    image[y[neg_mask], x[neg_mask]] = 0

    plt.imshow(image, cmap='gray')
    plt.title("Zdarzenia")
    plt.show()