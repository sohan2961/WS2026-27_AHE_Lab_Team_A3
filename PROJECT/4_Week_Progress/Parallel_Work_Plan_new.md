# Parallel work plan — 8 December 2026

Two workstreams: Mostafizur owns hardware; Turja and Deepak jointly own software, training and verification. Original 18 checkpoint IDs remain unchanged. Phase 1–3 are suggested remaining weeks, not guaranteed deadlines.

## Phase 1

| ID | Owner | Priority | Task | Dependencies | Acceptance evidence |
|---|---|---|---|---|---|
| A01 | Mostafizur | Core | Preserve verified attention and timer builds | None | Backups and matching XSA/ELF; archive latest local artifacts |
| A02 | Mostafizur | Core | Add AXI UART Lite in a separate Vivado project | A01 | Validated block design, pins checked against board master XDC, matching XSA |
| A03 | Mostafizur | Core | UART Hello World and serial log | A02 | 115200 8N1 proposed; actual BSP and terminal agree |
| A04 | Mostafizur | Core | Repeat FPGA and MicroBlaze attention 100 times | A03 | 100 valid runs each; CSV with cycles and error; no prints in timing |
| A05 | Mostafizur | Core | Switches, debounced start button and CPU/FPGA mode | A01 | Independent GPIO tests, latched input |
| A06 | Mostafizur | Core | Seven-segment VHDL controller | A01 | Multiplexed decimal display 0–30; test without AI |
| B01 | Turja + Deepak | Core | Audit and run existing NumPy and C++ starter models | None | Reproducible tests with tool versions; do not rewrite working layers |
| B02 | Turja + Deepak | Core | Verify LayerNorm, both residuals and FFN with existing contract | B01 | Stage outputs, finite checks, multiple deterministic cases |
| B03 | Turja + Deepak | Core | Provide host-tested complete C++ model with V2 attention | B02 | Portable fixed-size functions, full output PASS, testbench |
| B04 | Turja + Deepak | Core | Deliver baseline handoff early | B03 | Source, headers, vectors, manifest and verification logs |
| B05 | Turja + Deepak | Core | Develop UART CSV collector and offline comparison | None | Test parser on synthetic logs; real serial test after A03 |

## Phase 2

| ID | Owner | Priority | Task | Dependencies | Acceptance evidence |
|---|---|---|---|---|---|
| A07 | Mostafizur | Core | Prepare shared memory and reusable accelerator driver | A01 | Bounds, offsets, 64-bit pointers, linker map, no overlap |
| A08 | Mostafizur | Optional | FFN HLS interface and resource feasibility | B04 | C sim, synthesis, co-sim and IP if feasible |
| A09 | Mostafizur | Optional | INT8 attention hardware feasibility | B10 | Separate IP; compare accuracy/resources/timing |
| B06 | Turja + Deepak | Extension | Create arithmetic dataset and agree encoding/head | B04 | Disjoint pair splits; 0–15 addition, 31 classes |
| B07 | Turja + Deepak | Extension | Train compatible Tiny Transformer | B06 | Trained checkpoint, held-out accuracy and all-pair diagnostic |
| B08 | Turja + Deepak | Extension | Export parameters and implement C++ trained inference | B07 | Exact layout, encoding, head, Python/C++ comparison |
| B09 | Turja + Deepak | Core | Analyze UART results and produce latency graphs | A04, B05 | Min/max/mean/std and error checks; raw logs retained |
| B10 | Turja + Deepak | Optional | Evaluate mixed precision accuracy | B04 | Quantization scales and error report; not hardware claim |

## Phase 3

| ID | Owner | Priority | Task | Dependencies | Acceptance evidence |
|---|---|---|---|---|---|
| B11 | Turja + Deepak | Extension | Laptop CPU and optional GPU inference benchmark | B08 | Same weights, inputs, batch=1; device and timing boundaries |
| A10 | Mostafizur | Core | Integrate full software-only Transformer | B04, A07 | MicroBlaze full output matches Python |
| A11 | Mostafizur | Core | Integrate hybrid Transformer with existing attention IP | A10 | 128/128 final values within agreed tolerance |
| A12 | Mostafizur | Core | Benchmark complete CPU vs hybrid Transformer | A11 | 100 runs each; include transfers; verify output outside timing |
| A13 | Mostafizur | Extension | Deploy trained arithmetic model and board I/O | B08, A11, A05, A06 | Prediction from trained head, not direct addition; UART log |
| A14 | Mostafizur | Extension | Benchmark arithmetic inference CPU vs FPGA | A13 | Accuracy and latency on same held-out pairs |
| J01 | All | Core | Final report, slides, source and demonstration | A12, B09 | Claims match scope and evidence; record blockers |

## Handoffs
B04 is delivered before training: existing Python generator, C++ layers, V2 attention and full-block testbench with exact vectors, compiler commands and error results. B08 adds trained weights, encoding/head, split manifest and prediction tests. Do not block hardware I/O and parser work on training. Core full-block hybrid is the baseline; FFN/INT8 hardware and arithmetic are separate feasibility extensions.
