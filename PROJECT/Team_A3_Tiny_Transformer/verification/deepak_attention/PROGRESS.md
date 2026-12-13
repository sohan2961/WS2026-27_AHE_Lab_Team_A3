# Deepak Kapil – Self-Attention and Transformer Progress

**Project:** Team A3 – Tiny Transformer on FPGA  
**Target FPGA:** Nexys A7-100T (Artix-7)  
**Last updated:** 13 December 2026

## 1. Completed Work

- [x] Q/K/V projection implementation and verification
- [x] Scaled attention score verification
- [x] Softmax verification
- [x] Attention weighted sum and output projection verification
- [x] FP32 attention software testing
- [x] Review of resource-limited V2 attention code
- [x] LayerNorm 1 and LayerNorm 2 verification
- [x] FFN verification
- [x] Residual 1 and Residual 2 verification
- [x] Complete Transformer software testing
- [x] Testing with different inputs and weights
- [x] INT8/mixed-precision Python and C++ testing

## 2. Transformer Configuration

The following configuration is used for the current implementation:

| Parameter | Value |
|---|---:|
| Number of tokens | 8 |
| Embedding dimension | 16 |
| Attention heads | 1 |
| FFN dimensions | 16 → 32 → 16 |
| Input elements | 128 |
| Output elements | 128 |
| Attention weights | 1024 |
| Total weights | 2112 |
| Attention scaling factor | 0.25 |
| LayerNorm epsilon | 1e-5 |
| Precision | FP32 |
| Activation function | ReLU |

## 3. FP32 Attention Verification

The individual attention stages were tested using the instrumented V2 implementation. The C++ results were compared with an independent double-precision reference and the existing Python-generated attention output.

| Stage | Maximum absolute error | Result |
|---|---:|---|
| Q projection | 1.09683e-07 | PASS |
| K projection | 1.14909e-07 | PASS |
| V projection | 1.45022e-07 | PASS |
| Scaled attention scores | 8.57808e-08 | PASS |
| Softmax | 1.96642e-08 | PASS |
| Attention weighted sum | 4.37187e-08 | PASS |
| Output projection | 2.26408e-08 | PASS |
| Softmax normalization | 6.70552e-08 | PASS |
| Python reference comparison | 4.47035e-08 | PASS |

Tolerance: 2e-5

Overall result: PASS

I also reviewed the current resource-limited V2 code and compared it with the instrumented version. The reviewed changes are used to store intermediate values for testing.

These are previous verification results. A new execution of the V2 test was blocked by Windows security.

## 4. Complete Transformer Verification

On 8 December, I compiled and tested the complete Transformer implementation using the Zig C++ compiler on my laptop.

| Component | Maximum absolute error | Result |
|---|---:|---|
| LayerNorm 1 | 2.38419e-07 | PASS |
| Self-attention | 4.47035e-08 | PASS |
| LayerNorm 2 | 2.38419e-07 | PASS |
| FFN | 8.94070e-08 | PASS |
| Complete Transformer | 2.38419e-07 | PASS |

All tested components passed with zero failed elements out of 128.

## 5. Residual Connection Verification

The existing Transformer testbench did not check both residual connections separately. Therefore, I created a new C++ verification file called `verify_residual.cpp`.

The two residual connections are:

- R1 = X + Attention(LN1(X))
- R2 = R1 + FFN(LN2(R1))

I used the existing Python reference data to calculate the expected residual values. This allowed me to perform the tests without changing the existing Python or C++ implementation files.

Results obtained on 13 December:

| Test | Maximum absolute error | Failed elements | Result |
|---|---:|---:|---|
| Residual 1 | 1.19209e-07 | 0/128 | PASS |
| Residual 2 | 2.38419e-07 | 0/128 | PASS |
| Python final reference | 2.38419e-07 | 0/128 | PASS |
| Transformer integration | 2.38419e-07 | 0/128 | PASS |

Tolerance: 1e-4

Overall result: PASS

