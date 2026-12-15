
#include "transformer_top.h"
#include "attention.h"
#include "transformer_layers.h"
#include "attention_fpga.h"

// Execution mode
static unsigned int execution_mode = 0;

// Hardware execution status
static int inference_status = 0;

void transformer_set_mode(unsigned int mode)
{
    execution_mode = (mode == 0U) ? 0U : 1U;
}

int transformer_get_status()
{
    return inference_status;
}

void transformer_top(
    const float input[INPUT_COUNT],
    const float weights[WEIGHT_COUNT],
    float output[INPUT_COUNT])
{
    static float x[TOKENS][DIM];
    static float n[TOKENS][DIM];
    static float a[TOKENS][DIM];

    inference_status = 0;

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

    // Step 3: Select attention execution
    if (execution_mode == 0U)
    {
        // CPU-only attention
        attention_block(n, weights, a);
    }
    else
    {
        // Hardware-accelerated attention
        inference_status =
            attention_fpga(n, weights, a);

        if (inference_status != 0)
        {
            // Prevent stale output on hardware failure.
            for (int i = 0; i < INPUT_COUNT; ++i)
            {
                output[i] = 0.0f;
            }

            return;
        }
    }

    // Step 4: First residual connection
    for (int t = 0; t < TOKENS; ++t)
    {
        for (int j = 0; j < DIM; ++j)
        {
            x[t][j] += a[t][j];
        }
    }

    // Step 5: LayerNorm 2
    layer_norm(
        x,
        &weights[LN2_GAMMA],
        &weights[LN2_BETA],
        n
    );

    // Step 6: Feed-forward network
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

