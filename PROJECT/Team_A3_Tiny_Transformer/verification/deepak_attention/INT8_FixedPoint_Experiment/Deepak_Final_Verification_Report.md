# Self-Attention Hardware Accelerator — Verification Report

**Team:** A3 — Tiny Transformer on FPGA  
**Contributor:** Deepak Kapil  
**Assigned component:** Self-Attention Hardware Accelerator  
**Target FPGA:** Artix-7 (Nexys A7-100T)  
**Report date:** 3 December 2026

---

## 1. Objective

The objective of this work is to implement and verify the self-attention computations of an 8-token, 16-dimensional Tiny Transformer.

The assigned responsibilities include:

- Query, Key, and Value (Q/K/V) projections
- Scaled attention-score calculation
- Numerically stable Softmax
- Attention-weighted sum
- Numerical correctness verification
- Investigation of INT8/fixed-point arithmetic

The goal is to establish numerical correctness before evaluating reduced-precision hardware optimization.

## 2. System Configuration

| Parameter | Value |
|---|---|
| Number of tokens | 8 |
| Embedding dimension | 16 |
| Attention heads | 1 |
| Attention scaling factor | 1/4 |
| Baseline precision | FP32 |
| Experimental precision | INT8 Q/K/V with FP32 remaining operations |

The self-attention calculation follows:

\[
Q=XW_Q,\qquad K=XW_K,\qquad V=XW_V
\]

\[
S=\frac{QK^T}{\sqrt{16}}=\frac{QK^T}{4}
\]

\[
P=\operatorname{Softmax}(S)
\]

\[
Y=(PV)W_O
\]

## 3. FP32 Self-Attention Verification

The optimized FP32 attention implementation was evaluated using the supplied reference data.

**Reference files:**

- `data/expected_ln1.txt`
- `data/weights.txt`
- `data/expected_attention.txt`

### 3.1 Recorded FP32 verification results

| Verification stage | Result |
|---|---|
| Q projection | PASS |
| K projection | PASS |
| V projection | PASS |
| Scaled QKᵀ scores | PASS |
| Stable Softmax | PASS |
| Attention-weighted sum | PASS |
| Output projection | PASS |
| Softmax probability checks | PASS |
| Comparison against expected attention output | PASS |

**Maximum absolute output error:** Approximately 4.47 × 10⁻⁸

**Overall recorded result:** PASS

These results demonstrate agreement between the tested FP32 software implementation and the supplied reference data for the evaluated test case.

This test does not establish numerical correctness on the physical FPGA.

## 4. Optimized FP32 Source Review

The following files were reviewed:

- `attention.h`
- `attention_resource_limited_v2_original.cpp`

The header defines 8 tokens, 16 features, and a total weight count of 2112.

The weight offsets for the Q, K, V, and output projections are consistent with the expected row-major matrix layout.

The reviewed implementation includes:

- Reused Q/K/V projection calculations
- Scaled dot-product attention
- Numerically stable Softmax
- Attention-weighted sum
- Final output projection

The implementation also contains HLS resource allocation directives intended to limit floating-point operator instances.

No obvious mathematical or indexing errors were identified in the reviewed source.

**Limitation:** Source review alone does not establish hardware resource utilization or confirm that this source version matches the team's final synthesized FPGA implementation.

## 5. INT8/Mixed-Precision Implementation

A separate experimental attention implementation was developed to investigate reduced-precision arithmetic.

**Implementation file:**

`INT8_FixedPoint_Experiment/attention_int8.cpp`

The experiment uses symmetric INT8 quantization for Q/K/V projection inputs and weights.

The projection multiplication uses INT8 operands with INT32 accumulation. The accumulated result is then converted to floating-point values.

The remaining attention operations use FP32 arithmetic.

| Operation | Experimental precision |
|---|---|
| Q/K/V projections | INT8 × INT8 → INT32 |
| Scaled attention scores | FP32 |
| Softmax | FP32 |
| Attention-weighted sum | FP32 |
| Output projection | FP32 |

This implementation is therefore a **mixed-precision experiment**, not a fully integer-only attention accelerator.

## 6. INT8 Python Numerical Verification

