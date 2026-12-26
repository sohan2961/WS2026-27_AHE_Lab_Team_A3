#include "../Final_Project/hls/transformer_config.h"
#include "../Final_Project/hls/transformer_layers.h"
#include "../Final_Project/hls/transformer_top.h"
#include "../Final_Project/hls/attention.h"

#include <algorithm>
#include <cmath>
#include <fstream>
#include <iostream>
#include <string>

static bool load(const std::string& path, float* data, int count) {
    std::ifstream file(path);

    if (!file) {
        std::cerr << "Missing file: " << path << "\n";
        return false;
    }

    for (int i = 0; i < count; ++i) {
        if (!(file >> data[i]) || !std::isfinite(data[i])) {
            std::cerr << "Invalid data: " << path << "\n";
            return false;
        }
    }

    std::string extra;
    return !(file >> extra);
}

static bool check(const char* name, const float* actual,
                  const float* expected) {
    const double tolerance = 1e-4;
    double max_error = 0.0;
    int failures = 0;

    for (int i = 0; i < INPUT_COUNT; ++i) {
        if (!std::isfinite(actual[i])) {
            ++failures;
            continue;
        }

        double error = std::abs(
            double(actual[i]) - double(expected[i])
        );

        max_error = std::max(max_error, error);

        if (error > tolerance)
            ++failures;
    }

    std::cout << (failures == 0 ? "PASS" : "FAIL")
              << " | " << name
              << " | max_abs_error=" << max_error
              << " | failed_elements=" << failures
              << "/" << INPUT_COUNT << "\n";

    return failures == 0;
}

int main(int argc, char** argv) {
    const std::string dir = argc > 1 ? argv[1] : "../Final_Project/data";

    float input[INPUT_COUNT];
    float weights[WEIGHT_COUNT];
    float expected_attention[INPUT_COUNT];
    float expected_ffn[INPUT_COUNT];
    float expected_output[INPUT_COUNT];

    if (!load(dir + "/input.txt", input, INPUT_COUNT) ||
        !load(dir + "/weights.txt", weights, WEIGHT_COUNT) ||
        !load(dir + "/expected_attention.txt",
              expected_attention, INPUT_COUNT) ||
        !load(dir + "/expected_ffn.txt",
              expected_ffn, INPUT_COUNT) ||
        !load(dir + "/expected_output.txt",
              expected_output, INPUT_COUNT))
        return 2;

    float x[TOKENS][DIM];
    float n1[TOKENS][DIM];
    float attention[TOKENS][DIM];
    float r1[TOKENS][DIM];
    float n2[TOKENS][DIM];
    float ffn[TOKENS][DIM];

    float actual_r1[INPUT_COUNT];
    float expected_r1[INPUT_COUNT];
    float actual_r2[INPUT_COUNT];
    float expected_r2[INPUT_COUNT];
    float top_output[INPUT_COUNT];

    for (int i = 0; i < INPUT_COUNT; ++i)
        x[i / DIM][i % DIM] = input[i];

    layer_norm(x, &weights[LN1_GAMMA],
               &weights[LN1_BETA], n1);

    attention_block(n1, weights, attention);

    // Residual connection 1
    for (int i = 0; i < INPUT_COUNT; ++i) {
        int t = i / DIM;
        int j = i % DIM;

        r1[t][j] = x[t][j] + attention[t][j];

        actual_r1[i] = r1[t][j];
        expected_r1[i] = input[i] + expected_attention[i];
    }

    layer_norm(r1, &weights[LN2_GAMMA],
               &weights[LN2_BETA], n2);

    feed_forward(n2, weights, ffn);

    // Residual connection 2
    for (int i = 0; i < INPUT_COUNT; ++i) {
        int t = i / DIM;
        int j = i % DIM;

        actual_r2[i] = r1[t][j] + ffn[t][j];
        expected_r2[i] = expected_r1[i] + expected_ffn[i];
    }

    transformer_top(input, weights, top_output);

    std::cout << "FP32 RESIDUAL VERIFICATION\n";
    std::cout << "Tolerance: 1e-4\n\n";

    bool passed = true;

    passed &= check("Residual 1", actual_r1, expected_r1);
    passed &= check("Residual 2", actual_r2, expected_r2);
    passed &= check("Python final reference",
                    actual_r2, expected_output);
    passed &= check("Transformer integration",
                    top_output, expected_output);

    std::cout << "\nOVERALL: "
              << (passed ? "PASS" : "FAIL") << "\n";

    return passed ? 0 : 1;
}