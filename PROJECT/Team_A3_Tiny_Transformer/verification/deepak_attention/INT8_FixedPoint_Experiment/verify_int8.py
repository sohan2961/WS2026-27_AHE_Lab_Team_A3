from pathlib import Path
import numpy as np

# Project configuration
TOKENS = 8
DIM = 16
ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data"

# Load reference data
x = np.loadtxt(DATA / "expected_ln1.txt", dtype=np.float32)
x = x.reshape(TOKENS, DIM)

weights = np.loadtxt(DATA / "weights.txt", dtype=np.float32)
expected = np.loadtxt(
    DATA / "expected_attention.txt", dtype=np.float32
).reshape(TOKENS, DIM)

assert weights.size == 2112, "Incorrect number of weights"

# Weight offsets
WQ = 0
WK = 256
WV = 512
WO = 768


def quantize_int8(values, scale):
    return np.clip(
        np.rint(values / scale), -127, 127
    ).astype(np.int8)


def project_int8(x, weights, offset):
    w = weights[offset:offset + 256].reshape(DIM, DIM)

    sx = max(float(np.max(np.abs(x))) / 127.0, 1e-12)
    sw = max(float(np.max(np.abs(w))) / 127.0, 1e-12)

    xq = quantize_int8(x, sx)
    wq = quantize_int8(w, sw)

    # INT8 multiplication with INT32 accumulation
    result = xq.astype(np.int32) @ wq.astype(np.int32)

    return result.astype(np.float32) * np.float32(sx * sw)


# Step 1: Quantized Q/K/V projections
q = project_int8(x, weights, WQ)
k = project_int8(x, weights, WK)
v = project_int8(x, weights, WV)

# Step 2: Scaled attention scores
scores = (q @ k.T) * np.float32(0.25)

# Step 3: Stable Softmax
shifted = scores - np.max(scores, axis=1, keepdims=True)
exp_scores = np.exp(shifted)
probability = exp_scores / np.sum(
    exp_scores, axis=1, keepdims=True
)

# Step 4: Attention-weighted sum
context = probability @ v

# Step 5: Output projection
wo = weights[WO:WO + 256].reshape(DIM, DIM)
actual = context @ wo

# Numerical verification
error = np.abs(actual - expected)

max_error = float(np.max(error))
mean_error = float(np.mean(error))
rmse = float(np.sqrt(np.mean(error ** 2)))
row_sum_error = float(
    np.max(np.abs(np.sum(probability, axis=1) - 1.0))
)

tolerance = 0.01

passed = (
    np.all(np.isfinite(actual))
    and max_error <= tolerance
)

print("=" * 45)
print("INT8 / MIXED-PRECISION ATTENTION VERIFICATION")
print("=" * 45)

print("Tokens:", TOKENS)
print("Features:", DIM)
print("Compared values:", actual.size)

print("\nNumerical results:")
print(f"Maximum absolute error: {max_error:.10f}")
print(f"Mean absolute error:    {mean_error:.10f}")
print(f"RMSE:                   {rmse:.10f}")
print(f"Softmax row-sum error:  {row_sum_error:.10f}")

print("\nExperimental tolerance:", tolerance)
print("RESULT:", "PASS" if passed else "FAIL")
print("=" * 45)

# Save the results
report = (
    "INT8 / MIXED-PRECISION ATTENTION VERIFICATION\n"
    f"Maximum absolute error: {max_error:.10f}\n"
    f"Mean absolute error: {mean_error:.10f}\n"
    f"RMSE: {rmse:.10f}\n"
    f"Softmax row-sum error: {row_sum_error:.10f}\n"
    f"Experimental tolerance: {tolerance}\n"
    f"RESULT: {'PASS' if passed else 'FAIL'}\n"
)

output = Path(__file__).parent / "int8_verification_results.txt"
output.write_text(report)

print("\nResults saved to:", output)