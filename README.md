# Chia-Sung Chang

**Digital hardware design · Design verification · Physical design**

**pls give me a internship**

I build Verilog designs, verify their behavior, and study how timing and layout affect the implementation.

## Selected hardware projects

| Project | Engineering focus | Evidence |
| --- | --- | --- |
| [QR Code Decoder RTL](projects/qr-code-decoder/) | SRAM-backed image scanning, rotation handling, and byte output | Highest-difficulty archived regression passed; 3 ns synthesis target |
| [ROP3 RTL Equivalence Study](projects/rop3/) | Three RTL implementations of a ternary raster operation | 4,194,304 Smart-versus-LUT256 comparisons passed |
| [512-bit ROM Macro](projects/rom-macro/) | Custom layout, sense timing, and extracted simulation | 1.785 ns post-layout access time at TT, 25 °C |
| [FPGA VGA Game Controller](projects/fpga-vga-game/) | PS/2 input, gameplay FSM, and memory-conscious VGA rendering | Implemented and demonstrated on FPGA |
| [CUDA N-Body Particle Simulation](https://github.com/Jason920819/nbody-particle-simulation) | Direct-force CUDA kernels, shared-memory tiling, and Barnes–Hut | Original GPU solver and standalone CPU/GPU comparison harness |
| [Quantized CNN HW Co-design](https://github.com/Jason920819/hw-codesign-cnn) | Quantized convolution and a 512-bit packed HLS interface | CPU arithmetic and two-invocation packed-interface tests |
| [GrabCut GMM and Mask Refinement RTL](https://github.com/Jason920819/grabcut-gmm-rtl) | Team covariance, GMM scoring, and mask-refinement hardware | Original RTL with synthetic datapath and controller regressions |
| [Lightweight AXI3 Interconnect](https://github.com/Jason920819/Light-weighted-AXI3) | Arbitration, channel buffering, and independent read/write admission | Simulation and post-route comparisons across design variants |

## Technical focus

- **RTL design** — Verilog, finite-state machines, datapath design, memory interfaces, FPGA integration
- **Design verification** — self-checking testbenches, reference comparisons, exhaustive input sweeps, regression debug
- **Implementation** — logic synthesis, timing and area reports, custom layout, parasitic extraction, pre- and post-layout simulation

Project pages describe the design decisions, available evidence, and scope of each implementation.

