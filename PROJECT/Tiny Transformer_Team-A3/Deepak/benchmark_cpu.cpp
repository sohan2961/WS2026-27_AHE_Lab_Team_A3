#include "../../hls/transformer_config.h"
#include "../../hls/attention.h"
#include "../../hls/transformer_top.h"

#include <algorithm>
#include <chrono>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>

constexpr int WARMUP = 20;
constexpr int TRIALS = 100;
constexpr double TOLERANCE = 1e-4;

using Clock = std::chrono::steady_clock;

static bool load(const std::string& path, float* values, int count) {
    std::ifstream file(path);

    if (!file) {
        std::cerr << "Missing file: " << path << "\n";
        return false;
    }

    for (int i = 0; i < count; ++i) {
        if (!(file >> values[i]) || !std::isfinite(values[i])) {
            std::cerr << "Invalid data: " << path << "\n";
            return false;
        }
    }

    std::string extra;
    return !(file >> extra);
}

static bool verify(const float* actual, const float* expected,
                   double& max_error, int& failures) {
    max_error = 0.0;
    failures = 0;

    for (int i = 0; i < INPUT_COUNT; ++i) {
        if (!std::isfinite(actual[i])) {
            max_error = std::numeric_limits<double>::infinity();
            ++failures;
            continue;
        }

        double error = std::abs(
            double(actual[i]) - double(expected[i])
        );

        max_error = std::max(max_error, error);

        if (error > TOLERANCE)
            ++failures;
    }

    return failures == 0;
}

static void summary(const std::string& mode,
                    const std::vector<double>& times,
                    double max_error, int passed) {
    double mean = std::accumulate(
        times.begin(), times.end(), 0.0
    ) / times.size();

    double variance = 0.0;

    for (double time : times)
        variance += (time - mean) * (time - mean);

    double stddev = std::sqrt(
        variance / (times.size() - 1)
    );

    std::cout << "\nMode: " << mode << "\n";
    std::cout << "Trials: " << times.size() << "\n";
    std::cout << "Minimum latency (us): "
              << *std::min_element(times.begin(), times.end()) << "\n";
    std::cout << "Maximum latency (us): "
              << *std::max_element(times.begin(), times.end()) << "\n";
    std::cout << "Mean latency (us): " << mean << "\n";
    std::cout << "Sample standard deviation (us): "
              << stddev << "\n";
    std::cout << "Maximum absolute error: " << max_error << "\n";
    std::cout << "Passed trials: " << passed << "/" << TRIALS << "\n";
}

template<typename Function>
static bool benchmark(const std::string& mode,
                      Function inference,
                      float* output,
                      const float* expected,
                      std::ofstream& csv) {

    std::vector<double> times;
    times.reserve(TRIALS);

    double overall_error = 0.0;
    int passed = 0;

    // Warm-up runs are not included in the measurements.
    for (int i = 0; i < WARMUP; ++i)
        inference();

    for (int trial = 1; trial <= TRIALS; ++trial) {

        auto start = Clock::now();

        inference();

        auto end = Clock::now();

        double latency = std::chrono::duration<double, std::micro>(
            end - start
        ).count();

        times.push_back(latency);

        // Verification is outside the timed interval.
        double max_error;
        int failures;

        bool ok = verify(output, expected, max_error, failures);

        overall_error = std::max(overall_error, max_error);

        if (ok)
            ++passed;

        // CSV logging is also outside the timed interval.
        csv << mode << ","
            << trial << ","
            << latency << ","
            << max_error << ","
            << failures << ","
            << (ok ? "PASS" : "FAIL") << "\n";
    }

    summary(mode, times, overall_error, passed);

    return passed == TRIALS;
}

int main(int argc, char** argv) {

    if (argc != 3) {
        std::cerr << "Usage: benchmark_cpu <data_folder> <csv_file>\n";
        return 2;
    }

    std::string dir = argv[1];

    float input[INPUT_COUNT];
    float weights[WEIGHT_COUNT];
    float normalized[TOKENS][DIM];

    float expected_attention[INPUT_COUNT];
    float expected_output[INPUT_COUNT];

    float attention_output[TOKENS][DIM];
    float transformer_output[INPUT_COUNT];

    if (!load(dir + "/input.txt", input, INPUT_COUNT) ||
        !load(dir + "/weights.txt", weights, WEIGHT_COUNT) ||
        !load(dir + "/expected_ln1.txt",
              &normalized[0][0], INPUT_COUNT) ||
        !load(dir + "/expected_attention.txt",
              expected_attention, INPUT_COUNT) ||
        !load(dir + "/expected_output.txt",
              expected_output, INPUT_COUNT))
        return 2;

    std::ofstream csv(argv[2]);

    if (!csv) {
        std::cerr << "Cannot create CSV file\n";
        return 2;
    }

    csv << std::setprecision(10);
    std::cout << std::setprecision(10);

    csv << "mode,trial,latency_us,max_abs_error,"
           "failed_outputs,result\n";

    std::cout << "LAPTOP CPU FP32 BENCHMARK\n";
    std::cout << "Warm-up iterations: " << WARMUP << "\n";
    std::cout << "Measured iterations per mode: " << TRIALS << "\n";
    std::cout << "Tolerance: " << TOLERANCE << "\n";

    bool attention_pass = benchmark(
        "attention_only",
        [&]() {
            attention_block(normalized, weights, attention_output);
        },
        &attention_output[0][0],
        expected_attention,
        csv
    );

    bool transformer_pass = benchmark(
        "full_transformer",
        [&]() {
            transformer_top(input, weights, transformer_output);
        },
        transformer_output,
        expected_output,
        csv
    );

    csv.flush();

    if (!csv) {
        std::cerr << "Failed to write benchmark results\n";
        return 2;
    }

    bool passed = attention_pass && transformer_pass;

    std::cout << "\nOVERALL: "
              << (passed ? "PASS" : "FAIL") << "\n";

    return passed ? 0 : 1;
}