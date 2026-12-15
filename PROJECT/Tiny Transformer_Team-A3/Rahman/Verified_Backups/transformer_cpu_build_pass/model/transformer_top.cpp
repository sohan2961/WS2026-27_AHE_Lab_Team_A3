
#include "transformer_top.h"
#include "attention.h"
#include "transformer_layers.h"

// CPU implementation for standalone MicroBlaze.
// Static workspace: single-threaded, non-reentrant.

void transformer_top(
    const float input[INPUT_COUNT],
    const float weights[WEIGHT_COUNT],
    float output[INPUT_COUNT])
{
    // Reusable intermediate tensors
    static float x[TOKENS][DIM];
    static float n[TOKENS][DIM];
    static float a[TOKENS][DIM];

    // Step 1: Load input
    for (int t = 0; t < TOKENS; ++t)
    {
        for (int j = 0; j < DIM; ++j)
        {
            x[t][j] = input[t * DIM + j];
        }
    }

    // Step 2: LayerNorm 1
    layer_norm(
        x,
        &weights[LN1_GAMMA],
        &weights[LN1_BETA],
        n
    );

    // Step 3: CPU attention
    attention_block(n, weights, a);

    // Step 4: First residual connection
    // Reuse x to store R1
    for (int t = 0; t < TOKENS; ++t)
    {
        for (int j = 0; j < DIM; ++j)
        {
            x[t][j] += a[t][j];
        }
    }

    // Step 5: LayerNorm 2
    // Reuse normalized tensor n
    layer_norm(
        x,
        &weights[LN2_GAMMA],
        &weights[LN2_BETA],
        n
    );

    // Step 6: Feed-forward network
    // Reuse attention output buffer a
    feed_forward(n, weights, a);

    // Step 7: Second residual connection
    for (int t = 0; t < TOKENS; ++t)
    {
        for (int j = 0; j < DIM; ++j)
        {
            output[t * DIM + j] =
                x[t][j] + a[t][j];
        }
    }
}
