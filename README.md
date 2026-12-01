# Four-Way Traffic Light Controller using Verilog HDL

<p align="center">
  <b>FSM-Based RTL Design and Behavioral Simulation</b>
</p>

## 1. Project Overview

This project implements a Four-Way Traffic Light Controller using Verilog Hardware Description Language (HDL).

The controller manages traffic signals for two opposing road directions:

- North-South (NS)
- East-West (EW)

A **Moore Finite State Machine (FSM)** is used to control the sequence of traffic signals. The design consists of four states, ensuring that one direction receives a green signal while the other direction remains red.

The project is developed and verified through RTL behavioral simulation using **AMD Vivado 2026.1**.

## 2. Project Objectives

- Design a traffic light controller using Verilog HDL.
- Understand and implement a Moore FSM.
- Develop sequential and combinational logic.
- Implement asynchronous reset functionality.
- Verify FSM transitions using a Verilog testbench.
- Analyze simulation waveforms using Vivado Simulator.

## 3. Tools and Technologies

| Technology | Application |
|---|---|
| Verilog HDL | RTL design |
| AMD Vivado 2026.1 | Design and simulation environment |
| Vivado Simulator (XSim) | Behavioral simulation |
| Moore FSM | Control architecture |

## 4. System Architecture

The controller consists of the following functional blocks:

1. Clock input
2. Reset input
3. FSM state register
4. State transition logic
5. Output decoding logic
6. North-South traffic signal outputs
7. East-West traffic signal outputs

### Block Diagram

![Block Diagram](docs/block_diagram.png)

## 5. FSM Design

The design uses a **4-state Moore Finite State Machine**.

### State Transition Sequence

S0 → S1 → S2 → S3 → S0

### State Description

| State | North-South | East-West |
|---|---|---|
| S0 | GREEN | RED |
| S1 | YELLOW | RED |
| S2 | RED | GREEN |
| S3 | RED | YELLOW |

### Traffic Light Encoding

Each traffic signal is represented using a 3-bit output.

| Signal | Binary Encoding |
|---|---|
| RED | 3'b100 |
| YELLOW | 3'b010 |
| GREEN | 3'b001 |

### FSM State Diagram

![FSM State Diagram](docs/fsm_state_diagram.png)

## 6. RTL Implementation

**Main module:** `traffic_light_controller`

### Input Ports

| Port | Width | Description |
|---|---|---|
| clk | 1 bit | Clock input |
| reset | 1 bit | Active-high asynchronous reset |

### Output Ports

| Port | Width | Description |
|---|---|---|
| ns_light | 3 bits | North-South traffic signals |
| ew_light | 3 bits | East-West traffic signals |

### Design Characteristics

- Moore FSM architecture.
- Four encoded states using a 2-bit state register.
- State transitions on every positive clock edge.
- Active-high asynchronous reset.
- Combinational output decoding using `always @(*)`.

## 7. RTL Schematic

The RTL schematic generated using Vivado represents the logic structure inferred from the Verilog design.

![RTL Schematic](docs/rtl_schematic.png)

## 8. Testbench and Simulation

The design is verified using a separate Verilog testbench.

**Testbench module:** `traffic_light_controller_tb`

### Testbench Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Clock half-period | 5 ns |
| Reset type | Active-high asynchronous |
| Initial state | S0 |
| Simulation duration | 110 ns |
| Simulation type | Behavioral simulation |

### Verification Process

1. Initialize the clock to logic LOW.
2. Assert reset to initialize the FSM to S0.
3. Release reset after 10 ns.
4. Generate clock transitions every 5 ns.
5. Observe FSM transitions and traffic signal outputs.
6. Verify the repeating four-state sequence.

### Simulation Waveform

![Simulation Waveform](simulation/waveform/traffic_light_waveform.png)

### Simulation Results

The behavioral simulation is used to observe and verify:

- Reset operation.
- Sequential FSM state transitions.
- North-South signal outputs.
- East-West signal outputs.
- Correct traffic signal sequence.

Refer to [Simulation Results](simulation/results/simulation_results.md) for detailed observations.

## 9. Repository Structure

```text
four-way-traffic-light-controller/
│
├── README.md
│
├── rtl/
│   └── traffic_light_controller.v
│
├── testbench/
│   └── traffic_light_controller_tb.v
│
├── simulation/
│   ├── waveform/
│   │   └── traffic_light_waveform.png
│   │
│   └── results/
│       └── simulation_results.md
│
└── docs/
    ├── block_diagram.png
    ├── fsm_state_diagram.png
    ├── rtl_schematic.png
    └── project_overview.md
```

## 10. Hardware Implementation Status

This project has been developed and verified through RTL behavioral simulation using AMD Vivado 2026.1.

No physical FPGA development board was used.

Therefore:

- No physical hardware testing has been performed.
- FPGA pin assignments are not included.
- No XDC constraints file is provided.

## 11. Future Enhancements

- Timer-based traffic signal transitions.
- Pedestrian crossing functionality.
- Emergency vehicle priority.
- Vehicle-density-based adaptive traffic control.
- Independent control of all four road directions.

## 12. Learning Outcomes

Through this project, the following concepts were explored:

- RTL design using Verilog HDL.
- Moore Finite State Machine architecture.
- Sequential and combinational logic.
- State encoding and transition logic.
- Verilog testbench development.
- Behavioral simulation and waveform analysis.
- RTL schematic analysis using Vivado.

## 13. Author

**Saran Rajasekhar**

Electronics and Computer Science Engineering

**Areas of Interest:** RTL Design | VLSI | Digital Electronics | Embedded Systems

---

*This project is part of my journey into RTL design and digital hardware development, starting with fundamental FSM-based designs and progressing towards more advanced digital systems.*
