# FPGA VGA Game Controller

A Verilog arcade game built around a gameplay state machine, PS/2 keyboard input, VGA graphics, and a seven-segment score display. The system runs the start, configuration, gameplay, and game-over screens in hardware.

## Architecture

```text
PS/2 keyboard -> key events -> gameplay FSM and score logic -> seven-segment display
                                        |
                                        v
VGA timing -> pixel coordinates -> pixel generator -> VGA output
```

- **Control.** The FSM switches screens, processes game events, and selects the display content. Score logic tracks the current, previous, and high scores.
- **Display.** VGA pixel coordinates drive image address generation. The pixel path selects either the game background or the active sprite.
- **Memory.** The original design reduced the stored resolution of backgrounds and sprites, then enlarged them during display. This fit the assets within the available memory.

## Run the standalone VGA game

```sh
iverilog -g2012 -s arcade_tb -o arcade.vvp rtl/arcade.sv tb/arcade_tb.sv
vvp arcade.vvp
```

The standalone core uses procedural graphics and synchronous key events. It generates 640 × 480 active video within an 800 × 525 raster. Provide a 25.175 MHz pixel clock and a board-specific input interface for hardware use. The bench tests hit and miss handling, the round timer, restart, and VGA horizontal sync. The original board project used PS/2 and a seven-segment display.

## Demonstration and project context

The project archive includes implemented FPGA artifacts and a board demonstration. The report records checks for input, screen changes, and scoring. This was a two-person academic project. I contributed RTL coding, project planning, and documentation. The project page focuses on the hardware architecture and the display-memory trade-off.

[Back to selected projects](../../README.md)

