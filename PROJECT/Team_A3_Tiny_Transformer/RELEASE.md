# Team A3 release | 26 December 2026

Use Final_Project/deployment for the interactive demo. All six deployment checksums were verified. The BIT matches the image embedded in the XSA. This update preserves the existing hardware, firmware and trained parameters. No new board run was performed during packaging.

The report and tracker are under docs/report and docs/team. Results are grouped by test method under results. The A14 benchmark source is separate from the interactive application. To reproduce the host model from benchmarks/A14 with g++, run

```sh
g++ -std=c++17 -O2 -IFirmware/model -IFirmware/src benchmark.cpp Firmware/model/transformer_top.cpp Firmware/model/transformer_layers.cpp Firmware/model/attention_resource_limited_v2.cpp -o benchmark
echo "24 5" | ./benchmark
```

The timing report shows positive setup and hold slack. Review routed DRC warnings before modifying hardware. Vivado estimated 0.812 W with low confidence. No physical power measurement is claimed.

For presentation, show the same input in both modes and use the matched 100-pair results for the performance comparison. Preserve the full software error list as a limitation.
