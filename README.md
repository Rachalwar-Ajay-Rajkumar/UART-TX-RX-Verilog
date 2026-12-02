UART Transmitter and Receiver using Verilog

Project Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) using Verilog HDL.

Modules

- "Transmitter.v" – UART transmitter module
- "Receiver.v" – UART receiver module
- "UART.v" – Top-level UART module
- "UART_TB.v" – Testbench for simulation

Simulation Tool

QuestaSim

Test Results

The UART loopback simulation was successfully tested with two data values:

Input Data| Received Data| Error
A5| A5| 0
3C| 3C| 0

Both test cases completed successfully.

How to Run

1. Compile all Verilog files in QuestaSim.
2. Simulate the "uart_tb" module.
3. Observe the output and waveform.

Author

Ajay Rajkumar Rachalwar
