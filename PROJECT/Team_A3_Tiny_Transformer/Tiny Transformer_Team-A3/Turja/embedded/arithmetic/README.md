# Team A3 - Trained Arithmetic Model Integration

## Selected Model

Experiment: 04
Checkpoint epoch: 152
Precision: FP32
Total parameters: 3144
Parameter memory: 12576 bytes

## Model Configuration

Input A: unsigned 7-bit (0-127)
Input B: unsigned 7-bit (0-127)
Expected sum: 0-254

Sequence length: 8
Embedding dimension: 16
Attention heads: 1
FFN dimension: 32
LayerNorm epsilon: 1e-5

## Input Encoding

Input shape: [8][16]
Initialize all features to zero.

For token i = 0 to 6:
    input[i][0] = (A >> i) & 1
    input[i][1] = (B >> i) & 1

For token i = 0 to 7:
    input[i][i + 2] = 1.0

Token 7 has zero operand bits.
Features 10-15 remain zero.
Bit ordering: LSB first.

## Transformer Core Header

File: include/trained_core_weights.h
Array: trained_core_weights[2112]

Row-major weight offsets:

WQ          0
WK        256
WV        512
WO        768
W1       1024
W2       1536
LN1_G    2048
LN1_B    2064
LN2_G    2080
LN2_B    2096

## Prediction Head Header

File: include/trained_head_weights.h

trained_head_weights[1024]
trained_head_bias[8]

Flatten final Transformer output [8][16]
into 128 features in row-major order.

For output bit b = 0 to 7:

    logit[b] = trained_head_bias[b]

    for j = 0 to 127:
        logit[b] += trained_head_weights[b*128+j] * output[j]

    bit[b] = (logit[b] >= 0.0f)

Decode predicted integer:

    prediction = sum(bit[b] * (1 << b))

Do not clip predictions to 254.
A prediction of 255 must count as incorrect.

## Software Evaluation Results

Training accuracy: 99.9913%
Validation accuracy: 99.8373%
Unseen test accuracy: 99.4715%
Exhaustive exact accuracy: 99.8901%
Exhaustive bit accuracy: 99.9847%

Correct predictions: 16366 / 16384
Incorrect predictions: 18

## Weight Verification

Compiled host C parameters: 3144
Identical FP32 parameters: 3144
Bit mismatches: 0
Maximum absolute error: 0

Status: PASS

## Integration Status

Existing FPGA attention architecture unchanged.
Prediction head intended for MicroBlaze CPU.

Embedded inference implementation and hardware
verification are still pending.
