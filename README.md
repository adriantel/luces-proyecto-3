# LED Control System – Project 3

Digital systems project developed using Verilog and Intel Quartus Prime.

## Overview

This project implements a digital LED control system using Verilog HDL. It includes several hardware modules responsible for control logic, counters, finite state machines (FSMs) and LED management.

## Features

- Modular hardware design using Verilog HDL.
- Finite State Machines (FSMs) for control logic.
- Counter modules and variable counter implementations.
- Moore and Mealy finite state machines.
- Speed control functionality.
- Independent testbenches for module verification.

## Project Structure

```text
P3/
├── src/
│   ├── counter.v
│   ├── counter_variable.v
│   ├── FSM_light.v
│   ├── FSM_speed.v
│   ├── luces_moore.v
│   ├── luces_speed.v
│   └── speed_control.v
│
├── testbench/
│   ├── tb_FSM_speed.v
│   ├── tb_counter_variable.v
│   ├── tb_luces_moore.v
│   ├── tb_luces_speed.v
│   └── tb_speed_control.v
├── docs/
│   └── Project_3_Report.pdf
├── P3.qpf
├── P3.qsf
├── .gitignore
└── README.md
```

## Simulation and Verification

The project includes dedicated testbenches to verify the behavior of the different hardware modules.

The testbenches are located in the `testbench/` directory and are intended to be executed using ModelSim.

## Implementation

- **FPGA Family:** Intel Cyclone IV E
- **FPGA Device:** EP4CE115F29C7
- **Design Software:** Intel Quartus Prime 17.1
- **Simulation:** ModelSim
- **HDL:** Verilog
- **Top-Level Entity:** `luces_speed`

![FPGA implementation](docs/images/fpga_implementation.png)

## Documentation

The complete technical report is available in [`docs/Project_3_Report.pdf`](docs/Project_3_Report.pdf).

The report includes:
- Hardware architecture and module descriptions.
- Moore and Mealy finite state machine implementations.
- Variable modulus counter design.
- ModelSim simulation waveforms and verification results.
- FPGA board implementation and functional testing.

## Authors

- **Diego Alonso Romera**     [GitHub Profile](https://github.com/di0603)
- **Adrián Rubio Hervás**     [GitHub Profile](https://github.com/adriantel)


