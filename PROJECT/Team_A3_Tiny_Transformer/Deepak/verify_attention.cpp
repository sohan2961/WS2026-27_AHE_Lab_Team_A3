#include "attention.h"
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <string>

float verify_q[TOKENS][DIM], verify_k[TOKENS][DIM], verify_v[TOKENS][DIM];
float verify_scores[TOKENS][TOKENS], verify_probs[TOKENS][TOKENS];
float verify_context[TOKENS][DIM];

static bool load(const std::string& path, float* dest, int count) {
    std::ifstream in(path.c_str());
    if (!in) { std::cerr << "Missing: " << path << "\n"; return false; }
    for (int i = 0; i < count; ++i) {
        if (!(in >> dest[i]) || !std::isfinite(dest[i])) {
            std::cerr << "Invalid/missing value " << i << " in " << path << "\n";
            return false;
        }
    }
    float extra;
    if (in >> extra) { std::cerr << "Unexpected extra value in " << path << "\n"; return false; }
    return true;
}
static double max_error(const float* actual, const double* reference, int n) {
    double e = 0;
    for (int i = 0; i < n; ++i) {
        if (!std::isfinite(actual[i])) return std::numeric_limits<double>::infinity();
        e = std::max(e, std::abs((double)actual[i] - reference[i]));
    }
    return e;
}
static double max_error_float(const float* actual, const float* reference, int n) {
    double e = 0;
    for (int i = 0; i < n; ++i) {
        if (!std::isfinite(actual[i])) return std::numeric_limits<double>::infinity();
        e = std::max(e, std::abs((double)actual[i] - reference[i]));
    }
    return e;
}
int main(int argc, char** argv) {
    const std::string dir = argc > 1 ? argv[1] : "data";
    float x[TOKENS][DIM], w[WEIGHT_COUNT], expected[TOKENS][DIM], output[TOKENS][DIM];
    if (!load(dir + "/expected_ln1.txt", &x[0][0], INPUT_COUNT) ||
        !load(dir + "/weights.txt", w, WEIGHT_COUNT) ||
        !load(dir + "/expected_attention.txt", &expected[0][0], INPUT_COUNT)) return 2;

    attention_block(x, w, output);

    // Independent double-precision reference calculations, not a call to the HLS code.
    double Q[TOKENS][DIM] = {}, K[TOKENS][DIM] = {}, V[TOKENS][DIM] = {};
    double score[TOKENS][TOKENS] = {}, probs[TOKENS][TOKENS] = {};
    double ctx[TOKENS][DIM] = {}, projected[TOKENS][DIM] = {};
    for (int t = 0; t < TOKENS; ++t) {
        for (int j = 0; j < DIM; ++j) {
            for (int i = 0; i < DIM; ++i) {
                Q[t][j] += (double)x[t][i] * w[WQ + i * DIM + j];
                K[t][j] += (double)x[t][i] * w[WK + i * DIM + j];
                V[t][j] += (double)x[t][i] * w[WV + i * DIM + j];
            }
        }
    }
    for (int t = 0; t < TOKENS; ++t) {
        double mx = -std::numeric_limits<double>::infinity();
        for (int s = 0; s < TOKENS; ++s) {
            for (int i = 0; i < DIM; ++i) score[t][s] += Q[t][i] * K[s][i];
            score[t][s] /= std::sqrt((double)DIM);
            mx = std::max(mx, score[t][s]);
        }
        double denom = 0;
        for (int s = 0; s < TOKENS; ++s) {
            probs[t][s] = std::exp(score[t][s] - mx);
            denom += probs[t][s];
        }
        for (int s = 0; s < TOKENS; ++s) probs[t][s] /= denom;
        for (int i = 0; i < DIM; ++i) {
            for (int s = 0; s < TOKENS; ++s) ctx[t][i] += probs[t][s] * V[s][i];
        }
        for (int j = 0; j < DIM; ++j) {
            for (int i = 0; i < DIM; ++i)
                projected[t][j] += ctx[t][i] * w[WO + i * DIM + j];
        }
    }
    const double tol = 2e-5;
    bool passed = true;
    std::cout << std::scientific << std::setprecision(9);
    struct Stage { const char* name; const float* actual; const double* reference; int n; };
    const Stage stages[] = {
        {"Q projection", &verify_q[0][0], &Q[0][0], INPUT_COUNT},
        {"K projection", &verify_k[0][0], &K[0][0], INPUT_COUNT},
        {"V projection", &verify_v[0][0], &V[0][0], INPUT_COUNT},
        {"Scaled QK^T scores", &verify_scores[0][0], &score[0][0], TOKENS * TOKENS},
        {"Stable Softmax", &verify_probs[0][0], &probs[0][0], TOKENS * TOKENS},
        {"Attention weighted sum", &verify_context[0][0], &ctx[0][0], INPUT_COUNT},
        {"Output projection", &output[0][0], &projected[0][0], INPUT_COUNT}
    };
    std::cout << "FP32 ATTENTION VERIFICATION (8 tokens x 16 features)\n";
    for (const auto& s : stages) {
        const double err = max_error(s.actual, s.reference, s.n);
        const bool ok = err <= tol;
        passed &= ok;
        std::cout << (ok ? "PASS" : "FAIL") << " | " << s.name << " | max_abs_error=" << err << "\n";
    }
    double row_error = 0, range_error = 0;
    for (int t = 0; t < TOKENS; ++t) {
        double sum = 0;
        for (int s = 0; s < TOKENS; ++s) {
            sum += verify_probs[t][s];
            range_error = std::max(range_error, std::max(0.0, -(double)verify_probs[t][s]));
            range_error = std::max(range_error, std::max(0.0, (double)verify_probs[t][s] - 1.0));
        }
        row_error = std::max(row_error, std::abs(sum - 1.0));
    }
    bool softmax_ok = row_error < 1e-5 && range_error == 0;
    passed &= softmax_ok;
    std::cout << (softmax_ok ? "PASS" : "FAIL") << " | Softmax sum-to-one and [0,1] | max_row_sum_error=" << row_error << "\n";
    const double file_error = max_error_float(&output[0][0], &expected[0][0], INPUT_COUNT);
    const bool file_ok = file_error <= tol;
    passed &= file_ok;
    std::cout << (file_ok ? "PASS" : "FAIL") << " | Uploaded expected_attention.txt | max_abs_error=" << file_error << "\n";
    std::cout << "OVERALL: " << (passed ? "PASS" : "FAIL") << "\n";
    return passed ? 0 : 1;
}
