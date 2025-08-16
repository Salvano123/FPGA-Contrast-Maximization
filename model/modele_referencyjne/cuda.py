import torch

print("CUDA dostępne:", torch.cuda.is_available())
print("Liczba GPU:", torch.cuda.device_count())
if torch.cuda.is_available():
    print("GPU:", torch.cuda.get_device_name(0))
else:
    print("Brak dostępu do GPU.")