#ifndef ARITHMETIC_ENCODING_H
#define ARITHMETIC_ENCODING_H

#define ARITHMETIC_TOKENS 8
#define ARITHMETIC_DIM 16
#define ARITHMETIC_INPUT_COUNT 128

static inline int encode_arithmetic_input(
    unsigned int a,
    unsigned int b,
    float output[ARITHMETIC_INPUT_COUNT])
{
    if (a > 127u || b > 127u)
        return -1;

    for (int i = 0; i < ARITHMETIC_INPUT_COUNT; ++i)
        output[i] = 0.0f;

    for (int i = 0; i < 7; ++i)
    {
        output[i * ARITHMETIC_DIM] =
            (float)((a >> i) & 1u);

        output[i * ARITHMETIC_DIM + 1] =
            (float)((b >> i) & 1u);
    }

    for (int i = 0; i < ARITHMETIC_TOKENS; ++i)
    {
        output[i * ARITHMETIC_DIM + i + 2] = 1.0f;
    }

    return 0;
}

#endif
