Team A3 | Deepak Kapil | Nexys A7-100T
I tested the trained Transformer with MicroBlaze CPU and FPGA hybrid inference.
I used the 100 MHz timer and measured the arithmetic inference call. UART printing and button waits were outside the timed interval.

7 + 6 benchmark: 100 runs per mode, all predicted 13.
Mean CPU 294.66269 ms, hybrid 133.91111 ms. Ratio of means 2.2004x. Latency fell by 54.55%.

13 distinct pairs: 12/13 correct per mode (92.31%). Mean CPU 295.10442 ms, hybrid 134.29959 ms, speedup 2.1974x.
I counted 7 + 6 once for accuracy. Both modes agreed on all 13 predictions.
After a five-minute wait without a reset, both modes returned 13 again for 7 + 6.
The operator confirmed the wait. UART has no wall-clock timestamps. Stability.csv contains these two repeat tests.
The 100-run timings exclude the additional single tests. Performance.csv gives sample standard deviation in microseconds.
Both predicted 62 for 15 + 15 instead of 30. The absolute error was 32. The cause remains open.
These selected cases do not establish held-out accuracy. The log does not include internal floating-point outputs.
FPGA in the CSV means hybrid. Run python analyze.py here with matplotlib installed to regenerate the tables and figure.