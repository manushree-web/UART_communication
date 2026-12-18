# UART Communication Interface

A Verilog-based UART transmitter and receiver with a loopback testbench. The testbench sends data through the transmitter, routes the serial output to the receiver, and checks the received byte.

## Features

- 8-bit UART data transfer using the 8N1 frame format.
- Separate transmitter and receiver modules.
- TX-to-RX loopback verification.
- `tx_done` and `rx_valid` status signals.

## Tools and Configuration

| Setting | Value |
|---|---|
| HDL | Verilog |
| Simulation | AMD Vivado 2025.2 |
| Clock frequency | 50 MHz |
| Baud rate | 9600 bps |
| Frame format | 8 data bits, no parity, 1 stop bit (8N1) |

The design configuration uses `CLKS_PER_BIT = 5208`. For faster simulation, the testbench sets `CLKS_PER_BIT = 16` for both the transmitter and receiver.

## Project Structure

```text
.
├── uart_tx.v   # UART transmitter
├── uart_rx.v   # UART receiver
├── uart_top.v  # Connects the transmitter and receiver
├── uart_tb.v   # Loopback testbench
└── README.md
```

## How It Works

1. The testbench provides the input byte to the transmitter.
2. The transmitter sends the byte as a serial UART frame.
3. The serial output is connected to the receiver.
4. The receiver reconstructs the byte and asserts `rx_valid`.
5. The testbench compares the received byte with the input.

## Simulation Result

| Transmitted data | Received data | Result |
|---|---|---|
| `8'h55` | `8'h55` | PASS |

The observed waveform confirms that `rx_valid` indicates successful reception and `tx_done` indicates that transmission is complete.
## Simulation Waveform

[![UART loopback simulation waveform](images/UART.png)](images/UART.png)
