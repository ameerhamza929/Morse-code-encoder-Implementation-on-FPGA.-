# Morse-code-encoder-Implementation-on-FPGA

This repository presents the implementation of a Morse code encoder designed for the Nexys A7 FPGA board. The project encodes decimal input from switches into Morse code sequences displayed using LEDs.

## Overview

The Morse code encoder takes 4-bit decimal inputs (0-9) from the board switches and converts them into their corresponding Morse code representations. The encoded output is transmitted via LEDs on the FPGA board, where dots and dashes are distinguished by LED pulse patterns.

## Features

- Support for encoding decimal digits 0-9 into Morse code
- Real-time encoding and transmission via LEDs
- Switch-based input mechanism for digit selection
- Multiple operating modes handled by mode controller
- Clock divider for frequency management
- 7-segment display support for visual feedback
- Fully synthesizable SystemVerilog implementation

## Hardware Requirements

- Nexys A7 FPGA Board
- 4 Switches for input (SW[3:0])
- LEDs for Morse code output
- Button inputs for control (btn1)
- Clock source (100 MHz)
- Reset signal

## Project Structure

### RTL (Register Transfer Level) Modules

- **topmodule.sv**: Top-level module that instantiates and connects all submodules
- **Moorse_encoder.sv**: Core encoder module that converts 4-bit digits to 5-bit Morse patterns
  - Input: 4-bit digit (0-9)
  - Output: 5-bit Morse pattern (0 for dot, 1 for dash)
- **FSMmode1.sv**: Finite State Machine that controls the output sequence
  - Manages LED timing and pulse generation
  - Handles shift registers for Morse pattern transmission
  - Tracks digit count and completion status
- **modehandler.sv**: Mode control and input management
  - Processes button inputs and switch settings
  - Manages operating modes
  - Controls data validity signals
- **clock_divider.sv**: Programmable clock frequency divider
  - Configurable input and output frequencies
  - Generates lower frequency clock for timing control
- **display.sv**: 7-segment display driver
  - Provides visual feedback of input and status
  - Multiplexed display control
- **seg7dec.sv**: 7-segment BCD decoder
  - Converts 4-bit BCD to 7-segment display codes

## Constraints

The constraints folder contains FPGA pin mapping and timing constraints for the Nexys A7 board.

## Morse Code Mapping

The encoder uses the following mapping for digits 0-9:

- 0: 11111 (5 dashes)
- 1: 01111 (1 dot, 4 dashes)
- 2: 00111 (2 dots, 3 dashes)
- 3: 00011 (3 dots, 2 dashes)
- 4: 00001 (4 dots, 1 dash)
- 5: 00000 (5 dots)
- 6: 10000 (1 dash, 4 dots)
- 7: 11000 (2 dashes, 3 dots)
- 8: 11100 (3 dashes, 2 dots)
- 9: 11110 (4 dashes, 1 dot)

## Operation

1. Select a digit (0-9) using the 4-bit switch input
2. Press button 1 to store the digit
3. The FSM processes the stored digit and outputs its Morse code representation via LED
4. The 7-segment display shows the current input value
5. Multiple digits can be encoded in sequence

## Design Details

### Clock Management
- Board clock: 100 MHz
- Configurable output frequency via clock divider module
- Allows flexible timing for Morse code generation

### State Machine
The FSMmode1 module implements a 7-state finite state machine:
- State 0: Idle
- State 1-6: Progressive output stages
- Each state handles Morse pattern shifting and LED control

### Data Flow
- Input switches provide 4-bit digit
- Mode handler validates and buffers input
- Morse encoder converts digit to 5-bit pattern
- FSM sequences the output on LED with appropriate timing

## Simulation and Testing

The design is fully synthesizable and testable on the Nexys A7 FPGA board. The implementation has been validated with LED outputs for Morse code transmission.

## Language

- SystemVerilog: 100%

## Future Enhancements

- Extended character set support (letters A-Z)
- Speed adjustment controls
- Audio output for Morse code transmission
- Wireless transmission capability
- Display of Morse code on LCD panel

## Author

Ameer Hamza
