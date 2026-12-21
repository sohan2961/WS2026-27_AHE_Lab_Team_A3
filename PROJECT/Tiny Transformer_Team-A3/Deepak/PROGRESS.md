# Deepak Kapil – Self-Attention and Transformer Progress

**Project:** Team A3 – Tiny Transformer on FPGA

**Target FPGA:** Nexys A7-100T (Artix-7)

**Last updated:** 21 December 2026

## 1. Completed Work

- [x] Q/K/V projection implementation and verification
- [x] Scaled attention score verification
- [x] Softmax verification
- [x] Attention weighted sum and output projection verification
- [x] FP32 attention software testing
- [x] Review of resource-limited V2 attention code
- [x] LayerNorm 1 and LayerNorm 2 verification
- [x] FFN verification
- [x] Residual 1 and Residual 2 verification
- [x] Complete Transformer software testing
- [x] Testing with different inputs and weights
- [x] INT8/mixed-precision Python and C++ testing
- [x] V2 testing, interface review and laptop benchmarking
- [x] Physical board deployment, timer correction and repeated UART measurements

## 2. Transformer Configuration

The following configuration is used for the current implementation:
| Parameter | Value |
|---|---:|
| Number of tokens | 8 |
| Embedding dimension | 16 |
| Attention heads | 1 |
| FFN dimensions | 16 → 32 → 16 |
| Input elements | 128 |
| Output elements | 128 |
| Attention weights | 1024 |
| Total weights | 2112 |
| Attention scaling factor | 0.25 |
| LayerNorm epsilon | 1e-5 |
| Precision | FP32 |
| Activation function | ReLU |

## 3. FP32 Attention Verification

For a head dimension of 16, I scaled the query-key products by 1/sqrt(16) = 0.25 before applying row-wise softmax. I checked the row sums and compared the weighted values and final projection with the reference.

The individual attention stages were tested using the instrumented V2 implementation. The C++ results were compared with an independent double-precision reference and the existing Python-generated attention output.
| Stage | Maximum absolute error | Result |
|---|---:|---|
| Q projection | 1.09683e-07 | PASS |
| K projection | 1.14909e-07 | PASS |
| V projection | 1.45022e-07 | PASS |
| Scaled attention scores | 8.57808e-08 | PASS |
| Softmax | 1.96642e-08 | PASS |
| Attention weighted sum | 4.37187e-08 | PASS |
| Output projection | 2.26408e-08 | PASS |
| Softmax normalization | 6.70552e-08 | PASS |
| Python reference comparison | 4.47035e-08 | PASS |
Tolerance: 2e-5
Overall result: PASS
I also reviewed the current resource-limited V2 code and compared it with the instrumented version. The reviewed changes are used to store intermediate values for testing.
Windows initially blocked the executables. Subsequent V2 runs completed successfully.

## 4. Complete Transformer Verification

On 8 December, I compiled and tested the complete Transformer implementation using the Zig C++ compiler on my laptop.
| Component | Maximum absolute error | Result |
|---|---:|---|
| LayerNorm 1 | 2.38419e-07 | PASS |
| Self-attention | 4.47035e-08 | PASS |
| LayerNorm 2 | 2.38419e-07 | PASS |
| FFN | 8.94070e-08 | PASS |
| Complete Transformer | 2.38419e-07 | PASS |
All tested components passed with zero failed elements out of 128.

## 5. Residual Connection Verification

The existing Transformer testbench did not check both residual connections separately. Therefore, I created a new C++ verification file called `verify_residual.cpp`.

The two residual connections are:

- R1 = X + Attention(LN1(X))
- R2 = R1 + FFN(LN2(R1))

I used the existing Python reference data to calculate the expected residual values. This allowed me to perform the tests without changing the existing Python or C++ implementation files.

Results obtained on 13 December:

| Test | Maximum absolute error | Failed elements | Result |
|---|---:|---:|---|
| Residual 1 | 1.19209e-07 | 0/128 | PASS |
| Residual 2 | 2.38419e-07 | 0/128 | PASS |
| Python final reference | 2.38419e-07 | 0/128 | PASS |
| Transformer integration | 2.38419e-07 | 0/128 | PASS |

Tolerance: 1e-4

Overall result: PASS

The test was executed twice and produced the same results. The residual calculations were tested separately using the existing C++ layer functions. The complete Transformer output was also compared with the Python reference.

## 6. Testing with Different Inputs and Weights

The previous tests were based on only one input and weight combination. To extend the testing, I created a Python script called `generate_multiple_cases.py`.

The script generates eight different test cases using NumPy. Fixed random seeds are used so that the test data can be generated again.

| Test case | Maximum absolute error | Result |
|---|---:|---|
| Random case 1 | 1.19209e-07 | PASS |
| Random case 2 | 1.19209e-07 | PASS |
| Random case 3 | 1.19209e-07 | PASS |
| Zero input | 0 | PASS |
| Constant input | 0 | PASS |
| Small input values | 1.04308e-07 | PASS |
| Large input values | 1.49012e-08 | PASS |
| Zero attention and FFN weights | 0 | PASS |

Summary:

- Total test cases: 8
- Passed test cases: 8
- Failed test cases: 0
- Total verification checks: 32
- Total element comparisons: 4096
- Failed element comparisons: 0
- Maximum absolute error: 1.19209e-07
- Tolerance: 1e-4

All eight test cases passed using the baseline C++ Transformer implementation.

For the zero-weights case, the output was equal to the original input, which is the expected behavior of the residual connections when the attention and FFN weight matrices are zero.

## 7. INT8/Mixed-Precision Experiment

I previously tested an experimental INT8/mixed-precision attention implementation in Python and C++.

