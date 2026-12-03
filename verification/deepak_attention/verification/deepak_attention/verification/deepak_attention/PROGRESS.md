# Deepak Kapil — Self-Attention Accelerator Progress

**Project:** Team A3 — Tiny Transformer on FPGA  
**Component:** Self-Attention Hardware Accelerator  
**Target FPGA:** Artix-7 (Nexys A7-100T)  
**Last updated:** 3 December 2026

## Completed Work

- [x] Q/K/V projection implementation and software verification
- [x] Scaled QKᵀ attention-score verification
- [x] Numerically stable Softmax verification
- [x] Attention-weighted sum verification
- [x] FP32 attention numerical verification — PASS
- [x] Review of the optimized FP32 attention implementation
- [x] INT8/mixed-precision Python verification — PASS
- [x] INT8/mixed-precision C++ verification — PASS
- [x] Preparation of the verification report and evidence package

## Numerical Verification Results

The INT8/mixed-precision experiment was evaluated using 8 tokens and 16 features.

| Metric | C++ result |
|---|---:|
| Maximum absolute error | 0.00158866 |
| Mean absolute error | 0.000476264 |
| RMSE | 0.000595119 |
| Non-finite values | 0 |
| Experimental tolerance | 0.01 |
| Result | PASS |

The Python verification produced closely matching results.

These results demonstrate software-level numerical agreement for the supplied test case.

## Previously Reported Hardware Progress

According to the team's progress summary:

- Attention C simulation — completed
- HLS synthesis — completed
- Hardware resource optimization — reported reduction from 262 to 118 DSPs
- C/RTL co-simulation — completed
- Attention interface verification — completed

These results should be cross-checked against the corresponding hardware reports.

## Pending Work

- [ ] Confirm the final FP32 source version used for FPGA synthesis
- [ ] Collect numerical output from the physical FPGA
- [ ] Compare actual FPGA output against the reference
- [ ] Evaluate INT8 hardware synthesis and resource utilization, if required

## Handover Status

**FP32 software verification:** Completed for the supplied test case.

**INT8/mixed-precision software verification:** Completed for the supplied test case.

**Physical FPGA verification:** Pending.

The team can proceed with FP32 hardware integration using the confirmed HLS source version.

The INT8 implementation is experimental and should not be treated as hardware-verified.
