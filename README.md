# On-Chip SRAM Controller

## Project Overview
A parameterized On-Chip SRAM Controller implemented using Verilog HDL. The design supports synchronous read and write operations.

## Design Specifications
- Address Width: 10 bits
- Data Width: 32 bits
- Memory Depth: 1024 words
- Memory Capacity: 4 KB
- Clock Frequency Target: 100 MHz
- HDL: Verilog

## Project Structure
```text
on-chip-sram-controller/
├── rtl/
│   └── sram_controller.v
├── testbench/
│   └── sram_controller_tb.v
├── constraints/
│   └── sram_controller_timing.xdc
└── README.md
```

## Verification
The design was simulated using Vivado.

| Test | Address | Data | Result |
|---|---:|---:|---|
| Test 1 | 5 | 100 | PASS |
| Test 2 | 10 | 200 | PASS |

## Synthesis Results
- LUT: 3
- Flip-Flops: 1
- Block RAM: 1
- I/O: 79
- BUFG: 1

Vivado inferred a RAMB36E1 Block RAM primitive.

## Timing Analysis
- Clock period: 10 ns
- Target frequency: 100 MHz
- Minimum period slack: 7.056 ns
- Pulse-width slack: 4.500 ns
- Pulse-width violations: 0

Setup and hold timing were reported as NA. Input and output delay constraints remain to be completed.

## Tools
- Verilog HDL
- Xilinx Vivado
- Vivado Simulator
- FPGA Synthesis and Timing Analysis

## Limitations
Physical FPGA hardware testing has not been performed.

## Author
jaidevk291
