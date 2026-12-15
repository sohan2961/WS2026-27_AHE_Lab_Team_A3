#include <cstdio>
#include <cmath>

#include "arithmetic_inference.h"

int main()
{
    const unsigned int cases[12][2] = {
        {0, 0},
        {1, 1},
        {10, 20},
        {47, 25},
        {63, 64},
        {100, 27},
        {127, 127},
        {15, 15},
        {47, 47},
        {8, 88},
        {88, 8},
        {39, 39}
    };

    FILE *file = fopen(
        "build/cpp_arithmetic_golden.txt", "w"
    );

    if (!file)
        return 1;

    for (int i = 0; i < 12; ++i)
    {
        float core[128];
        float logits[8];

        unsigned int prediction = 0;

        int status = arithmetic_inference(
            cases[i][0],
            cases[i][1],
            core,
            logits,
            &prediction
        );

        if (status != 0)
        {
            fclose(file);
            return 2;
        }

        for (int j = 0; j < 128; ++j)
        {
            if (!std::isfinite(core[j]))
            {
                fclose(file);
                return 3;
            }

            fprintf(file, "%.9g\n", core[j]);
        }

        for (int j = 0; j < 8; ++j)
        {
            if (!std::isfinite(logits[j]))
            {
                fclose(file);
                return 4;
            }

            fprintf(file, "%.9g\n", logits[j]);
        }

        fprintf(file, "%u\n", prediction);
    }

    fclose(file);

    printf("Total test cases: 12\n");
    printf("Core output values: 1536\n");
    printf("Logit values: 96\n");
    printf("Integer predictions: 12\n");
    printf("C++ GOLDEN OUTPUT EXPORT: PASS\n");

    return 0;
}
