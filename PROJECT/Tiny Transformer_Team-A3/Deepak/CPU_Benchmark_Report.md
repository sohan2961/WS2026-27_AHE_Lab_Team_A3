# Laptop CPU Benchmark

**Project:** Team A3 – Tiny Transformer on FPGA
**Author:** Deepak Kapil
**Date:** 13 December 2026

## 1. Objective

I tested the attention block and complete Transformer on my laptop CPU to measure the execution time and compare the results with the FPGA and MicroBlaze CPU.

## 2. System Configuration

| Parameter | Value |
|---|---|
| CPU | AMD Ryzen 7 8840HS |
| Cores / Threads | 8 / 16 |
| OS | Windows 11 Home |
| Python | 3.14.10 |
| Zig | 0.17.1 |
| Clang | 22.1.8 |
| Compiler | C++17, -O2 |
| Precision | FP32 |
| Git commit | 1ac4440 |

## 3. Testing Method

I used the existing C++ Transformer implementation and Python reference data.

- Input dimensions: 8 × 16
- Batch size: 1
- Warm-up runs: 20 per mode
- Test runs: 100 per mode
- Error tolerance: 1e-4
- Timing method: std::chrono::steady_clock

File loading, output verification and logging were excluded from the execution time.

## 4. Results

| Metric | Attention only | Full Transformer |
|---|---:|---:|
| Minimum latency (us) | 1.7 | 4.3 |
| Maximum latency (us) | 2.5 | 45.5 |
| Mean latency (us) | 1.772 | 4.809 |
| Standard deviation (us) | 0.134149 | 4.122250 |
| Maximum absolute error | 3.35276e-08 | 2.38419e-07 |
| Passed tests | 100/100 | 100/100 |
| Failed outputs | 0 | 0 |

**Overall result: PASS (200/200 trials)**

All outputs matched the Python reference within the selected tolerance.

## 5. Performance Comparison

| Platform | Attention latency (us) |
|---|---:|
| MicroBlaze CPU | 162524.73 |
| Nexys A7 FPGA | 56.38 |
| Laptop CPU | 1.772 |

The laptop CPU was faster for this small attention workload. The MicroBlaze and FPGA values are taken from the previous team benchmark report. Repeated hardware measurements are still pending.

One Transformer trial took 45.5 us, possibly due to background activity. This value was kept in the results.

## 6. Files Created

- `benchmark_cpu.cpp`
- `cpu_benchmark_results.csv`
- `CPU_Benchmark_Report.md`

## 7. Problems Faced

Windows Smart App Control initially blocked the compiled program. After changing the security setting, the program executed successfully.

## 8. Current Status

- [x] Attention-only CPU benchmark
- [x] Full Transformer CPU benchmark
- [x] Numerical verification
- [x] Benchmark results saved
- [ ] Trained arithmetic model benchmark
- [ ] Final CPU and FPGA comparison

The baseline FP32 CPU benchmark is completed. I will repeat the benchmark after the trained arithmetic model is available.
