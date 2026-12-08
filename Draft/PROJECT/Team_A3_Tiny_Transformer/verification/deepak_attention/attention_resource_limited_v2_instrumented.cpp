#include "attention.h"
#include <cmath>

// Nexys A7-100T, Vitis HLS 2025.1: resource-oriented FP32 experiment (v2).
// The numerical algorithm is unchanged. Q/K/V are computed in a single
// sequentially reused projection loop rather than three function call sites.
//
// The HLS ALLOCATION constraints limit FP32 operator *instances* within each
// function. They do not directly limit the number of DSP48 slices; check the
// synthesis report. Resource reuse may increase latency.

static void project_qkv_limited(const float x[TOKENS][DIM],
                                const float weights[WEIGHT_COUNT],
                                float q[TOKENS][DIM],
                                float k[TOKENS][DIM],
                                float v[TOKENS][DIM]) {
#pragma HLS INLINE off
#pragma HLS ALLOCATION instances=fmul limit=8 operation
#pragma HLS ALLOCATION instances=fadd limit=8 operation

    for (int projection = 0; projection < 3; ++projection) {
        // Do not automatically pipeline or unroll the projection selector.
        // This prevents creation of independent Q/K/V projection datapaths.
#pragma HLS PIPELINE off
#pragma HLS UNROLL off

        const int offset = (projection == 0) ? WQ :
                           (projection == 1) ? WK : WV;
        for (int t = 0; t < TOKENS; ++t) {
            for (int j = 0; j < DIM; ++j) {
                float sum = 0.0f;
                for (int i = 0; i < DIM; ++i) {
                    sum += x[t][i] * weights[offset + i * DIM + j];
                }
                if (projection == 0) {
                    q[t][j] = sum;
                } else if (projection == 1) {
                    k[t][j] = sum;
                } else {
                    v[t][j] = sum;
                }
            }
        }
    }
}

static void project_output_limited(const float context[TOKENS][DIM],
                                   const float weights[WEIGHT_COUNT],
                                   float y[TOKENS][DIM]) {
#pragma HLS INLINE off
#pragma HLS ALLOCATION instances=fmul limit=8 operation
#pragma HLS ALLOCATION instances=fadd limit=8 operation

    for (int t = 0; t < TOKENS; ++t) {
        for (int j = 0; j < DIM; ++j) {
            float sum = 0.0f;
            for (int i = 0; i < DIM; ++i) {
                sum += context[t][i] * weights[WO + i * DIM + j];
            }
            y[t][j] = sum;
        }
    }
}

void attention_block(const float x[TOKENS][DIM],
                     const float weights[WEIGHT_COUNT],
                     float y[TOKENS][DIM]) {
#pragma HLS INLINE off
#pragma HLS ALLOCATION instances=fmul limit=8 operation
#pragma HLS ALLOCATION instances=fadd limit=8 operation

    float q[TOKENS][DIM];
    float k[TOKENS][DIM];
    float v[TOKENS][DIM];
    float probability[TOKENS][TOKENS];
    float context[TOKENS][DIM];

    project_qkv_limited(x, weights, q, k, v);
#ifdef ATTENTION_TEST_HOOKS
    extern float verify_q[TOKENS][DIM], verify_k[TOKENS][DIM], verify_v[TOKENS][DIM];
    for (int t = 0; t < TOKENS; ++t) for (int i = 0; i < DIM; ++i) {
        verify_q[t][i] = q[t][i]; verify_k[t][i] = k[t][i]; verify_v[t][i] = v[t][i];
    }
#endif

    // Stable, scaled dot-product attention. Preserve the baseline's order of
    // floating-point additions and the 1/sqrt(16) = 0.25f scale.
    for (int t = 0; t < TOKENS; ++t) {
        float score[TOKENS];
        float max_score = -1.0e30f;
        for (int s = 0; s < TOKENS; ++s) {
            float dot = 0.0f;
            for (int i = 0; i < DIM; ++i) {
                dot += q[t][i] * k[s][i];
            }
            score[s] = dot * 0.25f;
            if (score[s] > max_score) max_score = score[s];
        }
        float denominator = 0.0f;
#ifdef ATTENTION_TEST_HOOKS
        extern float verify_scores[TOKENS][TOKENS];
        for (int s = 0; s < TOKENS; ++s) verify_scores[t][s] = score[s];
#endif
        for (int s = 0; s < TOKENS; ++s) {
            float e = std::exp(score[s] - max_score);
            probability[t][s] = e;
            denominator += e;
        }
        for (int s = 0; s < TOKENS; ++s) {
            probability[t][s] /= denominator;
        }
#ifdef ATTENTION_TEST_HOOKS
        extern float verify_probs[TOKENS][TOKENS];
        for (int s = 0; s < TOKENS; ++s) verify_probs[t][s] = probability[t][s];
#endif
    }

    for (int t = 0; t < TOKENS; ++t) {
        for (int i = 0; i < DIM; ++i) {
            float sum = 0.0f;
            for (int s = 0; s < TOKENS; ++s) {
                sum += probability[t][s] * v[s][i];
            }
            context[t][i] = sum;
        }
    }

#ifdef ATTENTION_TEST_HOOKS
    extern float verify_context[TOKENS][DIM];
    for (int t = 0; t < TOKENS; ++t) for (int i = 0; i < DIM; ++i)
        verify_context[t][i] = context[t][i];
#endif
    project_output_limited(context, weights, y);
}
