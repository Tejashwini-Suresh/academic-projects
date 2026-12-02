
# Parameterized Synchronous FIFO Design and Verification

## Project Overview
Designed and verified a parameterized synchronous FIFO (First-In First-Out) using Verilog HDL.

The FIFO supports configurable data width and memory depth, with synchronous reset and Full/Empty status flags.

## Design Specifications
- Data Width: 8 bits
- FIFO Depth: 4 entries
- Clock: Synchronous
- Reset: Active-high synchronous reset
- Read and Write Control
- Full and Empty status flags

## Features
- Parameterized FIFO architecture
- Read and write pointer management
- Full and Empty condition detection
- Pointer wrap-around handling
- Protection against invalid read operations
- Self-checking testbench

## Tools Used
- VS Code
- Verilog HDL
- Icarus Verilog
- GTKWave
- Verilator
- Yosys

## Verification
The testbench verifies:
- FIFO data write and read operations
- FIFO Full condition
- FIFO Empty condition
- Pointer wrap-around
- Empty read protection
- Data integrity

## Simulation
Compiled and simulated using Icarus Verilog.

```bash
iverilog -g2012 -o fifo_sim sync_fifo.v sync_fifo_tb.v
vvp fifo_sim
```

## Waveform Analysis
Simulation waveforms were generated using VCD and analysed in GTKWave.

```bash
gtkwave fifo_wave.vcd
```

## RTL Linting
Verilator was used to perform RTL lint checking.

## Synthesis
Yosys was used to synthesize the RTL design and generate synthesis statistics and a Verilog netlist.

## Project Structure

```text
parameterized_fifo/
├── sync_fifo.v
├── sync_fifo_tb.v
├── fifo_wave.vcd
├── fifo_netlist.v
├── final_synthesis.txt
├── screenshots/
│   ├── 01_RTL_Design/
│   ├── 02_Testbench/
│   ├── 03_Simulation_Results/
│   ├── 04_GTKWave/
│   ├── 05_Verilator_Lint/
│   ├── 06_Yosys_Synthesis/
│   └── 07_Netlist/
└── README.md
```

## Project Outcome
Successfully designed, simulated, verified, linted, and synthesized a parameterized synchronous FIFO.
