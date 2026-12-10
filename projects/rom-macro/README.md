# 512-bit ROM Macro: Layout and Read Timing

A transistor-level 32-wordline × 16-bitline ROM array that reads two bits at a time. The project follows the read path from address decode through bitline sensing and compares schematic simulation with extracted layout simulation.

## Read path

```text
Address latch -> Row and column decode -> ROM array / precharged bitlines
                                                   |
                                                   v
                                       Column mux -> sense amp -> latch
```

The timing controller coordinates precharge, wordline selection, and sense enable. The selected bitlines need time to develop a readable difference before sensing. The output latches hold the data after sensing ends.

## Results

| Metric at TT, 25 °C | Pre-layout | Post-layout |
| --- | ---: | ---: |
| Access time | 1.565 ns | 1.785 ns |
| Average power | 448.347 µW | 564.8 µW |
| Layout area | — | ≈5,251 µm² |

The extracted result added 0.220 ns of access time under the reported conditions. The project report documents readback checks at the four corners of the array. The figures are from simulation.

## Run the digital read model

```sh
iverilog -g2012 -s rom_tb -o rom.vvp rtl/rom_read_model.sv tb/rom_tb.sv
vvp rom.vvp
```

The standalone RTL models the precharge and sense sequence with generated contents. Its bench checks all 256 addresses, read timing, latched address behavior, and reset during a read. The custom layout results above come from the original transistor-level team implementation.

## Project context

Team academic project. The figures describe the team implementation. This portfolio page summarizes the read path and reported measurements.

[Back to selected projects](../../README.md)