| Metric | C++ result |
|---|---:|
| Maximum absolute error | 0.00158866 |
| Mean absolute error | 0.000476264 |
| RMSE | 0.000595119 |
| Non-finite values | 0 |
| Tolerance | 0.01 |
| Result | PASS |

The Python and C++ results were close to each other. However, this experiment was performed only for the attention block and not for a complete trained INT8 Transformer model.

## 8. Resource-limited V2 verification

| Software check | Passed |
|---|---:|
| [Instrumented attention](v2_attention_verification_results.txt) | 9/9 |
| [Residual and integration checks](v2_residual_verification_results.txt) | 4/4 |
| [Baseline cases](multiple_cases_results.txt) | 8/8 |
| [V2 cases](v2_multiple_cases_results.txt) | 8/8 |

The instrumentation exposed intermediate results for comparison. These tests establish numerical agreement for the cases evaluated. They do not measure FPGA resource usage.

## 9. Laptop CPU benchmark

I ran 100 trials per workload on an AMD Ryzen 7 8840HS using FP32 functional reference weights.

| Metric | Attention only | Transformer core |
|---|---:|---:|
| Mean latency (µs) | 1.772 | 4.809 |
| Minimum (µs) | 1.7 | 4.3 |
| Maximum (µs) | 2.5 | 45.5 |
| Maximum absolute error | 3.35276e-08 | 2.38419e-07 |
| Passed | 100/100 | 100/100 |

The [laptop report](CPU_Benchmark_Report.md) and [measurements](cpu_benchmark_results.csv) cover a different workload from the trained board application. The board speedup uses the embedded MicroBlaze baseline.

## 10. Physical FPGA deployment

I rebuilt the team's trained inference application in Vitis 2025.1, programmed transformer_system_wrapper.bit over JTAG and downloaded transformer_inference.elf to MicroBlaze through XSDB. I monitored UART at 115200 baud on COM3.

For 7 + 6, I set SW13–SW7 to 0000111 and SW6–SW0 to 0000110. SW15 selects single (0) or benchmark (1). SW14 selects CPU (0) or hybrid (1). Pressing BTNC starts the selected test.

The team reported C simulation, HLS synthesis, C/RTL co-simulation and interface verification. The reported DSP reduction from 262 to 118 still needs confirmation against the final synthesis reports.

## 11. AXI timer correction

When the board stopped responding, XSDB showed delay_ms() and two zero counter readings. I enabled automatic reload at timer base 0x41C00000 by changing the enable value from 0x80 to 0x90 (TIMER_ENABLE | TIMER_AUTO_RELOAD). The counter advanced after reconfiguration. I rebuilt and deployed the application with this change.

A 32-bit counter at 100 MHz reaches its limit in about 42.95 seconds. Automatic reload allows counting to continue across that boundary.

## 12. On-board benchmark

I timed arithmetic_inference() with the AXI timer. The application printed each CSV row after the timing interval. I saved the [UART output](FPGA_Benchmark/Benchmark_v2/UART.txt) and processed it offline. Each mode used the same trained application and fixed input pair.

| Metric | [CPU only](FPGA_Benchmark/Benchmark_v2/CPU_Benchmark.csv) | [FPGA hybrid](FPGA_Benchmark/Benchmark_v2/FPGA_Benchmark.csv) |
|---|---:|---:|
| Predictions equal to 13 for 7 + 6 | 100/100 | 100/100 |
| Mean cycles | 29,466,269.37 | 13,391,111.44 |
| Mean latency (ms) | 294.6626937 | 133.9111144 |
| Minimum (ms) | 294.66268 | 133.91110 |
| Maximum (ms) | 294.66270 | 133.91113 |

## 13. Performance analysis

Using 100,000 timer ticks per millisecond, I calculated the means from the CSV records in PowerShell. Dividing CPU time by hybrid time gives **2.20× speedup**. The difference of 160.7516 ms per inference represents **54.55% lower latency** relative to CPU-only execution. These figures apply to the complete inference call for 7 + 6. Isolating attention would require separate timing.

![Board latency comparison](FPGA_Benchmark/Benchmark_v2/Comparison.png)

## 14. Prediction checks

Both modes predicted 62 for 15 + 15. The expected sum was 30. The shared error warrants investigation of the common model and prediction code. The cause remains unresolved. Repeating 7 + 6 measures consistency on that pair and cannot establish general arithmetic accuracy.

[Prediction records](FPGA_Benchmark/Benchmark_v2/Predictions.csv) · [CPU evidence](FPGA_Benchmark/Screenshots/CPU_Incorrect_Prediction.png) · [Hybrid evidence](FPGA_Benchmark/Screenshots/FPGA_Incorrect_Prediction.png)

## 15. Stability check

After waiting at least five minutes without resetting the board, I repeated 7 + 6. Both modes returned 13. CPU latency was 294.66270 ms and hybrid latency was 133.91109 ms. The wait was timed manually. These two follow-up runs demonstrate short-term responsiveness.

[Stability measurements](FPGA_Benchmark/Benchmark_v2/Stability.csv) · [Screenshot](FPGA_Benchmark/Screenshots/Stability_Test.png)

## 16. Status and remaining work

The software checks passed within the selected tolerances. The [board experiments](FPGA_Benchmark/README.md) showed lower hybrid latency while exposing a shared prediction error.

- Complete GitHub publication, team handover and the final report.
- Confirm the final synthesis figures and whether the team requires a separate live Python UART capture.
- For further evaluation, compare Python and C++ outputs on a broader held-out dataset and trace the 15 + 15 error. A trained FP32 versus INT8 comparison remains separate from the attention-only experiment.