An independent Python/NumPy implementation evaluated the mixed-precision calculation against the supplied FP32 attention reference.

**Verification script:**

`INT8_FixedPoint_Experiment/verify_int8.py`

**Recorded result file:**

`INT8_FixedPoint_Experiment/int8_verification_results.txt`

### 6.1 Numerical results

| Measurement | Recorded value |
|---|---:|
| Maximum absolute error | 0.0015886761 |
| Mean absolute error | 0.0004762661 |
| RMSE | 0.0005951214 |
| Maximum Softmax row-sum error | 0.0000000596 |
| Experimental tolerance | 0.01 |
| Result | PASS |

The maximum absolute error is below the selected experimental tolerance:

\[
0.0015886761 < 0.01
\]

The Python mixed-precision experiment therefore satisfies the selected tolerance for the supplied test case.

**Limitation:** The tolerance of 0.01 is an experimental evaluation criterion and is not yet a formally approved system requirement.

## 7. Existing FPGA Development Progress

According to the team's supplied progress summary, the following activities have been completed:

| Activity | Team-reported status |
|---|---|
| Attention C simulation | Completed |
| HLS synthesis | Completed |
| Hardware resource optimization | Completed |
| C/RTL co-simulation | Completed |
| Attention interface verification | Completed |

The team also reports reducing DSP utilization from **262 to 118 DSPs**.

This resource figure is retained as a **team-reported result**. It should be supported by the relevant synthesis reports before being presented as independently verified evidence.

These completed activities do not establish numerical correctness on the physical FPGA.

## 8. Remaining Verification Work

### 8.1 Final source confirmation

The final versions of `attention.cpp` and `attention.h` must be confirmed against the source actually used for the team's verified HLS implementation.

### 8.2 Physical FPGA numerical verification

Numerical verification on the physical FPGA remains pending.

This requires collecting the actual accelerator output from the board and comparing it with the expected FP32 results.

The comparison should record:

- Hardware configuration
- Test inputs and weights
- FPGA-generated output
- Maximum and mean numerical error
- PASS/FAIL criteria

### 8.3 Hardware evaluation of INT8

Any proposed INT8 resource savings or performance improvements require synthesis and implementation evidence.

No INT8 DSP, LUT, timing, power, or latency improvement is claimed in this report.

## 9. INT8 C++ Execution Verification

The experimental mixed-precision attention implementation was compiled using the Zig C++ toolchain (version 0.17.1) and executed locally on Windows.

The implementation uses INT8 operands with INT32 accumulation for Q/K/V projections. Attention-score calculation, stable Softmax, the attention-weighted sum, and the final output projection remain in FP32.

The program compared the calculated attention output with the supplied FP32 reference data.

### 9.1 Numerical results

| Measurement | C++ result |
|---|---:|
| Maximum absolute error | 0.00158866 |
| Mean absolute error | 0.000476264 |
| RMSE | 0.000595119 |
| Maximum reference magnitude | 0.181159 |
| Non-finite values | 0 |
| Experimental tolerance | 0.01 |
| Result | PASS |

The maximum absolute error satisfies the selected experimental criterion:

\[
0.00158866 < 0.01
\]

The independently executed Python implementation produced closely matching numerical results.

This provides software-level evidence that the C++ mixed-precision experiment behaves consistently with its Python reference for the evaluated test data.

The result does not establish FPGA synthesis compatibility, hardware resource savings, or physical FPGA numerical correctness.

**Status: INT8 C++ software verification completed for the supplied test case.**

---

## 10. Conclusion

The supplied FP32 verification package records successful numerical checks of Q/K/V projections, scaled attention scores, stable Softmax, the attention-weighted sum, and the final output projection.

The INT8/FP32 mixed-precision experiment was independently tested using Python and compiled and executed using C++. Both tests passed the experimental maximum-error tolerance of 0.01 for the supplied data.

The available evidence supports FP32 software verification and mixed-precision numerical feasibility for the evaluated test case.

**Remaining work:** Confirm the final hardware source version, obtain physical FPGA numerical verification results, and evaluate INT8 synthesis results if hardware quantization is required.

**Overall status: Software verification completed for the supplied test cases; physical FPGA verification remains pending.**