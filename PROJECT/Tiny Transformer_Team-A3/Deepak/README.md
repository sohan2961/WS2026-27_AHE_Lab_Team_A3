# Deepak Kapil — independent verification

Read [PROGRESS.md](PROGRESS.md) (21 December 2026) and [FP32 verification instructions](README.txt). Includes eight deterministic cases, residual test, raw results, and [INT8 experiment](INT8_FixedPoint_Experiment/Deepak_Final_Verification_Report.md). Baseline and V2 numerical verification, laptop CPU benchmarking and physical FPGA performance measurements have been completed.

From this directory, baseline residual test:
```bash
g++ -std=c++11 -O2 verify_residual.cpp ../Final_Project/hls/transformer_top.cpp ../Final_Project/hls/transformer_layers.cpp ../Final_Project/hls/attention.cpp -o /tmp/a3_residual
/tmp/a3_residual data
```


## Physical FPGA Benchmark Results

| Metric | CPU Only | FPGA Hybrid |
|---|---:|---:|
| Benchmark runs | 100 | 100 |
| Correct predictions for 7 + 6 | 100 | 100 |
| Average latency (ms) | 294.6627 | 133.9111 |
| Speedup | 1.00x | 2.20x |

The FPGA-hybrid implementation achieved a 54.55% reduction
in average inference latency for the selected benchmark input.

Additional testing identified a shared prediction error for
15 + 15, where both execution modes predicted 62 instead of 30.

## Experimental Documentation

- [Complete progress report](PROGRESS.md)
- [Physical FPGA benchmark](FPGA_Benchmark/README.md)
- [Laptop CPU benchmark](CPU_Benchmark_Report.md)
- [Performance statistics](FPGA_Benchmark/Benchmark_v2/Performance.csv)
- [UART measurements](FPGA_Benchmark/Benchmark_v2/UART.txt)

## Performance Comparison

![CPU and FPGA comparison](FPGA_Benchmark/Benchmark_v2/Comparison.png)
