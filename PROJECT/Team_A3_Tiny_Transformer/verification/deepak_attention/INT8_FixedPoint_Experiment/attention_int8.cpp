#include "../attention.h"
#include <cmath>
#include <cstdint>

// Experimental mixed-precision self-attention.
// Q/K/V projections: INT8 multiplication + INT32 accumulation.
// Softmax, weighted sum and output projection: FP32.
// The original FP32 attention_block() remains unchanged.

static int8_t quantize_int8(float value, float scale) {
    int q = static_cast<int>(std::round(value / scale));

    if (q > 127) q = 127;
    if (q < -127) q = -127;

    return static_cast<int8_t>(q);
}

static float find_scale(const float x[TOKENS][DIM]) {
    float maximum = 0.0f;

    for (int t = 0; t < TOKENS; ++t) {
        for (int i = 0; i < DIM; ++i) {
            float a = std::fabs(x[t][i]);
            if (a > maximum) maximum = a;
        }
    }

    return (maximum > 0.0f) ? maximum / 127.0f : 1.0f;
}

static float weight_scale(
    const float weights[WEIGHT_COUNT],
    int offset
) {
    float maximum = 0.0f;

    for (int i = 0; i < DIM * DIM; ++i) {
        float a = std::fabs(weights[offset + i]);
        if (a > maximum) maximum = a;
    }

    return (maximum > 0.0f) ? maximum / 127.0f : 1.0f;
}

static void project_int8(
    const float x[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    int offset,
    float output[TOKENS][DIM]
) {
    float sx = find_scale(x);
    float sw = weight_scale(weights, offset);

    int8_t xq[TOKENS][DIM];
    int8_t wq[DIM][DIM];

    for (int t = 0; t < TOKENS; ++t) {
        for (int i = 0; i < DIM; ++i) {
            xq[t][i] = quantize_int8(x[t][i], sx);
        }
    }

    for (int i = 0; i < DIM; ++i) {
        for (int j = 0; j < DIM; ++j) {
            wq[i][j] = quantize_int8(
                weights[offset + i * DIM + j], sw
            );
        }
    }

    for (int t = 0; t < TOKENS; ++t) {
        for (int j = 0; j < DIM; ++j) {
            int32_t accumulator = 0;

            for (int i = 0; i < DIM; ++i) {
                accumulator +=
                    static_cast<int32_t>(xq[t][i]) *
                    static_cast<int32_t>(wq[i][j]);
            }

            output[t][j] =
                static_cast<float>(accumulator) * sx * sw;
        }
    }
}

void attention_int8_experiment(
    const float x[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    float y[TOKENS][DIM]
) {
    float q[TOKENS][DIM];
    float k[TOKENS][DIM];
    float v[TOKENS][DIM];

    float probability[TOKENS][TOKENS];
    float context[TOKENS][DIM];

    // Step 1: INT8 Q/K/V projections
    project_int8(x, weights, WQ, q);
    project_int8(x, weights, WK, k);
    project_int8(x, weights, WV, v);

    // Step 2: Scaled attention scores and stable Softmax
    for (int t = 0; t < TOKENS; ++t) {
        float score[TOKENS];
        float max_score = -1.0e30f;

        for (int s = 0; s < TOKENS; ++s) {
            float dot = 0.0f;

            for (int i = 0; i < DIM; ++i) {
                dot += q[t][i] * k[s][i];
            }

            score[s] = dot * 0.25f;

            if (score[s] > max_score) {
                max_score = score[s];
            }
        }

        float denominator = 0.0f;

        for (int s = 0; s < TOKENS; ++s) {
            float e = std::exp(score[s] - max_score);

            probability[t][s] = e;
            denominator += e;
        }

        for (int s = 0; s < TOKENS; ++s) {
            probability[t][s] /= denominator;
        }
    }

    // Step 3: Attention-weighted sum
    for (int t = 0; t < TOKENS; ++t) {
        for (int i = 0; i < DIM; ++i) {
            float sum = 0.0f;

            for (int s = 0; s < TOKENS; ++s) {
                sum += probability[t][s] * v[s][i];
            }

            context[t][i] = sum;
        }
    }

    // Step 4: FP32 output projection
    for (int t = 0; t < TOKENS; ++t) {
        for (int j = 0; j < DIM; ++j) {
            float sum = 0.0f;

            for (int i = 0; i < DIM; ++i) {
                sum += context[t][i] *
                       weights[WO + i * DIM + j];
            }

            y[t][j] = sum;
        }
    }
}