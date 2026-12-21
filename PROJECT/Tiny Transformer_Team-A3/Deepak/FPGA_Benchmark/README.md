# FPGA Benchmark and Performance Verification

**Project:** Team A3 – Tiny Transformer
**Contributor:** Deepak Kapil
**Responsibility:** Attention verification and benchmarking

## 1. Objective

The objective of this experiment was to evaluate the performance,
prediction consistency and operational stability of a trained Tiny
Transformer deployed on a physical FPGA platform.

Two execution modes were investigated.

- CPU-only execution using the MicroBlaze processor.
- FPGA-hybrid execution using hardware-assisted inference.

## 2. Experimental Setup

| Parameter | Configuration |
|---|---|
| FPGA device | Artix-7 XC7A100T |
| Embedded processor | MicroBlaze |
| Development environment | AMD Vitis 2025.1 |
| Programming interface | JTAG |
| Communication | UART |
| Baud rate | 115200 |
| Timer | AXI Timer |
| Timer frequency | 100 MHz |
| Benchmark runs | 100 per mode |
| Input A | 7 |
| Input B | 6 |
| Expected output | 13 |

## 3. Timer Configuration and Correction

During hardware testing, the original timer configuration caused
the application to become unresponsive after timer overflow.

The AXI Timer configuration was updated to enable automatic reload.

- Original configuration: 0x80
- Updated configuration: 0x90

The updated configuration allows continuous timer operation
across counter overflows.

The application was rebuilt and redeployed successfully.

## 4. Benchmark Methodology

The same trained Transformer model and input values were used
for both execution modes.

Each execution mode was evaluated over 100 consecutive inference
runs.

The AXI Timer measured the execution cycles of the inference
function. UART transmission was performed outside the measured
interval.

The collected UART output was saved and processed into CSV files
for performance analysis.

Latency (ms) = Clock cycles / 100000

Speedup = CPU average latency / FPGA average latency

Latency reduction (%) =
(1 - FPGA average latency / CPU average latency) × 100

## 5. Experimental Results

| Metric | CPU Only | FPGA Hybrid |
|---|---:|---:|
| Completed runs | 100 | 100 |
| Correct runs | 100 | 100 |
| Average latency (ms) | 294.6627 | 133.9111 |
| Minimum latency (ms) | 294.66268 | 133.91110 |
| Maximum latency (ms) | 294.66270 | 133.91113 |
| Speedup | 1.00× | 2.20× |

The FPGA-hybrid implementation achieved a 2.20× speedup
and a 54.55% reduction in average inference latency.

## 6. Performance Comparison

![CPU and FPGA Performance Comparison](Benchmark_v2/Comparison.png)

## 7. Prediction Verification

Additional input combinations were evaluated to investigate
arithmetic prediction correctness.

| Input A | Input B | Expected | FPGA Prediction | Status |
|---:|---:|---:|---:|---|
| 0 | 0 | 0 | 0 | Correct |
| 1 | 1 | 2 | 2 | Correct |
| 2 | 3 | 5 | 5 | Correct |
| 3 | 10 | 13 | 13 | Correct |
| 7 | 6 | 13 | 13 | Correct |
| 8 | 8 | 16 | 16 | Correct |
| 14 | 9 | 23 | 23 | Correct |
| 15 | 15 | 30 | 62 | Incorrect |
| 5 | 10 | 15 | 15 | Correct |
| 12 | 13 | 25 | 25 | Correct |
| 7 | 8 | 15 | 15 | Correct |
| 10 | 10 | 20 | 20 | Correct |

Both CPU-only and FPGA-hybrid execution produced an incorrect
prediction of 62 for the input combination 15 + 15.

The agreement between both execution modes suggests a shared
prediction limitation. Further investigation is required to
identify its exact cause.

The 100% correctness observed during repeated benchmarking
applies specifically to the input combination 7 + 6.

## 8. Stability Verification

The FPGA board remained powered and operational for at least
five minutes without resetting.

Additional inference tests were subsequently performed.

| Parameter | CPU Only | FPGA Hybrid |
|---|---:|---:|
| Input A | 7 | 7 |
| Input B | 6 | 6 |
| Prediction | 13 | 13 |
| Expected | 13 | 13 |
| Latency (ms) | 294.66270 | 133.91109 |
| Status | Passed | Passed |

Both execution modes remained responsive and produced the
expected prediction during the stability check.

## 9. Experimental Evidence

### CPU Benchmark

![CPU Benchmark](Screenshots/CPU_Benchmark.png)

### FPGA Hybrid Benchmark

![FPGA Benchmark](Screenshots/FPGA_Benchmark.png)

### CPU Incorrect Prediction

![CPU Incorrect Prediction](Screenshots/CPU_Incorrect_Prediction.png)

### FPGA Incorrect Prediction

![FPGA Incorrect Prediction](Screenshots/FPGA_Incorrect_Prediction.png)

### Stability Test

![Stability Test](Screenshots/Stability_Test.png)

## 10. Repository Contents

| File | Description |
|---|---|
| Benchmark_v2/CPU_Benchmark.csv | 100 CPU measurements |
| Benchmark_v2/FPGA_Benchmark.csv | 100 FPGA measurements |
| Benchmark_v2/Performance.csv | Performance statistics |
| Benchmark_v2/Predictions.csv | Prediction verification |
| Benchmark_v2/Stability.csv | Stability test results |
| Benchmark_v2/UART.txt | Recorded UART output |
| Benchmark_v2/analyze.py | Python analysis script |
| Benchmark_v2/Comparison.png | Performance comparison graph |
| Benchmark_v2/Readme.txt | Supporting documentation |
| Screenshots/ | Experimental evidence |

## 11. Conclusion

The physical hardware experiments demonstrated that FPGA-assisted
Tiny Transformer inference reduced average execution latency from
294.66 ms to 133.91 ms for the selected benchmark input.

A speedup of approximately 2.20× and a latency reduction of
54.55% were achieved.

Repeated measurements demonstrated consistent execution timing.
The additional prediction tests also identified arithmetic
accuracy limitations requiring further investigation.

The results demonstrate the performance benefits of hardware
acceleration for this implementation while highlighting the
importance of independently evaluating model accuracy.
