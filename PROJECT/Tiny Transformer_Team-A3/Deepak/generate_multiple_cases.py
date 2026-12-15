from pathlib import Path
import numpy as np

TOKENS = 8
DIM = 16
FF_DIM = 32
EPS = np.float32(1e-5)

OUT = Path(__file__).resolve().parent / "multiple_cases"


def norm(x, gamma, beta):
    mean = x.mean(axis=-1, keepdims=True)
    variance = ((x - mean) ** 2).mean(axis=-1, keepdims=True)
    return (x - mean) / np.sqrt(variance + EPS) * gamma + beta


def generate_case(name, seed, mode="random"):
    rng = np.random.default_rng(seed)

    x = (rng.standard_normal((TOKENS, DIM)) * 0.5).astype(np.float32)

    def random_weight(shape):
        return (rng.standard_normal(shape) * 0.12).astype(np.float32)

    wq = random_weight((DIM, DIM))
    wk = random_weight((DIM, DIM))
    wv = random_weight((DIM, DIM))
    wo = random_weight((DIM, DIM))
    w1 = random_weight((DIM, FF_DIM))
    w2 = random_weight((FF_DIM, DIM))

    g1 = np.ones(DIM, dtype=np.float32)
    b1 = np.zeros(DIM, dtype=np.float32)
    g2 = np.ones(DIM, dtype=np.float32)
    b2 = np.zeros(DIM, dtype=np.float32)

    if mode == "zero_input":
        x.fill(0)

    elif mode == "constant_input":
        x.fill(0.5)

    elif mode == "small_input":
        x *= np.float32(0.001)

    elif mode == "large_input":
        x *= np.float32(100)

    elif mode == "zero_weights":
        for w in (wq, wk, wv, wo, w1, w2):
            w.fill(0)

    weights = np.concatenate([
        a.ravel() for a in
        (wq, wk, wv, wo, w1, w2, g1, b1, g2, b2)
    ])

    assert weights.size == 2112

    # LayerNorm 1
    n1 = norm(x, g1, b1)

    # Self-attention
    q = n1 @ wq
    k = n1 @ wk
    v = n1 @ wv

    scores = (q @ k.T) * np.float32(0.25)

    shifted = scores - scores.max(axis=1, keepdims=True)
    probs = np.exp(shifted)
    probs /= probs.sum(axis=1, keepdims=True)

    attention = (probs @ v) @ wo

    # Residual 1
    r1 = x + attention

    # LayerNorm 2
    n2 = norm(r1, g2, b2)

    # Feed-forward network
    ffn = np.maximum(n2 @ w1, np.float32(0)) @ w2

    # Residual 2
    output = r1 + ffn

    if mode == "zero_weights":
        assert np.array_equal(output, x)

    case_dir = OUT / name
    case_dir.mkdir(parents=True, exist_ok=True)

    arrays = {
        "input.txt": x,
        "weights.txt": weights,
        "expected_ln1.txt": n1,
        "expected_attention.txt": attention,
        "expected_residual1.txt": r1,
        "expected_ln2.txt": n2,
        "expected_ffn.txt": ffn,
        "expected_output.txt": output,
    }

    for filename, array in arrays.items():
        assert np.isfinite(array).all(), filename

        np.savetxt(
            case_dir / filename,
            array.astype(np.float32).reshape(-1, 1),
            fmt="%.9g"
        )

    print(f"GENERATED | {name} | seed={seed}")


def main():
    cases = [
        ("case_01_random", 101, "random"),
        ("case_02_random", 202, "random"),
        ("case_03_random", 303, "random"),
        ("case_04_zero_input", 404, "zero_input"),
        ("case_05_constant_input", 505, "constant_input"),
        ("case_06_small_input", 606, "small_input"),
        ("case_07_large_input", 707, "large_input"),
        ("case_08_zero_weights", 808, "zero_weights"),
    ]

    for name, seed, mode in cases:
        generate_case(name, seed, mode)

    print("\nTotal test cases generated:", len(cases))
    print("Output folder:", OUT)


if __name__ == "__main__":
    main()