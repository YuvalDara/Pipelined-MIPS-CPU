# Scalar Pipelined MIPS CPU

This project implements a **Scalar Pipelined MIPS CPU** on the **DE10-Standard FPGA board** (Cyclone V SoC) (5CSXFC6D6F31C6).  
It was developed in **VHDL**, simulated with **ModelSim**, and synthesized using **Quartus**, with hardware verification via **SignalTap**.

The CPU is based on a 5-stage pipelined MIPS architecture with **hazard detection** and **forwarding support** to handle dependencies, running on a single clock domain.

## Repository Structure
- `VHDL/` — VHDL design files (CPU core, pipeline stages, hazard detection, forwarding unit)
- `TB/` — Testbench files for ModelSim verification
- `SIM/` — ModelSim DO scripts
- `Software Test Samples/` — A sample of tests and assembly programs to run on the CPU
- `PinAssignments.qsf` — FPGA pin mapping for DE10-Standard board

## Key Capabilities:
- 32-bit CPU compatible with the MIPS ISA
- 5 pipeline stages: Fetch, Decode, Execute, Memory, Writeback
- Hazard detection unit
- Data forwarding unit for reducing stalls

## For Reproducibility:
- Set your environment to use VHDL 2008
- In `VHDL/cond_compilation_package.vhd`, set the constant:
   - `G_MODELSIM = 1` → for simulation in ModelSim
   - `G_MODELSIM = 0` → for synthesis in Quartus
- Pin assignments for Quartus are provided in PinAssignments.qsf
