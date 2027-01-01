# FPGA Contrast Maximization

Hardware implementation of Contrast Maximization (CMax) for event-camera data. This was my engineering thesis at AGH and later a paper at ARC 2026:

[FPGA-Based Hardware Architecture for Contrast Maximization in Event-Based Vision](https://doi.org/10.1007/978-3-032-29365-7_19)  
Michał Filipkowski, Marcin Kowalczyk, Tomasz Kryjak

The design estimates translational motion of a tracked object. Events inside a ROI are buffered, warped, and accumulated into an image of warped events. Contrast is measured as IWE variance. A gradient-ascent loop updates `vx` and `vy`, then the ROI is moved.

## Hardware

- Board: Kria KV260
- Language: Verilog
- Tools: Vivado
- Clock: up to 210 MHz
- On-chip power: about 0.81 W
- For a batch of 5000 events, 64x64 ROI and 100 iterations: 0.92 ms on the FPGA, compared with 186 ms on an i5-11300H and 474 ms on an RTX 3050 Ti in the reference models

Resource use on KV260 was low for LUTs/FFs and higher for BRAM and DSP, which is expected for the voting and accumulation memories.

## Code layout

The full Vivado project is under `model/CM_FPGA`. The modules that implement the algorithm are in `model/CM_FPGA/cm_object_tracking/cm_object_tracking.srcs/sources_1/new/`:

- `event_filter_mem.v` — ROI filter and event buffer
- `warp_events.v` — motion compensation
- `bilinear_voting.v` — bilinear weights
- `iwe_accumulator.v`, `rmw_accumulator_bank.v` — IWE and derivative accumulation
- `grad_calc.v`, `flow_calc.v` — contrast gradient and velocity update
- `process_events.v` — iteration loop and ROI update
- `main_module.v` — board-level feeder for two event batches

Python/PyTorch and fixed-point reference models are in `model/modele_referencyjne` and `model/model_torch`.

A cleaned copy of the RTL is also in `rtl/` if you only want to read the algorithm modules.

## What is not in this repo

The thesis PDF and the public Shapes / DAVIS recordings are left out. Dataset files belong next to the Python models if you want to rerun the software reference.

## Citation

```
Filipkowski, M., Kowalczyk, M., Kryjak, T.
FPGA-Based Hardware Architecture for Contrast Maximization in Event-Based Vision.
ARC 2026. https://doi.org/10.1007/978-3-032-29365-7_19
```
