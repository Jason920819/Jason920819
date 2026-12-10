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

## Project context

Team academic project. The figures describe the team implementation. This portfolio page summarizes the read path and reported measurements.

[Back to selected projects](../../README.md)

