&nbsp;**Single-Stage Pipeline Register (Valid/Ready Handshake)**



This repository contains a synthesizable SystemVerilog implementation of a

single-stage pipeline register using a standard valid/ready handshake

mechanism.



The design acts as a one-entry buffer between an input and output interface

and correctly handles backpressure without data loss or duplication.



&nbsp; **Design Overview**

\- Stores one data word internally

\- Accepts new data only when space is available

\- Holds data stable until the downstream interface is ready

\- Supports simultaneous consume and load in the same clock cycle

\- Resets to a clean, empty state



&nbsp;**Interface Behavior**

\- Input data is accepted when `in\_valid` and `in\_ready` are asserted

\- Output data is considered valid when `out\_valid` is high

\- Backpressure is applied using the `out\_ready` signal



&nbsp; **Reset**

\- Active-low asynchronous reset

\- Clears stored data and marks the buffer as empty



&nbsp;**Notes**

This module is intended as a simple RTL exercise to demonstrate understanding

of handshake-based data flow and pipeline control logic.



**Author**

**Persis Vemulakonda**



