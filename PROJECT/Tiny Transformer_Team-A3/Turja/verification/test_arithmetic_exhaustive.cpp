#include <cstdio>
#include <cmath>
#include <chrono>

#include "arithmetic_inference.h"

int main()
{
    FILE *file = fopen(
        "build/cpp_exhaustive_predictions.csv", "w"
    );

    if (!file)
        return 1;

    fprintf(
        file,
        "input_a,input_b,expected_sum,predicted_sum,correct\n"
    );

    unsigned int total = 0;
    unsigned int correct = 0;
    unsigned int bit_correct[8] = {0};

    double inference_time_us = 0.0;

    for (unsigned int a = 0; a < 128; ++a)
    {
        for (unsigned int b = 0; b < 128; ++b)
        {
            float core[128];
            float logits[8];

            unsigned int prediction = 0;

            auto start =
                std::chrono::steady_clock::now();

            int status = arithmetic_inference(
                a, b, core, logits, &prediction
            );

            auto end =
                std::chrono::steady_clock::now();

            inference_time_us +=
                std::chrono::duration<double, std::micro>(
                    end - start
                ).count();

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
            }

            for (int j = 0; j < 8; ++j)
            {
                if (!std::isfinite(logits[j]))
                {
                    fclose(file);
                    return 4;
                }
            }

            unsigned int expected = a + b;

            bool match = prediction == expected;

            correct += match ? 1 : 0;
            ++total;

            for (int bit = 0; bit < 8; ++bit)
            {
                unsigned int predicted_bit =
                    (prediction >> bit) & 1u;

                unsigned int expected_bit =
                    (expected >> bit) & 1u;

                if (predicted_bit == expected_bit)
                    ++bit_correct[bit];
            }

            fprintf(
                file,
                "%u,%u,%u,%u,%d\n",
                a, b, expected, prediction,
                match ? 1 : 0
            );
        }
    }

    fclose(file);

    unsigned int total_bit_correct = 0;

    for (int bit = 0; bit < 8; ++bit)
        total_bit_correct += bit_correct[bit];

    printf("C++ EXHAUSTIVE INFERENCE RESULTS\n\n");

    printf("Total combinations: %u\n", total);
    printf("Correct predictions: %u\n", correct);
    printf("Incorrect predictions: %u\n", total-correct);

    printf(
        "Exact integer accuracy: %.4f%%\n",
        100.0 * correct / total
    );

    printf(
        "Overall bit accuracy: %.4f%%\n",
        100.0 * total_bit_correct / (total * 8)
    );

    printf("\nIndividual bit accuracy:\n");

    for (int bit = 0; bit < 8; ++bit)
    {
        printf(
            "Bit %d: %.4f%%\n",
            bit,
            100.0 * bit_correct[bit] / total
        );
    }

    printf(
        "\nAverage host inference latency: %.6f us\n",
        inference_time_us / total
    );

    printf(
        "Total measured inference time: %.6f seconds\n",
        inference_time_us / 1000000.0
    );

    printf("Finite value verification: PASS\n");
    printf("C++ EXHAUSTIVE INFERENCE: COMPLETED\n");

    return total == 16384 ? 0 : 5;
}
