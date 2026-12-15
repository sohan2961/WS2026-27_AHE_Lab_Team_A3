#ifndef ARITHMETIC_INFERENCE_H
#define ARITHMETIC_INFERENCE_H

#include "transformer_top.h"
#include "arithmetic_encoding.h"
#include "trained_core_weights.h"
#include "arithmetic_prediction_head.h"

static_assert(INPUT_COUNT == 128, "Input size mismatch");
static_assert(WEIGHT_COUNT == 2112, "Weight count mismatch");

static inline int arithmetic_inference(
    unsigned int a,
    unsigned int b,
    float core_output[128],
    float logits[8],
    unsigned int *prediction)
{
    float input[INPUT_COUNT];

    if (encode_arithmetic_input(a, b, input) != 0)
    {
        return -1;
    }

    transformer_top(
        input,
        trained_core_weights,
        core_output
    );

    *prediction = arithmetic_predict(
        core_output,
        logits
    );

    return 0;
}

#endif
