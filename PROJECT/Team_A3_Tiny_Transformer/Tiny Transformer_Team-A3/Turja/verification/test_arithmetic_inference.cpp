#include <cstdio>
#include <cmath>

#include "arithmetic_inference.h"

int main()
{
    const unsigned int cases[][2] = {
        {0, 0},
        {1, 1},
        {10, 20},
        {47, 25},
        {63, 64},
        {100, 27},
        {127, 127},
        {15, 15}
    };

    const int count = 8;

    int correct = 0;

    printf("C++ ARITHMETIC INFERENCE\n\n");

    for (int i = 0; i < count; ++i)
    {
        unsigned int a = cases[i][0];
        unsigned int b = cases[i][1];

        float core_output[128];
        float logits[8];

        unsigned int prediction = 0;

        int status = arithmetic_inference(
            a, b,
            core_output,
            logits,
            &prediction
        );

        if (status != 0)
            return 1;

        for (int j = 0; j < 128; ++j)
        {
            if (!std::isfinite(core_output[j]))
                return 2;
        }

        for (int j = 0; j < 8; ++j)
        {
            if (!std::isfinite(logits[j]))
                return 3;
        }

        unsigned int expected = a + b;

        bool match = prediction == expected;

        correct += match ? 1 : 0;

        printf(
            "A=%3u B=%3u | Expected=%3u | "
            "Predicted=%3u | %s\n",
            a, b, expected, prediction,
            match ? "CORRECT" : "INCORRECT"
        );
    }

    printf("\nTotal samples: %d\n", count);
    printf("Correct predictions: %d\n", correct);
    printf("Incorrect predictions: %d\n", count-correct);

    printf("Finite value verification: PASS\n");
    printf("C++ INFERENCE EXECUTION: COMPLETED\n");

    return 0;
}
