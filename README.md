# Cache Controller using SRAM

A Verilog-based cache controller designed using SRAM-based cache memory and main memory for efficient data access.

## Overview

This project implements a cache controller in Verilog HDL to manage data transfers between the processor, cache memory, and main memory.

The controller performs tag comparison, hit/miss detection, and memory read/write operations using FSM-based control logic.

## Features

- SRAM-based cache memory
- Main memory interface
- Cache read/write operations
- Hit and miss detection
- Tag comparison
- FSM-based control logic
- Verilog testbench verification
- FPGA implementation

## Design Operation

The cache controller receives a memory request and checks whether the requested data is available in the cache.

- **Cache Hit:** Data is found in the cache and returned directly.
- **Cache Miss:** The controller accesses main memory and updates the cache before completing the request.

## Verification

The design was verified using a Verilog testbench.

Verification covered:

- Read operations
- Write operations
- Cache hit detection
- Cache miss detection
- Memory access control
- FSM operation

## Simulation Waveform

The cache controller was verified through Verilog simulation.

![Cache Controller Waveform](waveform.png)

## FPGA Implementation

The design was implemented and tested on an FPGA development board.

![FPGA Implementation](working.png)

## Tools & Technologies

- Verilog HDL
- Xilinx Vivado
- RTL Design
- SRAM
- FSM
- Functional Verification
- Testbench Development
- FPGA Implementation

## Skills Demonstrated

- RTL Design
- Cache Architecture
- SRAM-Based Memory Systems
- FSM Design
- Functional Verification
- FPGA Design
- Hardware Debugging

## Author

**Ayesha Naveed**

[LinkedIn](https://www.linkedin.com/in/ayesha-naveed-34b26a399/) | [GitHub](https://github.com/ayeshanaveedsheraz)
