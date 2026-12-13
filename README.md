# 8-Bit Synchronous FIFO using Verilog HDL

A parameterized? No — a synchronous FIFO (First-In, First-Out) design implemented using Verilog HDL, featuring controlled data storage, read/write operations, and status flag generation.

## Overview

This project implements an 8-bit wide synchronous FIFO with read and write control logic. Data is stored in memory and retrieved in the same order in which it was written.

## Features

- 8-bit data input and output
- Synchronous read and write control
- Read and write pointer management
- FIFO occupancy tracking
- `full` and `empty` status flags
- Verilog testbench for functional simulation

## Design Interface

| Signal | Description |
|---|---|
| `clk` | Clock input |
| `reset` | Reset input |
| `wr_en` | Write enable |
| `rd_en` | Read enable |
| `data_in[7:0]` | Input data |
| `data_out[7:0]` | Output data |
| `full` | FIFO full indicator |
| `empty` | FIFO empty indicator |

## Architecture

The FIFO uses memory storage along with read and write pointers to manage data flow.

- **Write operation:** Stores input data at the write pointer location.
- **Read operation:** Retrieves data from the read pointer location.
- **Status control:** Tracks FIFO occupancy and indicates full or empty conditions.

## Verification

The design is tested using a dedicated Verilog testbench, `fifo_pr_tb.v`, to exercise write and read operations and observe FIFO status signals.

## Simulation Waveform

![FIFO Simulation Waveform](waveform.png)

## Project Structure

```text
fifo-8bit-verilog/
├── fifo_pr.v
├── fifo_pr_tb.v
├── waveform.png
└── README.md
```

## Key Concepts

- Synchronous FIFO design
- Memory-based data storage
- Read and write pointer control
- FIFO occupancy tracking
- Full and empty flag generation
- RTL simulation and waveform analysis

## Tools & Technologies

Verilog HDL · RTL Design · Digital Logic Design · Simulation
