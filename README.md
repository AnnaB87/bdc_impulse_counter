# BCD Pulse Counter with OLED Display and UART Interface

Hardware Description Languages (HDL) laboratory project developed at **AGH University of Krakow (WFIIS)**. 
The system counts pulses from an external source, displays messages or counter values on a **ZedBoard** OLED display, and communicates with a PC over **USB-UART**.

---

## Overview

Planned system capabilities:

- Display messages sent from a PC over USB-UART on the Zedboard OLED display.
- Count pulses from an external generator/source and display the count on the OLED screen.
- Start/control counting via a UART command specifying the measurement duration.
- Return the most recently counted pulse value to the PC in response to a query.

---

## Key Signals
| Signal | Direction / Role | Description |
| :--- | :--- | :--- |
| `impuls` | Input | External pulses to be counted |
| `start_stop` | Control | Starts and stops pulse counting |
| `number` | Internal | Current counter state in BCD format ($n$ decades) |
| `ready` | Status | Indicates counter readiness / completion handshake with UART |
| `ascii_counter` | Internal | Current counter value converted to ASCII ($n$ characters) |
| `ascii_uart` | Internal | Message received from the PC over UART |
| `source_address` | Control | Selects MUX input (`ascii_counter` vs. `ascii_uart`) for OLED |
| `ascii` | Internal | Selected ASCII stream fed into the OLED controller |
