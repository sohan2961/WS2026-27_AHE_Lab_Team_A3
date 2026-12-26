# Md Mostafizur Rahman — FPGA integration

- `HLS_Attention/`: resource-limited attention package, exported IP, synthesis/co-sim reports and original tool configuration.
- `Vivado_Hardware/`: original Vivado project source, BD, constraints, VHDL display controller and platform exports. IP repo path in XPR adjusted to the included IP. Regenerate output products and wrapper, reset old runs, reselect board files if needed; legacy incremental checkpoint references may need clearing.
- `Vitis_Workspace/`: application sources, not a complete generated BSP/workspace. Recreate platform from XSA; local tool paths may need updating.
- `Verified_Backups/`: attention, timer, UART, calculator and CPU/hybrid/final build snapshots. Names reflect original archive; build-pass does not prove execution.

Final runnable artifacts and current firmware: [Final_Project](../Final_Project/). Original generated caches and temporary build products were omitted to make the repository maintainable; retain the uploaded archive for exact local-project restoration.
