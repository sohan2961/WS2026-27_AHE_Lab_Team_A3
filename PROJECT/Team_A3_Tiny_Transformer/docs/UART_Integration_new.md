# UART integration — pending hardware work

Owner: Mostafizur. Turja + Deepak own collection, numerical comparison and graphs. UART is for laptop communications, not AI computation.

## Hardware sequence
1. Back up the verified benchmark project and make a separate Vivado copy. Keep the existing attention IP, timer, clock, reset and BRAM mappings unchanged.
2. Add AXI UART Lite to a spare/new SmartConnect master port; connect the existing 100 MHz clock and active-low peripheral reset. Assign a nonoverlapping address in Address Editor. Interrupt is optional for polling.
3. Set proposed 115200 baud, 8 data bits, no parity, 1 stop bit; verify actual settings in IP and terminal. Expose RX/TX and use the exact Nexys A7-100T master XDC and board schematic to identify USB-UART pins, directions and I/O standards. Do not guess pins or addresses.
4. Validate, synthesize, implement, check timing, generate bitstream and export matching XSA. Update a separate Vitis platform and confirm UART base address/driver in generated BSP. Set stdout if using xil_printf; integer output avoids unsupported float formatting.
5. Program the matching bitstream/ELF, open the correct Windows COM port at the configured baud and run Hello World. Confirm reset and existing attention/timer smoke tests still pass.
6. Print CSV records after timed intervals. Never print, wait for serial or refresh display inside timed inference. Use one header, one record per completed trial; log CPU and FPGA separately. A failed trial stays in the dataset.

## Proposed record format
`mode,run,cycles,clock_hz,failed_outputs,max_abs_error,pass`

Modes `cpu_attention`, `fpga_attention`, `cpu_full`, `hybrid_full`, `cpu_arithmetic`, `hybrid_arithmetic`. Run starts at 1 for each mode. `pass` is 1 only when numerical checks and timeout checks pass. Use scientific notation for error (or format offline from raw float bits if BSP cannot print floats). Capture the actual observed lines; sample file is synthetic parser test only.

## Laptop use
Run `python scripts/collect_uart_new.py --port COM5 --output logs.csv --count 200` (replace COM5 with actual port; install pyserial). Open terminal or collector, not both. Reset/start board after collector is open. Offline parser: `python scripts/collect_uart_new.py --input data/uart_sample_new.csv --output parsed.csv`. No physical UART test has been performed here.

## Board demonstration
Switches and buttons supply operands/mode/start; the 7-segment shows prediction. UART emits detailed accuracy and latency; AXI Timer measures only the selected compute interval. UART is not mandatory for arithmetic execution but is part of checkpoint 8 and useful for checkpoint 17.
