# Four-Way Traffic Light Controller using Verilog HDL

## 1. Project Overview

This project implements a Four-Way Traffic Light Controller using **Verilog HDL** and a **Moore Finite State Machine (FSM)**.

The controller manages traffic signals for two road directions:
- North-South (NS)
- East-West (EW)

The design is developed and behaviorally simulated using **AMD Vivado 2026.1**.

## 2. Project Objectives

- Design a traffic light controller using Verilog HDL.
- Implement a four-state Moore FSM.
- Control traffic signals for NS and EW directions.
- Verify state transitions through behavioral simulation.

## 3. Tools and Technologies

| Component | Technology |
|---|---|
| HDL | Verilog |
| Design Tool | AMD Vivado 2026.1 |
| Simulator | Vivado XSim |
| Architecture | Moore FSM |
| Verification | Behavioral Simulation |

## 4. System Architecture

The controller receives clock and reset inputs and generates traffic light outputs for the North-South and East-West directions.

### Block Diagram

![Block Diagram](docs/block_diagram.png)

## 5. FSM Design

The controller operates through four states in a continuous sequence.

| State | North-South | East-West |
|---|---|---|
| S0 | GREEN | RED |
| S1 | YELLOW | RED |
| S2 | RED | GREEN |
| S3 | RED | YELLOW |

### State Transition Sequence

`S0 → S1 → S2 → S3 → S0`

The controller starts from S0 when reset is activated.

### FSM State Diagram

![FSM State Diagram](docs/fsm_state_diagram.png)

## 6. RTL Implementation

The design is implemented using Verilog HDL with:

- Sequential logic for state transitions.
- Combinational logic for output generation.
- Active-high asynchronous reset.
- Three-bit output buses for each road direction.

**RTL Source Code:**

[`traffic_light_controller.v`](rtl/traffic_light_controller.v)

## 7. RTL Schematic

The RTL schematic illustrates the logical structure of the implemented traffic light controller.

![RTL Schematic](docs/schematic.png)

## 8. Testbench and Simulation

A separate Verilog testbench is used to verify the functionality of the controller.

### Simulation Configuration

| Parameter | Value |
|---|---|
| Clock Period | 10 ns |
| Clock Half-Period | 5 ns |
| Reset | Active-high asynchronous |
| Reset Deassertion | 10 ns |
| Simulation Duration | 110 ns |

### Simulation Waveform

The waveform illustrates the clock, reset, FSM-driven traffic light outputs, and transitions between the four states.

![Simulation Waveform](simulation/output_waveform.png)

### Simulation Results

For the expected state sequence, output combinations, timing observations, and simulation conclusion, refer to:

[View Simulation Results](simulation/simulation_results.md)

## 9. Repository Structure

```text
four-way-traffic-light-controller/
│
├── README.md
│
├── docs/
│   ├── block_diagram.png
│   ├── fsm_state_diagram.png
│   └── schematic.png
│
├── rtl/
│   └── traffic_light_controller.v
│
├── simulation/
│   ├── output_waveform.png
│   └── simulation_results.md
│
└── testbench/
    └── traffic_light_controller_tb.v
```

## 10. Hardware Implementation Status

This project currently covers RTL design and behavioral simulation only.

Physical FPGA implementation and hardware testing have not been performed because a physical FPGA board is unavailable.

Therefore, no FPGA pin constraints (XDC) are included.

## 11. Future Enhancements

- Timer-based traffic signal durations.
- Pedestrian crossing functionality.
- Emergency vehicle priority.
- Adaptive traffic control based on vehicle density.
- Independent control of all four directions.

## 12. Learning Outcomes

- Understanding Moore FSM architecture.
- Developing sequential and combinational Verilog logic.
- Implementing clock-based state transitions and reset logic.
- Writing Verilog testbenches.
- Performing behavioral simulation and waveform analysis using Vivado.

---

**Author:** Saran Rajasekhar

**Department:** Electronics and Computer Science Engineering

**Technical Interests:** RTL Design | VLSI | Digital Electronics | Embedded Systems
