# Rotation-Aware QR Code Decoder RTL

A Verilog decoder that locates QR symbols in a binary image stored in SRAM, determines their orientation, and emits decoded bytes with symbol coordinates. The design separates image scanning, symbol capture, and byte extraction into dedicated blocks.

## Design at a glance

| Item | Scope |
| --- | --- |
| Input | 64 × 64 binary image in a 1-bit-wide SRAM address space |
| Symbol | Version 2-L, 25 × 25 modules, Byte mode |
| Orientation | Upright, 90°, 180°, or 270° |
| Output | Byte stream with location information, a per-byte valid signal, and a completion signal |
| Error handling | Uncorrupted symbol data. The regression includes background noise around the symbols. Reed–Solomon correction is outside this implementation. |

```text
Binary image in SRAM
        |
        v
Find symbol and orientation
        |
        v
Read and normalize the 25 × 25 symbol
        |
        v
Remove the QR mask and recover data codewords
        |
        v
Emit payload bytes and symbol coordinates
```

## How the design works

1. **Locate.** Scan the SRAM image for finder-pattern structure. The location block supplies an address and an orientation code to the capture stage.
2. **Capture.** Read the symbol from SRAM and normalize module order based on orientation. Storing a local symbol image lets later states work on consistent coordinates.
3. **Unmask and decode.** Use the format mask selector to undo masking. The controller assembles the data codewords and sequences byte extraction.
4. **Emit.** Output each payload byte with its location. The controller completes the image transaction after processing its detected symbols.

The controller sequences discovery, capture, demasking, codeword decode, and byte output. This gives the stages clear handoff points and keeps SRAM scanning separate from the payload datapath.

## Verification and synthesis

| Evidence | Archived result |
| --- | --- |
| Highest-difficulty simulation group | Pass recorded for the group with multiple symbols, variable placement and orientation, and background noise |
| Runtime across that group | **2,978,474 aggregate cycles** |
| Synthesis clock target | **3 ns** |
| Synthesized cell area | **16,700.89** in the synthesis report's area units |

The regression findings are from the original project record. The cycle count covers the group as a whole. The clock value is the constraint used for synthesis.

## Run the standalone payload regression

The standalone RTL accepts an aligned 25 × 25 symbol and an explicit mask ID. It walks the Version 2 data modules, removes the mask, and decodes the Byte-mode payload. The archived location, symbol capture, and byte-read modules are also included below. The original simulation results above cover the original integrated decoder.

From this directory, using Icarus Verilog and Python:

```sh
python -m pip install -r tb/requirements.txt
python tb/generate_symbols.py
iverilog -g2012 -s payload_tb -o build/payload.vvp rtl/qr_v2l_payload.sv tb/payload_tb.sv
vvp build/payload.vvp
```

The bench uses independently generated QR symbols to test all eight masks, a 32-byte payload, and rejection of numeric mode. Finder detection, rotation recovery, and external SRAM timing belong to the original integrated decoder.

## Included RTL

- [`find_location.v`](rtl/find_location.v) handles finder scanning and rotation detection.
- [`store.v`](rtl/store.v) performs orientation-dependent address sequencing and captures the symbol.
- [`read_text.v`](rtl/read_text.v) selects the payload bytes from the decoded data.

Full decoder simulation requires the original top-level controller and surrounding SRAM environment.

## Project context

Academic digital IC design project. This case study describes the original design and summarizes its archived results. The published RTL is limited to the standalone implementation blocks listed above.

[Back to selected projects](../../README.md)

