# Tiny Transformer on FPGA | Team A3

**Hochschule Hamm-Lippstadt (HSHL) · Electronic Engineering · Advanced Hardware Engineering · Winter Semester 2026/27**

**Nexys A7-100T** · FP32 · Vivado/Vitis 2025.1 · Integrated build snapshot

A lightweight, hardware/software co-designed Transformer for embedded inference on the Artix-7 FPGA. The project implements a single Transformer encoder block and a trained arithmetic prediction head, with a choice between CPU-only inference and FPGA-accelerated attention on the same board.

![Tiny Transformer Overview](./tiny-transformer-overview.png.webp)

**Start here:** [Final integrated project](Final_Project/) · [Architecture](#system-architecture) · [Team contributions](#team-and-contributions) · [Results](#results-and-verification) · [Run the project](#run-the-project) · [Project tracker](Team_A3_Tracker_Dashboard.xlsx)

> **Release status — 15 December 2026:** Integrated firmware, routed hardware, bitstream and deployment binaries are included. Baseline host tests and earlier attention board measurements are recorded. Final trained-model physical board accuracy and comparable repeated CPU/hybrid latency measurements remain to be verified.

## System architecture

![Implemented Tiny Transformer architecture: board input, CPU/FPGA attention branches, remaining encoder layers, prediction head and output](docs/architecture/architecture.svg)

The design is **hybrid, not a fully hardware-implemented Transformer**. The MicroBlaze processor handles encoding, LayerNorm, residual connections, the FFN, prediction and board I/O. The FPGA attention accelerator executes Q/K/V projection, scaled dot-product attention, stable Softmax, weighted sum and output projection. In hybrid mode the processor transfers the normalized input and 1,024 attention weights through shared BRAM, configures the accelerator through AXI-Lite, and reads back the 128 output elements.

The encoder uses pre-normalization and two residual paths:

```text
N1 = LayerNorm(X)
R1 = X + Attention(N1)
N2 = LayerNorm(R1)
Y  = R1 + FFN(N2)
```

The trained prediction head flattens `Y` to 128 features, calculates eight logits, thresholds each logit at zero and decodes the resulting bits as an unsigned integer. The arithmetic model is a demonstration of learned inference, not a conventional hardware adder: direct addition is used only as the reference for correctness checking. A prediction of 255 is possible and must be counted as incorrect.

| Model and platform | Configuration |
|---|---|
| FPGA | Nexys A7-100T (Artix-7) |
| Embedded processor | MicroBlaze, 100 MHz |
| Encoder | 1 block, 8 tokens × 16 features, 1 attention head |
| Feed-forward network | 16 → 32 → 16, ReLU |
| Numerical precision | FP32 in deployed implementation |
| Weights | 2,112 core parameters + 1,024 head weights + 8 head biases = **3,144 parameters** |
| Parameter storage | 12,576 bytes (FP32 parameters only) |
| Application | Predict the sum of two unsigned 7-bit operands (0–127 each) |
| Interfaces | AXI-Lite control, shared BRAM, AXI GPIO, UART Lite, AXI Timer, 7-segment display |

**Architecture references:** [original architecture PDF](docs/architecture/Final_Implemented_Architecture.pdf) · [editable architecture document](docs/architecture/Final_Implemented_Architecture.docx) · [final encoder](Final_Project/firmware/model/transformer_top.cpp) · [FPGA driver](Final_Project/firmware/src/attention_fpga.cpp) · [trained model contract](Turja/embedded/arithmetic/README.md).

## Team and contributions

| Team member | Main responsibility | Delivered work and evidence |
|---|---|---|
| **Md Mostafizur Rahman** | FPGA system design & embedded integration | HLS attention IP packaging and resource optimization, Vivado hardware integration, MicroBlaze firmware, shared BRAM and AXI interfaces, GPIO, UART, timer, display, CPU/hybrid integration and earlier board bring-up. [Hardware and integration folder](Rahman/) |
| **Deepak Kapil** | Self-attention & numerical verification | Q/K/V, scaled scores, Softmax, weighted sum and output projection verification; independent residual/full-block tests, eight regression cases, and INT8/FP32 mixed-precision software experiments. Assigned final repeated benchmarking and validation. [Verification progress](Deepak/PROGRESS.md) · [Work folder](Deepak/) |
| **Turja** | Transformer layers & trained model | LayerNorm, residuals, FFN and full model; arithmetic input encoding, trained core and prediction head, FP32 exported parameters and software inference verification. [Model contract](Turja/embedded/arithmetic/README.md) · [Work folder](Turja/) |

### Recorded contribution graph

![Team contribution chart based on weekly tracker: Rahman 14 done, 2 in progress, 2 not recorded; Deepak 6 done, 2 in progress, 10 not recorded; Turja 4 done, 2 in progress, 12 not recorded](docs/architecture/team_contributions.svg)

Source: [Team_A3_Tracker_Dashboard.xlsx](Team_A3_Tracker_Dashboard.xlsx), **Weekly Checkpoints**, member columns, 18 rows. Each status is counted once per member per checkpoint. Shared checkpoints may credit more than one person; the chart does not estimate effort, hours or ownership percentages. “Not recorded” means no member status was entered for that checkpoint, not that no contribution occurred. The separate parallel-task plan overlaps with these checkpoints and is not added to the graph.

## Repository structure

```text
Tiny Transformer_Team-A3/
├── Final_Project/             # Start here: integrated release snapshot
│   ├── firmware/              # MicroBlaze application, model, driver and weights
│   ├── deployment/            # BIT, XSA, ELF files and SHA-256 manifest
│   ├── hls/                   # Baseline and resource-limited HLS sources
│   ├── reference/             # Python golden reference generator
│   ├── data/                  # Input, weights and expected results
│   ├── scripts/               # Host tests, HLS and UART utilities
│   └── reports/               # HLS, Vivado and host-test evidence
├── Rahman/                    # FPGA design, integration and verified backups
├── Deepak/                    # Independent verification and INT8 experiment
├── Turja/                     # Transformer layers, training exports and tests
├── docs/architecture/         # Architecture documents and README visuals
├── Team_A3_Tracker_Dashboard.xlsx
├── TEAM_TASKS.md
└── README.md
```

The [Final_Project](Final_Project/README.md) directory is the consolidated integration entry point. The individual folders preserve member-specific work and development evidence; they are not competing final releases.

## Results and verification

### FPGA implementation

| Resource | Used / available | Utilization |
|---|---:|---:|
| DSP | 118 / 240 | 49.17% |
| Slice LUT | 24,321 / 63,400 | 38.36% |
| Slice registers | 25,999 / 126,800 | 20.50% |
| BRAM tiles | 35 / 135 | 25.93% |
| Routed worst negative slack (WNS) | +0.410 ns | Timing constraints met |

Figures are for the placed/routed full system, not an all-hardware encoder. Sources: [Vivado utilization report](Final_Project/reports/vivado/transformer_system_wrapper_utilization_placed.rpt) · [routed timing report](Final_Project/reports/vivado/transformer_system_wrapper_timing_summary_routed.rpt) · [HLS synthesis report](Final_Project/reports/hls/attention_top_csynth.rpt).

### Numerical verification and benchmark evidence

| Measurement | Result | Scope |
|---|---:|---|
| Baseline host full-block max absolute error | 1.19209e-7 | Archived 15 Dec host test, PASS |
| Baseline host attention max absolute error | 2.6077e-8 | Archived 15 Dec host test, PASS |
| Earlier physical attention max absolute error | 4.470348e-8 | Tracker: 128/128 elements passed |
| Independent regression cases | 8/8 PASS | Deepak: 4,096 comparisons, zero failures |
| Mixed-precision attention max absolute error | 0.00158866 | Deepak: C++ software experiment, tolerance 0.01 |
| Exhaustive trained-model exact accuracy | 99.8901% (16,366/16,384) | Turja: reported software evaluation, not FPGA accuracy |
| Earlier MicroBlaze attention latency | 162.52473 ms | Single prior measurement |
| Earlier FPGA attention latency | 0.05638 ms | Single prior measurement |
| Earlier attention latency ratio | ~2,883× | Different timing boundaries; not end-to-end speedup |

The earlier attention timing comparison excludes setup, UART and verification and is not a like-for-like full-inference benchmark. The INT8 experiment quantizes Q/K/V projections while retaining other operations in FP32; it is not the deployed accelerator. The reported exhaustive arithmetic accuracy is a software result, not a physical board measurement.

Sources: [archived host-test log](Final_Project/reports/host_tests_2026-12-15.txt) · [Deepak's verification report](Deepak/PROGRESS.md) · [INT8 verification report](Deepak/INT8_FixedPoint_Experiment/Deepak_Final_Verification_Report.md) · [Turja's model results](Turja/embedded/arithmetic/README.md) · [tracker Measurements sheet](Team_A3_Tracker_Dashboard.xlsx).

## Run the project

### 1. Host reference and regression tests

From the repository root (Linux or Git Bash, with Python and a C++ compiler):

```bash
python -m pip install -r requirements.txt
bash Final_Project/scripts/run_host_test.sh
bash Final_Project/scripts/run_host_attention.sh
```

On Windows, use the corresponding `.ps1` scripts in [`Final_Project/scripts/`](Final_Project/scripts/). These scripts verify the shared baseline; they do not prove physical board execution or a fresh V2 hardware regression.

### 2. Deploy the FPGA build

Use Vivado/Vitis 2025.1 and the Nexys A7-100T. Start with the [deployment folder](Final_Project/deployment/) and its [SHA-256 manifest](Final_Project/deployment/SHA256SUMS.txt). Import/create a matching Vitis platform from `transformer_system.xsa`, program `transformer_system_wrapper.bit`, load `transformer_final.elf` on MicroBlaze and open the serial terminal at the configured baud rate. Regenerate the BSP if necessary. See the [final project instructions](Final_Project/README.md) for HLS rebuild details and toolchain caveats.

### 3. Board demonstration

| Control | Function |
|---|---|
| SW0–SW6 | Operand B, 7 bits |
| SW7–SW13 | Operand A, 7 bits |
| SW14 | 0 = CPU-only; 1 = hybrid FPGA attention |
| SW15 | 0 = single inference; 1 = 100-run benchmark |
| BTNC | Start inference or benchmark |
| Seven-segment display | Trained prediction |
| UART | Prediction, reference result, correctness and latency/cycles |

For example, set A = 6 and B = 7; the reference sum is 13. Compare the predicted result across both modes. The firmware's benchmark CSV schema is `run,mode,a,b,prediction,expected,cycles,correct`. The older UART collector uses a different schema and must be adapted before processing final firmware logs.

## Current project status and next steps

| Tracked plan | Done | Build complete | In progress | Not started |
|---|---:|---:|---:|---:|
| Weekly checkpoints (18) | 14 | 1 | 3 | 0 |
| Parallel tasks (26) | 15 | 0 | 5 | 6 |

- [x] FP32 baseline host tests, HLS IP and routed Vivado hardware are archived.
- [x] CPU-only and hybrid trained firmware build artifacts are present.
- [ ] Verify the final trained hybrid output on the physical board against CPU/reference predictions and capture raw UART logs.
- [ ] Record 100 valid trials per mode with comparable timing boundaries; report accuracy and mean/min/max latency.
- [ ] Complete final report, slides and demonstration evidence.
- [ ] Optional: investigate full-fabric FFN and INT8 hardware feasibility; no hardware savings are claimed for INT8 yet.

The [project tracker](Team_A3_Tracker_Dashboard.xlsx) is the authoritative status record for this snapshot. Weekly and parallel plans overlap; their totals are intentionally not combined into one completion percentage.

---

**Team A3 · Hochschule Hamm-Lippstadt**  
Tiny Transformer and FPGA inference — from numerical reference to hardware/software integration.
