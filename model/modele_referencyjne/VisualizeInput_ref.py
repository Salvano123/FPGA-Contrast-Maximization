import os
from ShapeLoader_ref import ShapeLoader
import matplotlib
import numpy as np  # tylko do obrazu, nie do przetwarzania eventów
import matplotlib.pyplot as plt

matplotlib.use('TkAgg')  # lub 'QtAgg', 'Agg'
batch_size = 2000

pathEvents = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
pathCalib = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "calib.txt")

shape_loader = ShapeLoader(pathEvents, pathCalib, 0)
shape_loader.load_events()

current_index = 0

while current_index < shape_loader.num_events:
    events = shape_loader.get_events(current_index, current_index + batch_size)
    current_index += batch_size

    # Tworzenie pustego obrazu
    image = np.ones(shape_loader.sensor_shape, dtype=np.uint8) * 128

    for event in events:
        t, x, y, p = event
        x = int(x)
        y = int(y)
        if 0 <= y < shape_loader.sensor_shape[0] and 0 <= x < shape_loader.sensor_shape[1]:
            if p > 0:
                image[y, x] = 255  # pozytywne zdarzenia - biały
            else:
                image[y, x] = 0    # negatywne zdarzenia - czarny

    plt.imshow(image, cmap='gray')
    plt.title("Zdarzenia")
    plt.show()
