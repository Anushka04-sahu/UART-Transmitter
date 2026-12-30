UART Transmitter using Verilog HDL

1. Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) Transmitter using Verilog HDL.

The main aim of this project is to understand how parallel data is converted into serial data and transmitted one bit at a time.

The design uses a Finite State Machine (FSM) to control the transmission process. The design was simulated using EDA Playground and Icarus Verilog.

2. UART Specifications

Parameter| Value
Clock Frequency| 50 MHz
Clock Period| 20 ns
Data Bits| 8
Parity| None
Stop Bits| 1
Frame Format| 8N1
Transmission Order| LSB First
CLKS_PER_BIT (simulation)| 4

Note: A "CLKS_PER_BIT" value of 4 is used in the testbench to make simulation faster and easier to observe. For a 50 MHz clock and a target baud rate of 9600, the calculated value would be approximately 5208.

3. Working Principle

UART transmission takes place through four main FSM states:

- IDLE: The transmitter waits for a transmission request. The TX line remains HIGH.
- START: When a transmission request is received, the transmitter sends a LOW start bit.
- DATA: The 8 data bits are transmitted one by one, starting from the Least Significant Bit (LSB).
- STOP: After all 8 data bits are transmitted, a HIGH stop bit is sent.

After completing the transmission, the FSM returns to the IDLE state.

The transmission sequence is:

"IDLE → START → DATA → STOP → IDLE"

4. Baud Counter and CLKS_PER_BIT

The UART transmitter uses a counter called "baud_count" to control the duration of each transmitted bit.

The number of clock cycles required for one bit is calculated using:

[
CLKS_PER_BIT = \frac{Clock\ Frequency}{Baud\ Rate}
]

For the actual simulation:

- Clock period = 20 ns
- Clock frequency = 50 MHz
- CLKS_PER_BIT = 4

The "baud_count" counter counts clock cycles and helps determine when the transmitter should move to the next bit.

Using 4 clock cycles per bit makes the simulation shorter and allows the transmission process to be observed easily in the waveform viewer.

5. Project Structure

UART/
│
├── uart_tx.v
├── tb_uart_tx.v
├── README.md
│
└── waveforms/
    ├── initial.png
    ├── fsm.png
    └── detailed.png

- "uart_tx.v" – Contains the UART transmitter design.
- "tb_uart_tx.v" – Contains the testbench used to verify the design.
- "waveforms/" – Contains the simulation waveform screenshots.

6. Simulation Results and Waveform Analysis

6.1 Initial UART Waveform

"Initial UART Waveform" (waveforms/initial.png)

Explanation:

This waveform shows the overall operation of the UART transmitter.

The important signals are:

- "clk" – Provides the clock signal.
- "reset" – Initializes the transmitter.
- "tx_start" – Requests the transmitter to begin sending data.
- "tx_data[7:0]" – Contains the 8-bit parallel input data.
- "tx" – Carries the serial output.
- "busy" – Indicates whether the transmitter is currently transmitting.

When "tx_start" is activated, the transmitter accepts the input data and begins the transmission process.

6.2 FSM Waveform

"FSM Waveform" (waveforms/fsm.png)

Explanation:

This waveform shows how the Finite State Machine controls the UART transmission.

The FSM has four states:

State| Binary Value| Decimal Value
IDLE| 00| 0
START| 01| 1
DATA| 10| 2
STOP| 11| 3

The transmitter moves through the following sequence:

"IDLE → START → DATA → STOP → IDLE"

- In IDLE, the transmitter waits for a request.
- In START, the TX line becomes LOW.
- In DATA, the input bits are transmitted one by one.
- In STOP, the TX line becomes HIGH.

This waveform helps us understand how the FSM controls each stage of transmission.

6.3 Detailed Internal UART Waveform

"Detailed UART Waveform" (waveforms/detailed.png)

Explanation:

This waveform provides a closer look at the internal signals of the UART transmitter.

The important signals are:

- "state[1:0]" – Shows the current FSM state.
- "bit_count[2:0]" – Tracks which data bit is currently being transmitted, from bit 0 to bit 7.
- "baud_count[12:0]" – Counts clock cycles for each bit period.
- "tx" – Shows the actual serial output.
- "tx_data[7:0]" – Shows the original parallel input data.
- "busy" – Indicates whether transmission is in progress.

For example, when the input data is:

"8'b11001010"

The data is transmitted LSB first in this order:

"0 → 1 → 0 → 1 → 0 → 0 → 1 → 1"

The START bit is LOW, followed by the 8 data bits and then the HIGH STOP bit.

The detailed waveform helps us understand how the FSM, bit counter and baud counter work together to transmit data serially.

7. Functional Verification

The UART transmitter was checked for the following behaviours:

1. Start Bit Generation: The TX output becomes LOW during the START state.
2. Data Transmission: All 8 data bits are transmitted sequentially.
3. LSB-First Transmission: The Least Significant Bit is transmitted first.
4. Stop Bit Generation: The TX output becomes HIGH during the STOP state.
5. Busy Signal: The BUSY signal becomes HIGH during transmission and LOW after completion.
6. Reset Operation: When reset is activated, the transmitter returns to its initial IDLE condition.

8. Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

9. Learning Outcomes

Through this project, I learned:

- The basics of UART serial communication.
- How parallel data is converted into serial data.
- How to design a Finite State Machine using Verilog.
- How counters are used for timing and bit selection.
- How to write a Verilog testbench.
- How to simulate and analyse digital waveforms.

10. Conclusion

This project helped me understand the working of UART serial communication and its implementation using Verilog HDL.

I gained practical experience with FSM design, counters, serial data transmission, testbench development and waveform analysis.

It was a useful hands-on project for strengthening my digital electronics and Verilog fundamentals.
