# UART Controller Design and Verification

**Verilog | SystemVerilog | FSM | Serial Communication | ModelSim**

Designed and verified an 8-bit Universal Asynchronous Receiver Transmitter (UART) Controller capable of reliable serial data transmission and reception using FSM-based transmitter and receiver architectures with configurable baud rate generation and loopback testing.

---

## Skills Demonstrated

* Verilog RTL Design
* SystemVerilog Verification
* Finite State Machine (FSM) Design
* Serial Communication Protocols
* Timing Control and Synchronization
* Baud Rate Generation
* Functional Verification Methodology
* ModelSim Simulation and Debugging
* Waveform Analysis

---

## Output Waveform

![Output](Waveforms/waveform_run.png)

---

![Output](Waveforms/Uart_trancscript.png)

### Data Flow

```text
Parallel Data
      │
      ▼
+----------------+
|    UART TX     |
+----------------+
      │
      │ tx_serial
      ▼
+----------------+
|    UART RX     |
+----------------+
      │
      ▼
Parallel Data
```

### Additional Components

* Baud Rate Generator
* TX Finite State Machine
* RX Finite State Machine
* Loopback Connection
* Error Detection Logic

---

## Problem Statement

Modern embedded systems require efficient serial communication interfaces to exchange data between processors, sensors, peripherals, and communication modules.

UART (Universal Asynchronous Receiver Transmitter) is one of the most widely used serial communication protocols due to its simplicity and low hardware requirements.

Reliable UART communication requires:

* Accurate baud rate generation
* Start bit detection
* Stop bit detection
* Proper timing control
* Error handling mechanisms

This project implements and verifies a complete UART Controller capable of serial transmission, reception, and loopback communication.

---

## Features

* 8-bit UART Communication
* Configurable Baud Rate Generator
* UART Transmitter
* UART Receiver
* Separate TX and RX Finite State Machines
* Start Bit Detection
* Stop Bit Generation
* Loopback Verification
* Self-checking Testbench
* Synthesizable RTL

---

## RTL Modules

```text
RTL/
├── baud_generator.v
├── tx_fsm.v
├── uart_tx.v
├── rx_fsm.v
├── uart_rx.v
└── uart_top.v
```

---

## Verification Environment

```text
Verification/
└── tb_uart.sv
```

---

## Verification Results

| Test Case                  | Result |
| -------------------------- | ------ |
| Reset Verification         | PASS   |
| Single Byte Transmission   | PASS   |
| Multiple Byte Transmission | PASS   |
| Valid Frame Reception      | PASS   |
| Invalid Frame Reception    | PASS   |
| Loopback Communication     | PASS   |
| Continuous Transmission    | PASS   |
| Random Data Testing        | PASS   |

---

## UART Protocol

A UART frame consists of:

```text
| Start Bit | Data Bits (8) | Stop Bit |
|     0      |   D0-D7       |     1    |
```

Example Frame:

```text
Idle -> Start -> Data Bits -> Stop -> Idle
  1         0      10100110      1       1
```

---

## Simulation Results

### Single Byte Transmission

![Single Byte Transmission](Waveforms/waveform_tx_single.png)

---

### Multiple Byte Transmission

![Multiple Byte Transmission](Waveforms/waveform_tx_multiple.png)

---

### Valid Frame Reception

![Valid Reception](Waveforms/waveform_rx_valid.png)

---

### Loopback Communication

![Loopback Communication](Waveforms/waveform_loopback.png)

---

## FSM Design

### Transmitter FSM

```text
IDLE
  │
  ▼
START
  │
  ▼
DATA
  │
  ▼
STOP
  │
  ▼
IDLE
```

### Receiver FSM

```text
IDLE
  │
  ▼
START
  │
  ▼
DATA
  │
  ▼
STOP
  │
  ▼
DONE
  │
  ▼
IDLE
```

---

## Baud Rate Calculation

Example:

```text
System Clock Frequency = 50 MHz
UART Baud Rate         = 9600 bps

Clock Divider
= 50,000,000 / 9,600
≈ 5208 clock cycles
```

The baud generator generates periodic baud ticks that control the transmission and reception timing.

---

## Project Structure

```text
UART_Controller_Project
│
├── README.md
├── RTL/
├── Verification/
├── Simulation/
├── Images/
├── Documentation/
└── LICENSE
```

---

## How to Run

### Compile

```tcl
vlib work

vlog RTL/baud_generator.v
vlog RTL/tx_fsm.v
vlog RTL/uart_tx.v
vlog RTL/rx_fsm.v
vlog RTL/uart_rx.v
vlog RTL/uart_top.v

vlog Verification/tb_uart.sv
```

### Simulate

```tcl
vsim -voptargs=+acc work.tb_uart
add wave -r sim:/tb_uart/*
run -all
```

### Why +acc?

The `+acc` option preserves internal signals and allows visibility of:

* TX FSM States
* RX FSM States
* Baud Tick Generation
* Shift Registers
* Serial Data Signals
* Internal Counters

This greatly simplifies debugging and waveform analysis.

---

## Key Learnings

Through this project, I gained practical experience in:

* UART Protocol Implementation
* Finite State Machine Design
* Verilog RTL Development
* SystemVerilog Verification
* Serial Communication Timing Control
* Baud Rate Generation
* Functional Verification Methodology
* ModelSim Simulation and Debugging
* Waveform Analysis

---

## Applications

UART controllers are widely used in:

* Microcontrollers
* Embedded Systems
* FPGA Development Boards
* Sensor Interfaces
* GPS Modules
* Bluetooth Modules
* Serial Debug Consoles
* IoT Devices
* Industrial Communication Systems

---

## Technologies Used

* Verilog HDL
* SystemVerilog
* ModelSim-Intel FPGA Starter Edition
* Quartus Prime
* Git and GitHub
* Digital Design Concepts
* FSM Design Methodology

---

## Documentation

📄 [Project Report](Documentation/UART_Controller_Project.pdf)

---

## Author

**Kishore Vanapalli**

Bachelor of Technology (B.Tech) in Electronics and Communication Engineering (ECE)
Pragati Engineering College

Aspiring VLSI Physical Design Engineer with a strong foundation in Digital Electronics, Verilog HDL, RTL Design, and Computer Architecture. Passionate about semiconductor design and currently building expertise in RTL-to-GDSII Physical Design flow, including Static Timing Analysis (STA), Floorplanning, Placement, Clock Tree Synthesis (CTS), Routing, and Physical Verification.

Areas of Interest:
• Physical Design (RTL-to-GDSII)
• Static Timing Analysis (STA)
• Digital VLSI Design
• RTL Design and Verification
• ASIC Backend Design
• Semiconductor Design and Verification

