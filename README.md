# UART Transmitter using Verilog HDL

## 1. Project Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) transmitter using Verilog HDL.

The transmitter converts parallel 8-bit data into serial data and sends it one bit at a time through the TX line. An FSM (Finite State Machine) controls the transmission process.
The design is simulated using EDA Playground.

## 2. Project Specifications

| Parameter | Specification |
|-----------|---------------|
| Project Name | UART Transmitter Design |
| Design Language | Verilog HDL |
| Communication Type | Serial Communication |
| Clock Frequency | 50 MHz |
| Clock Period | 20 ns |
| Data Width | 8 bits |
| Parity | None |
| Stop Bits | 1 |
| UART Configuration | 8N1 |
| Data Transmission | LSB First |
| FSM States | IDLE, START, DATA, STOP |
| Simulation Tool | EDA Playground |
| CLKS_PER_BIT | 4 |

## 3. Working Principle

The UART transmitter operates using four FSM states:

| State | State Encoding | Function |
|-------|----------------|----------|
| IDLE | 2'b00 | Waits for a transmission request. |
| START | 2'b01 | Sends the start bit (logic LOW). |
| DATA | 2'b10 | Sends 8 data bits, one at a time. |
| STOP | 2'b11 | Sends the stop bit (logic HIGH). |

### Transmission Sequence

IDLE → START → DATA → STOP → IDLE

The UART transmitter sends the Least Significant Bit (LSB) first.

The transmission follows this sequence:

IDLE → START → DATA → STOP → IDLE

The UART transmitter sends the least significant bit (LSB) first.

For example, the input data "8'b11001010" (CA in hexadecimal) is transmitted in this order:

"0 → 1 → 0 → 1 → 0 → 0 → 1 → 1"

## 4. Baud Rate and Clock Configuration

The baud counter controls how long each transmitted bit remains on the TX line.
The number of clock cycles per bit is calculated using:

"CLKS_PER_BIT = Clock Frequency / Baud Rate"
For a 50 MHz clock and 9600 baud:
"CLKS_PER_BIT = 50,000,000 / 9600 ≈ 5208"

For faster simulation, CLKS_PER_BIT = 4 is used in the testbench. This reduces the simulation time while allowing the transmission sequence to be observed.

Note: The simulation uses CLKS_PER_BIT = 4; 5208 is the calculated value for 9600 baud at 50 MHz.

## 5. Project Structure

File| Description
"uart_tx.v"| Main UART transmitter design
"tb_uart_tx.v"| Testbench for simulating the transmitter
"README.md"| Project documentation


## 6. Simulation Results and Waveform Analysis

The UART transmitter was simulated using EDA Playground. The following waveforms show the overall transmission, FSM operation, and internal signal behaviour.

[EDA Playground simulation link](https://edaplayground.com/x/b7zg)

6.1 Initial UART Waveform

[Initial UART Waveform](uart_tx_initial_waveform.png)

Observation:

- "clk" provides the clock signal to the design.
- "reset" initializes the transmitter.
- "tx_start" requests a new transmission.
- "tx_data" contains the 8-bit input data.
- "tx" is the serial output line.
- "busy" indicates whether transmission is in progress.

This waveform provides an overall view of the UART transmitter operation.

6.2 FSM State Waveform

[FSM State Waveform](uart_tx_fsm_waveform.png)

Observation:

The waveform shows the transitions between the four FSM states:

- IDLE (0): The transmitter waits for a request.
- START (1): The start bit is transmitted.
- DATA (2): The 8 data bits are transmitted sequentially.
- STOP (3): The stop bit is transmitted.

After completing the transmission, the FSM returns to the IDLE state.

6.3 Detailed  UART Waveform

[Detailed UART Waveform](uart_tx_final_waveform.png)

Observation:

This waveform provides a closer look at the internal working of the UART transmitter.

- "state[1:0]" represents the current FSM state.
- "bit_count[2:0]" tracks the data bit being transmitted.
- "baud_count" counts clock cycles for each bit period.
- "tx_data" displays the input data.
- "tx" shows the serial output.
- "busy" remains HIGH during transmission and returns LOW after completion.

The waveform helps verify the sequential transmission of data bits and the operation of the internal counters.

## 7. Functional Verification

The following behaviours were checked through simulation waveforms:

|Test| Expected Behaviour |
|----|--------------------|
|Reset| Transmitter returns to IDLE|
|Start Bit| TX line goes LOW|
|Data Transmission| 8 data bits are transmitted sequentially|
|LSB First| Least significant bit is transmitted first|
|Stop Bit| TX line goes HIGH|
|Busy Signal| HIGH during transmission and LOW after completion|

## 8. Tools Used

- Verilog HDL
- EDA Playground
- EPWave waveform viewer
- Icarus Verilog 12.0

## 9. Learning Outcomes

Through this project, I learned:

- Basics of UART serial communication.
- Designing an FSM using Verilog HDL.
- Understanding IDLE, START, DATA, and STOP states.
- Using counters for timing control.
- Serial transmission of 8-bit data.
- Writing testbenches and analysing simulation waveforms.

## 10. Conclusion

This project helped me understand the working of UART serial communication and its implementation using Verilog HDL. The simulation waveforms were used to observe the FSM transitions, data transmission, and internal counter operation.



