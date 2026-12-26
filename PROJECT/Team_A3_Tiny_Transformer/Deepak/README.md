# Deepak Kapil — independent verification

Read [PROGRESS.md](PROGRESS.md) (13 December 2026) and [FP32 verification instructions](README.txt). Includes eight deterministic cases, residual test, raw results, and [INT8 experiment](INT8_FixedPoint_Experiment/Deepak_Final_Verification_Report.md). Baseline full-block software and earlier instrumented V2 tests passed; the progress report states a fresh V2 run was blocked by Windows security. Final physical trained FPGA testing remains open.

From this directory, baseline residual test:
```bash
g++ -std=c++11 -O2 verify_residual.cpp ../Final_Project/hls/transformer_top.cpp ../Final_Project/hls/transformer_layers.cpp ../Final_Project/hls/attention.cpp -o /tmp/a3_residual
/tmp/a3_residual data
```
