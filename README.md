# Chia-Sung Chang

**Digital hardware design · Design verification · Physical design**

**pls give me an internship**

I build Verilog designs, verify their behavior, and study how timing and layout affect the implementation.

## Selected hardware projects

| Project | Engineering focus | Evidence |
| --- | --- | --- |
| [QR Code Decoder RTL](https://github.com/Jason920819/qr-code-decoder-rtl) | SRAM-backed image scanning, rotation handling, and byte output | Synthetic full-image regression covers all orientations and two symbols per image |
| [Fixed-Point CNN RTL](https://github.com/Jason920819/fixed-point-cnn-rtl) | Three fixed-point convolutions, max pooling, a residual branch, global average pooling, and Softmax with banked SRAM | Self-checking Icarus Verilog testbenches with three end-to-end cases (`make test`) |
| [ROP3 RTL Equivalence Study](https://github.com/Jason920819/rop3-rtl) | Three RTL implementations of a ternary raster operation | 4,194,304 Smart-versus-LUT256 comparisons passed |
| [512-bit ROM Macro](https://github.com/Jason920819/rom-macro-rtl) | Custom layout, sense timing, and extracted simulation | 1.785 ns post-layout access time at TT, 25 °C |
| [FPGA VGA Game Controller](https://github.com/Jason920819/fpga-vga-game-controller) | Original character and difficulty menus, PS/2, VGA, and score history | Integrated simulation covers both sprites, both speeds, and seven-segment scores |
| [CUDA N-Body Particle Simulation](https://github.com/Jason920819/nbody-particle-simulation) | Direct-force CUDA kernels, shared-memory tiling, and Barnes–Hut | Original GPU solver and standalone CPU/GPU comparison harness |
| [GrabCut GMM and Mask Refinement RTL](https://github.com/Jason920819/grabcut-gmm-rtl) | Team covariance, GMM scoring, and mask-refinement hardware | Original RTL with synthetic datapath and controller regressions |
| [Lightweight AXI3 Interconnect](https://github.com/Jason920819/lightweight-axi3-interconnect) | Arbitration, channel buffering, and independent read/write admission | Simulation and post-route comparisons across design variants |

## Technical focus

- **RTL design** — Verilog, finite-state machines, datapath design, memory interfaces, FPGA integration
- **Design verification** — self-checking testbenches, reference comparisons, exhaustive input sweeps, regression debug
- **Implementation** — logic synthesis, timing and area reports, custom layout, parasitic extraction, pre- and post-layout simulation

Project pages describe the design decisions, available evidence, and scope of each implementation.

