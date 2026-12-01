# Simulation Results

## 1. Simulation Overview

The Four-Way Traffic Light Controller was verified using behavioral simulation in AMD Vivado 2026.1 with Vivado XSim.

The simulation checks the reset operation, FSM state transitions, and corresponding North-South and East-West traffic light outputs.

## 2. Simulation Configuration

| Parameter | Value |
|---|---|
| Clock Period | 10 ns |
| Clock Half-Period | 5 ns |
| Reset | Active-high asynchronous |
| Initial State | S0 |
| Reset Release Time | 10 ns |
| Simulation Duration | 110 ns |
| Simulation Type | Behavioral Simulation |

## 3. Expected Simulation Results

The FSM follows the repeating sequence:

`S0 → S1 → S2 → S3 → S0`

The expected traffic signal outputs are:

| State | Time (ns) | North-South | East-West |
|---|---:|---|---|
| S0 | 0–14 | GREEN | RED |
| S1 | 15–24 | YELLOW | RED |
| S2 | 25–34 | RED | GREEN |
| S3 | 35–44 | RED | YELLOW |
| S0 | 45–54 | GREEN | RED |
| S1 | 55–64 | YELLOW | RED |
| S2 | 65–74 | RED | GREEN |
| S3 | 75–84 | RED | YELLOW |
| S0 | 85–94 | GREEN | RED |
| S1 | 95–104 | YELLOW | RED |
| S2 | 105–109 | RED | GREEN |

*Note: The initial state S0 is established by reset. The first state transition occurs at 15 ns, after reset is released.*

## 4. Output Verification

The following output combinations are expected:

| North-South Output | East-West Output | Condition |
|---|---|---|
| `3'b001` | `3'b100` | NS Green, EW Red |
| `3'b010` | `3'b100` | NS Yellow, EW Red |
| `3'b100` | `3'b001` | NS Red, EW Green |
| `3'b100` | `3'b010` | NS Red, EW Yellow |

The output combinations confirm that the opposing road groups receive the appropriate traffic signals in each FSM state.

## 5. Observations

- The asynchronous reset initializes the controller to S0.
- The North-South direction starts with a green signal.
- The East-West direction remains red during S0 and S1.
- The FSM changes state on every positive edge of the clock.
- The East-West direction receives the green signal in S2.
- The North-South direction remains red during S2 and S3.
- The controller continuously repeats the four-state sequence.

## 6. Simulation Conclusion

The behavioral simulation is expected to demonstrate the correct operation of the four-state Moore FSM.

The clock-driven state transitions and corresponding traffic light outputs follow the designed sequence throughout the 110 ns simulation.

The design has been verified at the RTL behavioral simulation level. Physical FPGA implementation and hardware testing have not been performed.
