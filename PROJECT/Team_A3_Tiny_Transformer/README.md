# Tiny Transformer on FPGA | Team A3

**Hochschule Hamm-Lippstadt (HSHL) · Electronic Engineering · Advanced Hardware Engineering · Winter Semester 2026/27**

**Nexys A7-100T** · FP32 · Vivado/Vitis 2025.1 · 26 December 2026

A lightweight, hardware/software co-designed Transformer for embedded inference on the Artix-7 FPGA. The project implements a single Transformer encoder block and a trained arithmetic prediction head, with a choice between CPU-only inference and FPGA-accelerated attention on the same board.

![Tiny Transformer Overview](docs/tiny-transformer-overview.png)

**Start here:** [Final integrated project](Final_Project/) · [Architecture](#system-architecture) · [Team contributions](#team-and-contributions) · [Results](#results-and-verification) · [Run the project](#run-the-project) · [Contribution checklist](Team_A3_Team_Contributions_Final.xlsx)

**Measured result** — On 100 different additions, hybrid inference averaged 132.319 ms versus 292.772 ms on MicroBlaze alone. Both modes predicted all 100 correctly. The exported C++ model made 18 errors across all 16,384 ordered pairs.

[Final report](docs/report/Team_A3_Report_Updated.pdf) · [Editable report](docs/report/Team_A3_Report_Updated.docx) · [Paired results](results/benchmarks/Automatic/Three_way.csv) · [Release notes](RELEASE.md)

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

The team recorded **52 checkmarks across 36 tasks**. Each contributor earns one checkmark per task, including shared tasks. The percentages show each member’s share of recorded participation. They do not measure hours or task difficulty.

```mermaid
pie showData
    title Team A3 contributions by checkmark
    "Mostafizur (50%)" : 26
    "Deepak (25%)" : 13
    "Turja (25%)" : 13
```

| Team member | Checkmarks | Share | Main contributions |
|---|---:|---:|---|
| [Md Mostafizur Rahman](Rahman/) | 26 | **50%** | Simulated and packaged the attention IP, integrated MicroBlaze and shared memory, implemented board I/O and deployed both inference modes. |
| [Deepak Kapil](Deepak/) | 13 | **25%** | Compared CPU and hybrid inference on matched inputs, timed 100 runs per mode, measured laptop performance and helped analyze UART results. |
| [Turja](Turja/) | 13 | **25%** | Tested encoder layers, prepared the addition dataset, trained the model, exported weights to C++ and checked predictions. |
| **Total** | **52** | **100%** | **36 distinct tasks** |

<details>
<summary>View all 36 tasks and contributors</summary>

| Task | Mostafizur | Deepak | Turja |
|---|:---:|:---:|:---:|
| Set up GitHub and the Nexys A7 board tools | ✓ | — | — |
| Agree on the model size and the test data | ✓ | ✓ | ✓ |
| Run the starter models and check the Python results | ✓ | ✓ | ✓ |
| Check how the model scores links between inputs | ✓ | ✓ | ✓ |
| Check how the model weights and combines inputs | ✓ | ✓ | ✓ |
| Test the layers that adjust and combine values | — | — | ✓ |
| Combine the model’s parts in C++ and test them | ✓ | — | ✓ |
| Check accuracy with 8-bit numbers in software | — | ✓ | ✓ |
| Share the tested code, sample data and results | — | ✓ | ✓ |
| Prepare addition examples and define the answer format | — | — | ✓ |
| Train the model to add two numbers | — | — | ✓ |
| Transfer the trained settings to C++ and check predictions | — | — | ✓ |
| Test the attention code in a simulation | ✓ | — | — |
| Turn the attention code into a hardware module | ✓ | — | — |
| Set up the processor, memory and serial connection | ✓ | — | — |
| Connect the attention module to the processor | ✓ | — | — |
| Create the files needed to program the board | ✓ | — | — |
| Back up the working attention and timer designs | ✓ | — | — |
| Write code to share data with the hardware and read results | ✓ | — | — |
| Check that the board sends messages to the computer | ✓ | — | — |
| Test the switches, start button and CPU or FPGA selection | ✓ | — | — |
| Show numbers on the board’s display | ✓ | — | — |
| Compare the board’s attention results with Python | ✓ | — | ✓ |
| Check how much of the FPGA the design uses | ✓ | — | — |
| Check whether the feed-forward layer fits on the FPGA | ✓ | — | — |
| Check whether 8-bit attention can run on the FPGA | ✓ | — | — |
| Run the full model using the processor alone | ✓ | — | — |
| Run the full model using the processor and FPGA together | ✓ | — | — |
| Put the trained addition model on the board | ✓ | — | — |
| Save board messages to a file and compare the results | ✓ | ✓ | — |
| Compare CPU and FPGA speeds over repeated tests | — | ✓ | — |
| Time the full model in both modes over 100 runs each | — | ✓ | — |
| Compare speed and accuracy on the same addition problems | — | ✓ | — |
| Plot the timing results from the board | ✓ | ✓ | — |
| Measure how fast the model runs on a laptop | — | ✓ | — |
| Finish the GitHub guide, report, slides and demo | ✓ | ✓ | ✓ |

</details>

[Download the contribution checklist](Team_A3_Team_Contributions_Final.xlsx)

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
├── docs/report/               # PDF and editable report
├── docs/team/                 # Earlier participation tracker
├── benchmarks/A14/            # Automated comparison source
├── results/                   # UART, timing and software accuracy
├── TEAM_TASKS.md
└── README.md
```

The [Final_Project](Final_Project/README.md) directory is the consolidated integration entry point. The individual folders preserve member-specific work and development evidence; they are not competing final releases.

## Results and verification

### Trained inference across 100 matched pairs

| Platform | Mean latency | Correct |
|---|---:|---:|
| Laptop CPU | 0.004563 ms | 100/100 |
| MicroBlaze CPU | 292.772 ms | 100/100 |
| MicroBlaze with FPGA attention | 132.319 ms | 100/100 |

Offloading attention reduced mean board latency by **54.805%** and delivered a **2.213× speedup** relative to MicroBlaze alone. The laptop uses a different processor and timing environment. The [manual run](results/benchmarks/Manual/) reused the same inputs as the [automatic run](results/benchmarks/Automatic/). The [fixed-input tests](results/benchmarks/Repeated_Input_Summary.csv) measure repeatability.

The [full C++ sweep](results/verification/CPP_All_16384.csv) found [18 errors](results/verification/CPP_18_Errors.csv). In a separate board check, both modes predicted 62 for 15 + 15, where the expected sum is 30. The sample accuracy applies only to the 100 selected inputs.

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
| Earlier MicroBlaze attention latency | 162.52473 ms | Rahman: Single prior measurement |
| Earlier FPGA attention latency | 0.05638 ms | Rahman: Single prior measurement |
| Earlier attention latency ratio | ~2,883× | Rahman: Different timing boundaries; not end-to-end speedup |

The earlier attention timing comparison excludes setup, UART and verification and is not a like-for-like full-inference benchmark. The INT8 experiment quantizes Q/K/V projections while retaining other operations in FP32; it is not the deployed accelerator. The reported exhaustive arithmetic accuracy is a software result, not a physical board measurement.

Sources: [archived host-test log](Final_Project/reports/host_tests_2026-12-15.txt) · [Deepak's verification report](Deepak/PROGRESS.md) · [INT8 verification report](Deepak/INT8_FixedPoint_Experiment/Deepak_Final_Verification_Report.md) · [Turja's model results](Turja/embedded/arithmetic/README.md) · [benchmark statistics](results/benchmarks/Automatic/Statistics.csv).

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

## Demonstration and release

Set SW15 low. Turn on SW10 and SW11 for A = 24 and SW0 and SW2 for B = 5. Leave other operand switches off. Press BTNC with SW14 low, then high, pressing once per mode. Check for 29 on the display and compare the UART timings at 115200 baud. See [release notes](RELEASE.md).
