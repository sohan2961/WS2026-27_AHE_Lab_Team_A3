#ifndef ARITHMETIC_PREDICTION_HEAD_H
#define ARITHMETIC_PREDICTION_HEAD_H

#include "trained_head_weights.h"

static inline unsigned int arithmetic_predict(
    const float features[128],
    float logits[8])
{
    unsigned int prediction = 0;

    for (int bit = 0; bit < 8; ++bit)
    {
        float sum = trained_head_bias[bit];

        for (int j = 0; j < 128; ++j)
        {
            sum += trained_head_weights[bit * 128 + j]
                   * features[j];
        }

        logits[bit] = sum;

        if (sum >= 0.0f)
        {
            prediction |= (1u << bit);
        }
    }

    return prediction;
}

#endif
