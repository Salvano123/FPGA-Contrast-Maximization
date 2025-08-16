from torchvision.transforms.functional import gaussian_blur
from ShapeLoader_ref import ShapeLoader
import numpy as np
import cv2
import torch
# usuwanie dystorsji, wariancja, 1 czas ref, gradient ascent, bilinear voting
class Tracker:

    def __init__(self, pathEvents, pathCalib, device, batch_size, initialROI, startTime):
        self.path = pathEvents
        self.shape_loader = ShapeLoader(pathEvents, pathCalib, startTime)
        self.shape_loader.load_events()
        self.shape_loader.rectify_events()
        self.height, self.width = self.shape_loader.sensor_shape
        self.current_index = 0
        self.device = device
        self.batch_size = batch_size
        self.ROI = initialROI
        self.numberParameters = 2  # vx, vy
        self.maxIterations = 200
        self.blurSigma = 1

    def process_events(self):
        # Get the events between the specified indices
        flow = torch.zeros(self.numberParameters, dtype=torch.float64, device=self.device)
        while self.current_index < self.shape_loader.num_rectified_events:
            events = torch.tensor(
                self.shape_loader.get_rectified(self.current_index, self.current_index + self.batch_size),
                dtype=torch.float64, device=self.device)
            self.current_index += self.batch_size

            # Select events within the ROI
            x, y, w, h = self.ROI
            mask = (events[:, 1] >= x) & (events[:, 1] < x + w) & (events[:, 2] >= y) & (events[:, 2] < y + h)
            eventsROI = events[mask]
            if len(events) == 0:
                print("No events in the ROI!")
                return

            flow = self.optimize(eventsROI, flow, self.device, maxIterations=self.maxIterations)

            costOriginal, _ = self.calculate_cost(
                eventsROI, torch.zeros(self.numberParameters, dtype=torch.float64, device=self.device)
            )
            costWarped, _ = self.calculate_cost(eventsROI, flow)

            print(f"Cost Original: {costOriginal.item()}, Cost Warped: {costWarped.item()}")

            iweOriginal = self.calculate_iwe(events)
            warped_events, _ = self.warp_events(events, flow, reference=0.5)
            iweWarpedMiddle = self.calculate_iwe(warped_events)

            # Update the ROI based on the flow
            x += flow[0].item()
            y += flow[1].item()
            oldROI = self.ROI
            self.ROI = (x, y, w, h)

            # Display the IWE images
            self.display_iwe_roi(iweOriginal, self.ROI, oldROI)
            self.display_iwe(iweWarpedMiddle)

            # Wait for a key press to continue
            key = cv2.waitKey(0)
            if key == 27:  # ESC key
                break

    def warp_events(self, events, flow, reference):
        ts = events[:, 0]
        x = events[:, 1]
        y = events[:, 2]

        maxTs = ts[-1]
        minTs = ts[0]
        tSpan = maxTs - minTs
        tsRef = minTs + tSpan * reference
        dt = (ts - tsRef) / tSpan

        warpedEvents = events.clone()
        warpedEvents[..., 0] = dt
        warpedEvents[..., 1] = x - dt * flow[0]
        warpedEvents[..., 2] = y - dt * flow[1]

        return warpedEvents, dt

    def calculate_iwe(self, events):
        image = events.new_zeros((self.height * self.width))
        floor_xy = torch.floor(events[..., 1:3] + 1e-6)
        frac_xy = events[..., 1:3] - floor_xy
        floor_xy = floor_xy.long()
        x = floor_xy[..., 0]
        y = floor_xy[..., 1]

        inds = torch.cat(
            [x + y * self.width, x + (y + 1) * self.width, (x + 1) + y * self.width, (x + 1) + (y + 1) * self.width],
            dim=-1)
        inds_mask = torch.cat([
            (0 <= x) * (x < self.width) * (0 <= y) * (y < self.height),
            (0 <= x) * (x < self.width) * (0 <= y + 1) * (y + 1 < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y) * (y < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y + 1) * (y + 1 < self.height)], dim=-1)
        inds = (inds * inds_mask).long()

        w_pos0 = (1 - frac_xy[..., 0]) * (1 - frac_xy[..., 1])
        w_pos1 = (1 - frac_xy[..., 0]) * frac_xy[..., 1]
        w_pos2 = frac_xy[..., 0] * (1 - frac_xy[..., 1])
        w_pos3 = frac_xy[..., 0] * frac_xy[..., 1]

        vals = torch.cat([w_pos0, w_pos1, w_pos2, w_pos3], dim=-1)
        vals = vals * inds_mask
        image.scatter_add_(0, inds, vals)

        image = image.reshape((self.height, self.width))

        image = image[None, ...]
        if self.blurSigma > 0:
            image = gaussian_blur(image, kernel_size=3, sigma=self.blurSigma)

        return torch.squeeze(image)

    def calculate_iwe_deriv(self, events, dt):
        image_deriv = events.new_zeros((self.height * self.width, 2))
        floor_xy = torch.floor(events[..., 1:3] + 1e-6)
        frac_xy = events[..., 1:3] - floor_xy
        floor_xy = floor_xy.long()
        x = floor_xy[..., 0]
        y = floor_xy[..., 1]

        inds = torch.cat(
            [x + y * self.width, x + (y + 1) * self.width, (x + 1) + y * self.width, (x + 1) + (y + 1) * self.width],
            dim=-1)
        inds_mask = torch.cat([
            (0 <= x) * (x < self.width) * (0 <= y) * (y < self.height),
            (0 <= x) * (x < self.width) * (0 <= y + 1) * (y + 1 < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y) * (y < self.height),
            (0 <= x + 1) * (x + 1 < self.width) * (0 <= y + 1) * (y + 1 < self.height)], dim=-1)
        inds = (inds * inds_mask).long()

        dx_pos0 = -(1-frac_xy[..., 1])
        dx_pos1 = -frac_xy[..., 1]
        dx_pos2 = 1 - frac_xy[..., 1]
        dx_pos3 = frac_xy[..., 1]

        dy_pos0 = -(1-frac_xy[..., 0])
        dy_pos1 = 1 - frac_xy[..., 0]
        dy_pos2 = -frac_xy[..., 0]
        dy_pos3 = frac_xy[..., 0]

        d_wrt_vx = torch.cat([
            dx_pos0 * dt,
            dx_pos1 * dt,
            dx_pos2 * dt,
            dx_pos3 * dt
        ], dim=-1)

        d_wrt_vy = torch.cat([
            dy_pos0 * dt,
            dy_pos1 * dt,
            dy_pos2 * dt,
            dy_pos3 * dt
        ], dim=-1)
        vals = torch.stack([d_wrt_vx, d_wrt_vy], dim=-1)  # (N,4,2)
        vals = vals * inds_mask[..., None]

        # scatter_add dla obu kanałów
        image_deriv.scatter_add_(0, inds.unsqueeze(-1).expand(-1, 2), vals.view(-1, 2))

        image_deriv = image_deriv.reshape((self.height, self.width, 2))
        image_deriv = image_deriv[None, ...]
        if self.blurSigma > 0:
            image = gaussian_blur(image_deriv, kernel_size=3, sigma=self.blurSigma)

        return torch.squeeze(image_deriv)
    def gradient_loss(self, iwe):
        flattened = iwe.view(-1)
        n = flattened.numel()
        total = torch.sum(flattened)
        mean = total / n
        squared_diffs = (flattened - mean) ** 2
        squared_diff_sum = torch.sum(squared_diffs)
        variance = squared_diff_sum / n
        return variance

    def variance_deriv(self, iwe, iwe_deriv):
        I = iwe.view(-1)
        dI = iwe_deriv.view(-1,2)
        N = I.numel()
        I_mean = torch.mean(I)
        dI_mean = torch.mean(dI, dim=0)
        diff = (I - I_mean).unsqueeze(1)
        grad = (2.0/N) * torch.sum(diff * (dI - dI_mean), dim=0)
        return grad

    def calculate_cost(self, events, flow):
        iweOriginal = self.calculate_iwe(events)
        eventsWarpedMiddle, dt = self.warp_events(events, flow, reference=0.5)
        iweMiddle = self.calculate_iwe(eventsWarpedMiddle)
        iweDerivMiddle = self.calculate_iwe_deriv(eventsWarpedMiddle, dt)
        lossOriginal = self.gradient_loss(iweOriginal.detach())
        lossWarpedMiddle = self.gradient_loss(iweMiddle)
        gradDerivMiddle = self.variance_deriv(iweMiddle, iweDerivMiddle)
        loss = lossOriginal/lossWarpedMiddle
        return loss, gradDerivMiddle
    def optimize(self, events, flow0, device, maxIterations=200, lr=5):
        flow = flow0.clone().to(device).double()
        flow.requires_grad = False

        for i in range(maxIterations):
            loss, grad = self.calculate_cost(events, flow)
            flow = flow - lr * grad
            if i % 10 == 0 or i == maxIterations - 1:
                print(f"Iteration {i}, Loss: {loss.item():.6f}, Flow: {flow.detach().cpu().numpy()}")
        return flow
    def display_iwe(self, image):
        # Display the image
        image_np = image.cpu().detach().numpy()
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        cv2.imshow("IWE Warped", image_np)
        cv2.waitKey(1)

    def display_iwe_roi(self, image, roi, oldROI):
        # Display the image with a red bounding box around the ROI
        image_np = image.cpu().detach().numpy()
        image_np = cv2.normalize(image_np, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
        x, y, w, h = roi
        old_x, old_y, old_w, old_h = oldROI
        imageBGR = cv2.cvtColor(image_np, cv2.COLOR_GRAY2BGR)
        cv2.rectangle(imageBGR, (int(x), int(y)), (int(x + w), int(y + h)), (0, 0, 255), 1)
        cv2.rectangle(imageBGR, (int(old_x), int(old_y)), (int(old_x + old_w), int(old_y + old_h)), (255, 0, 0), 1)
        cv2.imshow("IWE Original", imageBGR)
        cv2.waitKey(1)

if __name__ == "__main__":
    # Example usage

    cuda_available = torch.cuda.is_available()
    if cuda_available:
        device = "cuda"
    else:
        device = "cpu"
    print(device)

    batch_size = 5000

    # Translation shapes dataset
    pathEvents = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\events.txt"
    pathCalib = r"C:\Users\hp\Documents\inz\model\Shapes_Translation\calib.txt"
    initialROI = (115, 29, 40, 40)  # (x, y, width, height)
    startTime = 0

    # Rotation shapes dataset
    # pathEvents = r"C:\Users\hp\Documents\inz\model\Shapes_Rotation\events.txt"
    # pathCalib = r"C:\Users\hp\Documents\inz\model\Shapes_Rotation\calib.txt"
    # initialROI = (117, 17, 40, 40) # (x, y, width, height)
    # startTime = 7.61

    tracker = Tracker(pathEvents, pathCalib, device, batch_size, initialROI, startTime)
    tracker.process_events()
