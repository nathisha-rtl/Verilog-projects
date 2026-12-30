# Synchronous FIFO Design using Verilog HDL

## Overview
This project implements a parameterized Synchronous FIFO (First-In First-Out) memory using Verilog HDL.

A FIFO stores data in the order it is received. The first data written is the first data read.

## Design Specifications

- **FIFO Depth:** 8
- **Data Width:** 32 bits
- **Clock:** Synchronous clock
- **Reset:** Active-low reset
- **Control Signals:** Chip Select, Write Enable, Read Enable
- **Status Flags:** Full and Empty

## Features

- Parameterized FIFO depth and data width.
- Independent read and write pointers.
- Full and empty status detection.
- Prevents writing when the FIFO is full.
- Prevents reading when the FIFO is empty.
- Active-low reset functionality.

## Simulation Scenarios

**Scenario 1 – Basic Read and Write Operations**
- Writes data values: 1, 10, and 100.
- Reads the stored data in FIFO order.

**Scenario 2 – Sequential Read and Write Operations**
- Writes and reads data values sequentially.
- Verifies FIFO operation for multiple data values.

**Scenario 3 – FIFO Full Condition**
- Attempts to write 9 values into an 8-location FIFO.
- Verifies the full flag.
- Reads the stored data and verifies the empty flag.

## Waveform Results

### Scenario 1 & 2 – Basic FIFO Operations

![FIFO Scenario 1 and 2](Synchronous_FIFO_waveform_read_write.PNG)

### Scenario 3 – FIFO Full and Read Operations

![FIFO Scenario 3](Synchronous_waveform_full_read_operation)

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave
  
## Conclusion

Successfully designed and simulated a parameterized synchronous FIFO using Verilog HDL and verified its read, write, full, and empty operations through simulation.
