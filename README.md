# Advanced Multi-Function Digital Clock System using Verilog HDL

## Overview

This project implements an Advanced Multi-Function Digital Clock System using Verilog HDL. The design demonstrates core VLSI and FPGA concepts including timekeeping, alarm generation, snooze functionality, 12/24-hour display formats, button debouncing, finite state machine (FSM) based user interface control, and seven-segment display scanning.

The project is simulation-ready and verified using Icarus Verilog and GTKWave.

---

## Features

* Real-Time Clock (HH:MM:SS)
* Alarm Functionality
* 5-Minute Snooze Feature
* 12-Hour / 24-Hour Display Mode
* User Interface FSM
* Button Debouncing
* Clock Enable Tick Generation
* Seven-Segment Display Scanner
* Modular RTL Design
* Simulation and Waveform Verification

---

## System Architecture

Clock Input
↓
Clock Enable Tick Generator
↓
Timekeeper Module
↓
Current Time (HH:MM:SS)
↓
Alarm Controller
↓
Alarm Output / Snooze Logic
↓
UI Controller FSM
↓
Seven Segment Scanner
↓
Display Output

---

## RTL Modules

### clock_enable_tick.v

Generates periodic enable ticks without creating additional clock domains.

### button_debouncer.v

Removes switch bounce and generates stable button events.

### timekeeper.v

Maintains hours, minutes, and seconds counters.

### alarm_controller.v

Implements alarm comparison, alarm activation, and snooze control.

### ui_controller_fsm.v

Controls operating modes and user interactions.

### seven_segment_scanner.v

Drives multiplexed seven-segment displays.

### digital_clock_top.v

Top-level integration of all modules.

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* VS Code

---

## Simulation Flow

### Compile

```bash
iverilog -g2012 -o digital_clock_sim rtl/*.v tb/digital_clock_top_tb.v
```

### Run Simulation

```bash
vvp digital_clock_sim
```

### Open Waveform

```bash
gtkwave digital_clock.vcd
```

---

## Verification Results

| Test Case                         | Status |
| --------------------------------- | ------ |
| RTL Compilation                   | PASS   |
| Simulation Execution              | PASS   |
| Timekeeper Verification           | PASS   |
| UI FSM Verification               | PASS   |
| Alarm Controller Verification     | PASS   |
| Seven Segment Output Verification | PASS   |
| VCD Generation                    | PASS   |

---

## Project Structure

```text
Advanced-Multi-Function-Digital-Clock-System-Using-Verilog-HDL/

├── rtl/
│   ├── alarm_controller.v
│   ├── button_debouncer.v
│   ├── clock_enable_tick.v
│   ├── digital_clock_top.v
│   ├── seven_segment_scanner.v
│   ├── timekeeper.v
│   └── ui_controller_fsm.v
│
├── tb/
│   └── digital_clock_top_tb.v
│
├── screenshots/
│   ├── simulation_waveform.png
│   ├── clock_counting_waveform.png
│   ├── ui_fsm_waveform.png
│   ├── alarm_controller_waveform.png
│   └── seven_segment_display_waveform.png
│
├── reports/
│   └── simulation_results.txt
│
├── waveforms/
│   └── digital_clock.vcd
│
└── README.md
```

---

## Screenshots

## Simulation Waveform

![Simulation Waveform](screenshots/simulation_waveform.png)

## Clock Counting Waveform

![Clock Counting](screenshots/clock_counting_waveform.png)

## Alarm Controller Waveform

![Alarm Controller](screenshots/alarm_controller_waveform.png)

## UI FSM Waveform

![UI FSM](screenshots/ui_fsm_waveform.png)

## Seven Segment Display Waveform

![Seven Segment](screenshots/seven_segment_display_waveform.png)
---

## Learning Outcomes

* RTL Design Methodology
* Finite State Machine Design
* Digital Timekeeping Systems
* Alarm Logic Implementation
* Seven-Segment Display Control
* Simulation and Verification
* FPGA-Oriented Hardware Design
* Modular Verilog Coding Practices

---

## Future Enhancements

* Stopwatch Mode
* Countdown Timer
* Multiple Alarm Support
* AM/PM Indicator
* FPGA Board Deployment
* Buzzer Interface
* UART Time Configuration
* RTC Hardware Integration

---

## Author

Jatin Gujarathi

B.Tech Mechanical Engineering

Aspiring VLSI | FPGA | RTL Design Engineer
