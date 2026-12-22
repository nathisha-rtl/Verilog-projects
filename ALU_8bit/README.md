# 8-bit Arithmetic Logic Unit (ALU) using Verilog

## Project Description
This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs eight different arithmetic and logical operations based on a 3-bit select input (`sel`).

## Features
The ALU supports the following operations:

| Select (`sel`) | Operation | Description |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | NOT | ~A |
| 101 | XOR | A ^ B |
| 110 | Increment | A + 1 |
| 111 | Decrement | A - 1 |

## Design Specifications
- **Inputs:** A (8-bit), B (8-bit)
- **Select:** 3-bit control signal
- **Output:** Result (8-bit)
- **Design Style:** Combinational Logic
- **HDL:** Verilog

## Testbench
A Verilog testbench is used to verify all eight ALU operations.

**Test Inputs:**
- A = 10
- B = 5

The select signal is changed at 10 ns intervals to test each operation.

## Expected Output

| Operation | Result (Decimal) | Result (Binary) |
|---|---:|---|
| Addition | 15 | 00001111 |
| Subtraction | 5 | 00000101 |
| AND | 0 | 00000000 |
| OR | 15 | 00001111 |
| NOT | 245 | 11110101 |
| XOR | 15 | 00001111 |
| Increment | 11 | 00001011 |
| Decrement | 9 | 00001001 |

## Simulation
- Simulator: Icarus Verilog
- Platform: EDA Playground
- Waveform Viewer: EPWave
- Output Format: VCD
