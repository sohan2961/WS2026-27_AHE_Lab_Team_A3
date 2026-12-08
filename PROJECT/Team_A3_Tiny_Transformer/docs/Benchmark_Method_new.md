# Benchmark method and reported evidence — 7 December 2026

| Metric | MicroBlaze | FPGA attention |
|---|---:|---:|
| Clock | 100 MHz | 100 MHz |
| Cycles | 16,252,473 | 5,638 |
| Latency | 162.52473 ms | 56.38 us |
| Max absolute error | 4.097819e-8 | 4.470348e-8 |
| Failed outputs | 0/128 | 0/128 |

Source: user's XSDB/WATCH readings in conversation, not new measurements or raw log files. Ratio 16252473/5638 = approximately 2882.67x; latency reduction 99.9653%. CPU has no hardware FPU or multiplier enabled. FPGA invocation includes start/done polling, excludes input loading and verification. CPU compute interval excludes input loading and verification. No sustained throughput or measured power claim. HLS V2 estimate 118 DSP, 52.62 us; final integrated utilization must be rechecked.

## Repeat protocol
Use same model, vectors, clock, and documented compiler flags; avoid debugger halts. Run 100 trials per mode (warm-up separately); capture cycles, frequency, error and pass. Read timer before/after computation with unsigned wrap-safe subtraction; ensure interval < 2^32 cycles. Verify every output and record failures. UART writes outside interval. Report n, min, max, mean, sample std, and ratio of mean latency; keep raw rows. Separate attention-only invocation from full-block end-to-end inference (include intermediate staging/copies for hybrid). Exclude human switch/button wait, display refresh and logging from both. Record compiler optimization, hardware config and timing boundary. Laptop/GPU optional: same weights, batch size, warm-up, explicit GPU synchronization; separate cross-platform comparison.

Checkpoint 17 is initially demonstrated but repeatability and full-block measurement remain pending. Checkpoint 8 UART pending. Checkpoint 9 attention-only hardware verified, full-block feasibility pending. Checkpoint 15 mixed-precision software only; 16 attention resource optimization complete, further optimization optional. Checkpoint 12 board results retrieved by debugger; UART evidence pending. No new board measurements in this archive update.
