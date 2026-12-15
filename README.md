# wireless-communication-vhdl
A VHDL-based wireless communication system supporting text messaging and voice data transmission.
# 📡 Wireless Communication System Using VHDL

### A Digital Communication Project for Text and Voice Data Transmission

## 📌 Project Overview

This project aims to design and simulate a wireless communication system using VHDL. It focuses on communication between two devices, allowing users to transmit and receive text messages and voice data.

The system uses digital communication modules to process, transmit, and receive information.

## 🎯 Objectives

- Design a wireless communication architecture using VHDL.
- Implement text data transmission and reception.
- Develop UART transmitter and receiver modules.
- Implement a finite state machine (FSM) for communication control.
- Explore digital voice data transmission.
- Simulate communication between two devices.

## ⚙️ Project Features

- Two-way communication.
- Text message transmission.
- Text message reception.
- Voice data transmission concept.
- UART-based serial communication.
- Error detection.
- Real-time communication architecture.

## 🏗️ System Architecture

**Device A – Transmitter**

1. Input data
2. Data processing
3. UART transmitter
4. Wireless interface

**Device B – Receiver**

1. Wireless interface
2. UART receiver
3. Data processing
4. Output data

Both devices can operate as transmitter and receiver.

## 🛠️ Technologies Used

- VHDL
- Digital Electronics
- UART Communication
- Finite State Machine (FSM)
- EDA Playground
- GitHub

## 📂 Project Structure

```text
wireless-communication-vhdl/
│
├── README.md
├── src/
│   ├── uart_tx.vhd
│   ├── uart_rx.vhd
│   ├── transmitter.vhd
│   ├── receiver.vhd
│   └── top_module.vhd
│
├── testbench/
│   └── communication_tb.vhd
│
└── docs/
    └── block_diagram.png
```

## 🧪 Simulation

The initial development phase focuses on VHDL simulation of text communication between two devices.

Voice data transmission and hardware integration are planned as future development stages.

## 🚀 Future Enhancements

- Voice recording and playback.
- Wireless transceiver integration.
- FPGA hardware implementation.
- Improved error detection.
- User-friendly communication interface.

## 👩‍💻 Author

**Lathika S K**

Electronics and Communication Engineering Student

Interests: VLSI, PCB Design, Embedded Systems and Digital Communication.

---

⭐ This project is developed as an educational ECE project to explore digital communication using VHDL.
