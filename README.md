# FPGA Smart Elevator Control System

A Verilog-based elevator controller designed and simulated using Xilinx Vivado.

## Overview
This project implements a smart elevator controller as a finite-state design. It takes floor requests and floor sensor feedback, drives the motor up or down, opens the door when the requested floor is reached, and handles emergency stop with an alarm.

## Tools Used
- Vivado (Xilinx / AMD)
- Verilog HDL
- Vivado Simulator (XSim)

## Files
| File | Description |
|------|-------------|
| `Elevator_control.v` | Design module (elevator controller) |
| `Elevator_controlsys_tb.v` | Testbench for simulation |

## Inputs
| Signal | Description |
|--------|-------------|
| `clk` | System clock |
| `reset` | Resets the system to the ground floor |
| `requested_floor` | Floor requested by the user |
| `floor_sensor` | Current floor detected by the sensor |
| `emergency_stop` | Stops the elevator immediately |

## Outputs
| Signal | Description |
|--------|-------------|
| `current_floor` | Current floor of the elevator |
| `motor_up` | Motor runs upward |
| `motor_down` | Motor runs downward |
| `door_open` | Door opens when the floor is reached |
| `alarm` | Activated on emergency stop |

## How to Simulate
1. Open Vivado and create a new project.
2. Add `Elevator_control.v` as a **design source**.
3. Add `Elevator_controlsys_tb.v` as a **simulation source**.
4. Set the testbench as the top module.
5. Run **Simulation > Run Behavioral Simulation**.
6. Check the waveform for floor movement, door and alarm behavior.

## Simulation Result
(Add your waveform screenshot here)

## Author
Babypriyaa
