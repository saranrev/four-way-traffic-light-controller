# Project Overview

## Four-Way Traffic Light Controller Using Verilog HDL

### 1. Introduction

The Four-Way Traffic Light Controller is a digital logic design project developed using Verilog HDL. It controls traffic signals for two opposing road groups: North-South (NS) and East-West (EW).

The design uses a **Finite State Machine (FSM)** based on the Moore model to manage the sequence of traffic signals.

### 2. Project Objective

- Design a traffic light controller using Verilog HDL.
- Implement a four-state Moore FSM.
- Control North-South and East-West traffic signals.
- Verify the state transitions and outputs through behavioral simulation in AMD Vivado.

### 3. Tools and Technologies

| Component | Technology |
|---|---|
| Hardware Description Language | Verilog HDL |
| Design and Simulation Tool | AMD Vivado 2026.1 |
| Simulation | Vivado XSim |
| Design Methodology | Moore FSM |
| Verification | Behavioral Simulation |

### 4. System Architecture

The controller takes two inputs:

- `clk` – Clock signal that controls state transitions.
- `reset` – Active-high asynchronous reset that initializes the FSM.

It produces two 3-bit output buses:

- `ns_light` – North-South traffic signals.
- `ew_light` – East-West traffic signals.

Each output bus represents Red, Yellow, and Green using three bits.

### 5. FSM Operation

The controller consists of four states:

| State | North-South | East-West |
|---|---|---|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

**State transition sequence:**

`S0 → S1 → S2 → S3 → S0`

The FSM advances to the next state on every positive clock edge. The output signals are generated based on the current state.

### 6. Light Encoding

| Traffic Signal | Binary Encoding |
|---|---|
| Red | `3'b100` |
| Yellow | `3'b010` |
| Green | `3'b001` |

### 7. Design Implementation

The design is divided into two main sections:

1. **State Transition Logic:** A sequential always block updates the FSM state using the clock and asynchronous reset.
2. **Output Logic:** A combinational always block generates traffic light outputs based on the current state.

This follows the Moore FSM approach, where outputs depend only on the current state.

### 8. Simulation and Verification

A Verilog testbench is used to verify the functionality of the controller.

The testbench includes:
- Clock generation with a 10 ns period.
- Active-high reset initialization.
- Reset release after 10 ns.
- Observation of the four FSM states.
- Verification of North-South and East-West light outputs.

The design is verified through behavioral simulation using Vivado XSim.

### 9. Hardware Implementation Status

This project is currently limited to RTL design and behavioral simulation. No physical FPGA board was used, and therefore no hardware implementation or physical testing has been performed.

### 10. Future Enhancements

- Add timer-based traffic signal durations.
- Implement pedestrian crossing control.
- Introduce emergency vehicle priority.
- Support traffic density-based signal control.
- Extend the design to independently control all four directions.

### 11. Learning Outcomes

- Understanding FSM-based digital system design.
- Implementing sequential and combinational logic in Verilog.
- Understanding Moore FSM architecture.
- Writing and executing Verilog testbenches.
- Performing behavioral simulation and waveform analysis in Vivado.

---

**Project Domain:** Digital Design | RTL Design | Verilog HDL

**Author:** Saran Rajasekhar

**Area of Interest:** RTL Design, VLSI and Digital Electronics
