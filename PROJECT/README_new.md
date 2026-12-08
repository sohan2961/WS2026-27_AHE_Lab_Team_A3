# Team A3 — updated project entry point (8 December 2026)

All original archive entries are preserved unchanged. Use this file for current planning; older README files describe historical plans. The 18 original checkpoint titles remain authoritative; new task IDs are supplementary.

## Start here
- [Parallel work plan](4_Week_Progress/Parallel_Work_Plan_new.md)
- [New Excel tracker](Tracking_Members/Team_A3_Parallel_Tracker_new.xlsx) (companion to the preserved original)
- [UART integration](Team_A3_Tiny_Transformer/docs/UART_Integration_new.md)
- [Benchmark methodology and evidence](Team_A3_Tiny_Transformer/docs/Benchmark_Method_new.md)
- [Software handoff](Team_A3_Tiny_Transformer/config/Software_Handoff_new.md)
- [Change log](CHANGELOG_new.md)

## Current status
Attention physical verification and initial CPU/FPGA measurements reported complete: 128/128 outputs passed, 56.38 us FPGA versus 162.52473 ms MicroBlaze. UART, repeatability, complete Transformer hardware deployment and arithmetic training remain open. The archive already contains a complete deterministic NumPy reference and C++ starter layers: audit/verify and reuse them rather than rebuilding from zero. The provided XSA is not assumed to be the latest timer build. Latest local bitstreams, firmware and raw board logs must be added by Mostafizur.
