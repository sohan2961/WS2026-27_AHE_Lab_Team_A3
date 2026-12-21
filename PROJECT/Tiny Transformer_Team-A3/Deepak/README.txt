DEEPAK: FP32 SELF-ATTENTION INDEPENDENT VERIFICATION

Purpose: Compare the supplied resource-limited FP32 attention implementation
against an independently calculated double-precision reference at every stage:
Q, K, V, scaled QK^T, Softmax, weighted sum, and output projection. Also compare
with the supplied expected_attention.txt and check probability row sums.

FILES
- attention_resource_limited_v2_original.cpp: unchanged uploaded source.
- attention_resource_limited_v2_instrumented.cpp: identical mathematics; only
  temporary test-only instrumentation was inserted under ATTENTION_TEST_HOOKS.
- attention.h: stand-alone shape/offset definitions, based on provided screenshots;
  use only in this verification folder.
- verify_attention.cpp: self-contained stage-by-stage double-reference verifier.
- data/: copies of the user's provided reference data.

On any machine with a working C++ compiler, in this folder:
  g++ -std=c++11 -O2 -Wno-unknown-pragmas -DATTENTION_TEST_HOOKS -I. attention_resource_limited_v2_instrumented.cpp verify_attention.cpp -o verify_attention
  ./verify_attention

Expected result: numerical pass for supplied test case; actual values printed.
No Python, NumPy, FPGA board, Vivado or Vitis required to run this CPU test.
This does NOT prove hardware synthesis, physical FPGA verification, DSP usage,
accuracy for other random inputs, or INT8/fixed-point correctness.

Do not compile original and instrumented source together: both define
attention_block() and will produce a duplicate-symbol error.
Physical FPGA benchmarking has been completed. See FPGA_Benchmark/README.md and PROGRESS.md for experimental results.
