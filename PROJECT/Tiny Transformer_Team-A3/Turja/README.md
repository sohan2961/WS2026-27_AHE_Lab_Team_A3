# Turja — Transformer model and trained arithmetic inference

- `hls/`: Transformer layers, full encoder and resource-limited attention implementation.
- `embedded/arithmetic/`: selected Experiment 04, epoch 152, encoding, FP32 weights and prediction head. See [model contract](embedded/arithmetic/README.md).
- `verification/`: golden, inference, exhaustive and trained-layer regression C++ tests.

The reported model has 3,144 parameters (12,576 bytes), supports unsigned 7-bit operands, and achieved 99.8901% exhaustive software exact accuracy. The archive includes exported weights and inference code, but not the original training dataset/checkpoint or complete training scripts. Full board accuracy remains pending.
