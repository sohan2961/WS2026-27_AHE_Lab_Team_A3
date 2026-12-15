#include <cstdio>
#include <cmath>

#include "transformer_config.h"
#include "transformer_layers.h"
#include "attention.h"
#include "arithmetic_inference.h"

static bool save_matrix(
    FILE *file,
    const float matrix[TOKENS][DIM])
{
    for (int t = 0; t < TOKENS; ++t)
    {
        for (int j = 0; j < DIM; ++j)
        {
            if (!std::isfinite(matrix[t][j]))
                return false;

            if (fprintf(
                file, "%.9g\n", matrix[t][j]
            ) < 0)
                return false;
        }
    }

    return true;
}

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
        "build/cpp_trained_layer_outputs.txt", "w"
    );

    if (!file)
        return 1;

    const float *w = trained_core_weights;

    for (int c = 0; c < 12; ++c)
    {
        float input[INPUT_COUNT];

        float x[TOKENS][DIM];
        float n1[TOKENS][DIM];
        float a[TOKENS][DIM];
        float r1[TOKENS][DIM];
        float n2[TOKENS][DIM];
        float f[TOKENS][DIM];
        float r2[TOKENS][DIM];

        if (encode_arithmetic_input(
            cases[c][0],
            cases[c][1],
            input
        ) != 0)
        {
            fclose(file);
            return 2;
        }

        for (int t = 0; t < TOKENS; ++t)
            for (int j = 0; j < DIM; ++j)
                x[t][j] = input[t * DIM + j];

        // LayerNorm 1
        layer_norm(
            x,
            &w[LN1_GAMMA],
            &w[LN1_BETA],
            n1
        );

        // Attention
        attention_block(n1, w, a);

        // Residual 1
        for (int t = 0; t < TOKENS; ++t)
            for (int j = 0; j < DIM; ++j)
                r1[t][j] = x[t][j] + a[t][j];

        // LayerNorm 2
        layer_norm(
            r1,
            &w[LN2_GAMMA],
            &w[LN2_BETA],
            n2
        );

        // Feed Forward Network
        feed_forward(n2, w, f);

        // Residual 2
        for (int t = 0; t < TOKENS; ++t)
            for (int j = 0; j < DIM; ++j)
                r2[t][j] = r1[t][j] + f[t][j];

        float top_output[INPUT_COUNT];

        transformer_top(input, w, top_output);

        // Cross-check reconstructed pipeline
        // against the existing transformer_top.
        for (int t = 0; t < TOKENS; ++t)
        {
            for (int j = 0; j < DIM; ++j)
            {
                float expected = top_output[t*DIM+j];

                if (!std::isfinite(expected) ||
                    !std::isfinite(r2[t][j]) ||
                    std::fabs(r2[t][j] - expected) >
                    2e-4f + 2e-4f*std::fabs(expected))
                {
                    fclose(file);
                    return 3;
                }
            }
        }

        if (!save_matrix(file, n1) ||
            !save_matrix(file, a)  ||
            !save_matrix(file, r1) ||
            !save_matrix(file, n2) ||
            !save_matrix(file, f)  ||
            !save_matrix(file, r2))
        {
            fclose(file);
            return 4;
        }

        printf(
            "Case %02d | A=%u B=%u | Export: PASS\n",
            c+1, cases[c][0], cases[c][1]
        );
    }

    fclose(file);

    printf("\nTotal test cases: 12\n");
    printf("Layers and stages per case: 6\n");
    printf("Total exported values: 9216\n");
    printf("Finite value verification: PASS\n");
    printf("Transformer top cross-check: PASS\n");
    printf("TRAINED LAYER OUTPUT EXPORT: PASS\n");

    return 0;
}
