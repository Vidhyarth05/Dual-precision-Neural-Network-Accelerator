# Adaptive Mixed-Precision MLP Accelerator for MNIST

FPGA-based neural network accelerator with adaptive INT8/INT16 precision switching.

## Folders

- **ip_repo** - Custom AXI IP (mlp_accel_v1_0)
- **mlp_accel_vivado** - Vivado project files
- **Accelerator** - Vitis embedded software
- **Sample_photos** - MNIST test images

## Hardware
- Xilinx Zynq-7000 SoC
- 3-Layer MLP: 784→128→64→10
- Performance: ~1.1ms inference @ 100MHz

## Build
1. Open Vivado project in mlp_accel_vivado/
2. Generate bitstream
3. Open Vitis workspace in Accelerator/
4. Build and run
