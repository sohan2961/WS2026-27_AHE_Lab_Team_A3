# Final integrated project

The latest supplied build is `deployment/transformer_final.elf`, with its matching source snapshot from Rahman's `transformer_final_build_pass`. The FPGA accelerator is FP32 attention, not an all-hardware Transformer.

## Structure
- `firmware/`: final MicroBlaze `src/` and `model/` including trained weights, prediction head, attention driver and I/O control.
- `deployment/`: bitstream, XSA, CPU-only/hybrid/final ELF and standalone calculator ELF. See `SHA256SUMS.txt` for provenance.
- `hls/`, `reference/`, `data/`, `scripts/`: original shared baseline reference and HLS source. `run_hls_v2.tcl` selects the resource-limited variant; baseline scripts deliberately select `attention.cpp`.
- `reports/`: actual HLS and Vivado implementation reports.

## Host verification (Linux / Git Bash)
From repository root:
```bash
python -m pip install -r requirements.txt
bash Final_Project/scripts/run_host_test.sh
bash Final_Project/scripts/run_host_attention.sh
```
Windows: run the equivalent `.ps1` scripts in `scripts/`. For HLS, change to `Final_Project` and run `vitis_hls -f scripts/run_hls_v2.tcl` (2025.1). The script is a portable starting point; compare reports to the archived HLS build. The baseline and V2 are distinct; do not compile both implementations into one executable.

## FPGA demonstration
1. Open Vitis 2025.1, create/import a platform from `deployment/transformer_system.xsa`, and regenerate BSP as needed. Program the board with `deployment/transformer_system_wrapper.bit` and load `deployment/transformer_final.elf` using a matching MicroBlaze debug target. Confirm board and platform mapping first.
2. Open serial terminal at the configured UART baud rate (verify BSP/design; prior plan was 115200 8N1).
3. SW0–SW6 = B; SW7–SW13 = A; SW14 = CPU-only (0) or FPGA hybrid (1); SW15 = single (0) or benchmark (1). Press BTNC. Operands 0–127, sum 0–254. The display is intended to show the trained prediction; direct addition in source is used only as the reference check.
4. Capture UART output for both modes, compare predictions, and record repeated timings. The final firmware emits `run,mode,a,b,prediction,expected,cycles,correct`; the older collector accepts a different attention CSV schema, so do not feed final firmware logs into it unchanged.

## Important limitations
Build artifacts are preserved; hardware tools and a physical board were not available during repository cleanup. Historical project metadata may contain machine-specific paths. Rebuild steps require Vivado/Vitis 2025.1 and regenerated platform/BSP. Final trained board accuracy and repeated benchmark measurements are pending evidence. See [Rahman hardware sources](../Rahman/) and [status](../docs/STATUS.md).