The test was executed twice and produced the same results. The residual calculations were tested separately using the existing C++ layer functions. The complete Transformer output was also compared with the Python reference.

## 6. Testing with Different Inputs and Weights

The previous tests were based on only one input and weight combination. To extend the testing, I created a Python script called `generate_multiple_cases.py`.

The script generates eight different test cases using NumPy. Fixed random seeds are used so that the test data can be generated again.

| Test case | Maximum absolute error | Result |
|---|---:|---|
| Random case 1 | 1.19209e-07 | PASS |
| Random case 2 | 1.19209e-07 | PASS |
| Random case 3 | 1.19209e-07 | PASS |
| Zero input | 0 | PASS |
| Constant input | 0 | PASS |
| Small input values | 1.04308e-07 | PASS |
| Large input values | 1.49012e-08 | PASS |
| Zero attention and FFN weights | 0 | PASS |

Summary:

- Total test cases: 8
- Passed test cases: 8
- Failed test cases: 0
- Total verification checks: 32
- Total element comparisons: 4096
- Failed element comparisons: 0
- Maximum absolute error: 1.19209e-07
- Tolerance: 1e-4

All eight test cases passed using the baseline C++ Transformer implementation.

For the zero-weights case, the output was equal to the original input, which is the expected behavior of the residual connections when the attention and FFN weight matrices are zero.

## 7. INT8/Mixed-Precision Experiment

I previously tested an experimental INT8/mixed-precision attention implementation in Python and C++.

| Metric | C++ result |
|---|---:|
| Maximum absolute error | 0.00158866 |
| Mean absolute error | 0.000476264 |
| RMSE | 0.000595119 |
| Non-finite values | 0 |
| Tolerance | 0.01 |
| Result | PASS |

The Python and C++ results were close to each other. However, this experiment was performed only for the attention block and not for a complete trained INT8 Transformer model.

## 8. New Files Added

The following files were created for the additional verification work:

- `verify_residual.cpp` – Residual connection verification.
- `residual_verification_results.txt` – Residual test results.
- `generate_multiple_cases.py` – Python script for generating different test cases.
- `multiple_cases_results.txt` – Results of all eight test cases.
- `multiple_cases/` – Generated input, weight and reference files.

The existing implementation and reference data of the team were not modified.

## 9. Hardware Progress

According to the previous updates from the hardware side of the team:

- Attention C simulation completed.
- HLS synthesis completed.
- DSP usage reportedly reduced from 262 to 118.
- C/RTL co-simulation completed.
- Attention interface verification completed.

These results still need to be checked with the corresponding hardware reports.

## 10. Problems Faced

While testing the resource-limited V2 implementation, both verification programs compiled successfully, but Windows Smart App Control blocked the executable files.

The baseline residual verification program worked without any issues. Therefore, I continued testing different inputs and weights using the baseline implementation.

Fresh numerical testing of the V2 implementation is still pending. No Windows security settings were changed.

## 11. Pending Work

- [ ] Review the latest interface contract.
- [ ] Complete fresh V2 numerical verification.
- [ ] Confirm the final attention source used for FPGA synthesis.
- [ ] Review the trained arithmetic model and exported weights.
- [ ] Implement trained model inference in C++.
- [ ] Implement and verify the arithmetic prediction head.
- [ ] Compare Python and C++ predictions.
- [ ] Evaluate accuracy using unseen arithmetic examples.
- [ ] Compare trained FP32 and INT8 accuracy.
- [ ] Perform laptop CPU benchmarking.
- [ ] Collect FPGA UART measurements (currently on hold).
- [ ] Compare CPU and FPGA performance.
- [ ] Upload the new verification files to GitHub.

## 12. Current Status

The baseline FP32 Transformer has been successfully verified using the original reference data and eight additional test cases.

Both residual connections passed the numerical tests. The maximum errors were within the selected tolerance.

The previous instrumented V2 attention tests passed, but fresh V2 execution is currently blocked by Windows security.

The current tests are software-level tests using functional test weights. Testing with trained arithmetic weights and physical FPGA verification is still pending.