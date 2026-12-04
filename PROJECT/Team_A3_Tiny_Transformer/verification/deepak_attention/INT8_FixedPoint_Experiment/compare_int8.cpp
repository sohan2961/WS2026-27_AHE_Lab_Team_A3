#include "../attention.h"

#include <algorithm>
#include <cmath>
#include <fstream>
#include <iostream>

// Function implemented in attention_int8.cpp
void attention_int8_experiment(
    const float x[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    float y[TOKENS][DIM]
);

// Read floating-point values from a reference file.
bool read_values(const char* filename, float* values, int count) {
    std::ifstream file(filename);

    if (!file) {
        std::cerr << "ERROR: Cannot open " << filename << "\n";
        return false;
    }

    for (int i = 0; i < count; ++i) {
        if (!(file >> values[i])) {
            std::cerr << "ERROR: Invalid or missing value in "
                      << filename << "\n";
            return false;
        }
    }

    return true;
}

int main() {
    // Transformer dimensions: 8 tokens x 16 features.
    float input[TOKENS][DIM];
    float weights[WEIGHT_COUNT];
    float expected[TOKENS][DIM];
    float actual[TOKENS][DIM];

    // Load the input to the attention block.
    if (!read_values(
            "data/expected_ln1.txt",
            &input[0][0],
            INPUT_COUNT)) {
        return 1;
    }

    // Load the model weights.
    if (!read_values(
            "data/weights.txt",
            weights,
            WEIGHT_COUNT)) {
        return 1;
    }

    // Load the expected FP32 attention output.
    if (!read_values(
            "data/expected_attention.txt",
            &expected[0][0],
            INPUT_COUNT)) {
        return 1;
    }

    // Run experimental INT8 Q/K/V attention.
    attention_int8_experiment(input, weights, actual);

    double max_error = 0.0;
    double total_error = 0.0;
    double squared_error = 0.0;
    double max_reference = 0.0;

    int nonfinite = 0;

    for (int t = 0; t < TOKENS; ++t) {
        for (int i = 0; i < DIM; ++i) {
            double a = actual[t][i];
            double b = expected[t][i];

            if (!std::isfinite(a) || !std::isfinite(b)) {
                ++nonfinite;
                continue;
            }

            double error = std::fabs(a - b);

            max_error = std::max(max_error, error);
            total_error += error;
            squared_error += error * error;
            max_reference = std::max(max_reference, std::fabs(b));
        }
    }

    const int count = INPUT_COUNT;
    const double mean_error = total_error / count;
    const double rmse = std::sqrt(squared_error / count);

    std::cout << "=====================================\n";
    std::cout << "  INT8 ATTENTION VERIFICATION REPORT\n";
    std::cout << "=====================================\n";

    std::cout << "Tokens: " << TOKENS << "\n";
    std::cout << "Features: " << DIM << "\n";
    std::cout << "Compared values: " << count << "\n";

    std::cout << "\nPrecision configuration:\n";
    std::cout << "Q/K/V: INT8 x INT8 -> INT32\n";
    std::cout << "Softmax: FP32\n";
    std::cout << "Weighted sum: FP32\n";
    std::cout << "Output projection: FP32\n";

    std::cout << "\nNumerical comparison:\n";
    std::cout << "Maximum absolute error: "
              << max_error << "\n";

    std::cout << "Mean absolute error: "
              << mean_error << "\n";

    std::cout << "RMSE: "
              << rmse << "\n";

    std::cout << "Maximum reference magnitude: "
              << max_reference << "\n";

    std::cout << "Non-finite values: "
              << nonfinite << "\n";

    // Illustrative threshold for this experiment.
    // The final acceptable tolerance must be agreed with the team.
    const double tolerance = 0.01;

    std::cout << "\nExperimental tolerance: "
              << tolerance << "\n";

    if (nonfinite == 0 && max_error <= tolerance) {
        std::cout << "RESULT: PASS (experimental tolerance)\n";
    } else {
        std::cout << "RESULT: FAIL (experimental tolerance)\n";
    }

    std::cout << "=====================================\n";

    return (nonfinite == 0 && max_error <= tolerance) ? 0 : 1;
}