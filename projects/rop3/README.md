# ROP3 RTL Architecture and Equivalence Study

Three Verilog designs implement a ternary raster operation. Each output bit applies an 8-bit truth table to three aligned operand bits. The implementation also supports operand ordering before function evaluation.

## Implementations

| RTL | Approach |
| --- | --- |
| [`rop3_lut16.v`](rtl/rop3_lut16.v) | Case-based implementation for 15 selected operations |
| [`rop3_lut256.v`](rtl/rop3_lut256.v) | Case-based Boolean expressions for all 256 truth tables |
| [`rop3_smart.v`](rtl/rop3_smart.v) | Uses the three operand bits as a truth-table index for each output bit |

The three designs share a registered interface. The operand-order selector supports direct mapping and three permutations of the minimum, median, and maximum input words. The variations make it possible to compare how the same operation maps to an RTL datapath.

## Verification result

The original self-checking bench was rerun with Icarus Verilog 13.0. Smart and LUT256 matched across **256 modes × 4 operand orders × 4,096 four-bit input combinations**, for **4,194,304 comparisons**. The bench compared output data and valid signals. The selected-operation LUT16 was the reference in a separate testbench.

The full sweep establishes agreement between the two implementations for the specified input space. A separately written oracle would also check for common errors in both.

## Run the independent scoreboard

```sh
iverilog -g2012 -s rop3_tb -o rop3.vvp rtl/*.v tb/rop3_tb.sv
vvp rop3.vvp
```

The published testbench builds its own truth-table oracle. It exercises every two-bit input combination, opcode and operand order across all three RTL implementations. It also checks an invalid input bubble.

## Project context

Academic RTL design and verification project. This page includes the implementation RTL and summarizes the original regression. The published files contain no vector dumps or course collateral.

[Back to selected projects](../../README.md)

