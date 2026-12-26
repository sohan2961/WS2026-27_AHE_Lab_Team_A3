#include "xil_io.h"
#include "xil_types.h"
#include "xtmrctr_l.h"
#include "xparameters.h"
#include "attention_test_data.h"
#include <math.h>

/* ===================================================
 * TEAM A3 - TINY TRANSFORMER
 * MicroBlaze CPU Attention Benchmark
 * Nexys A7-100T - 100 MHz - FP32
 * =================================================== */

/* Transformer configuration */

#define TOKENS       8
#define DIM          16
#define INPUT_COUNT  128
#define OUTPUT_COUNT 128
#define WEIGHT_COUNT 1024

/* Attention weight offsets */

#define WQ 0
#define WK 256
#define WV 512
#define WO 768

/* AXI Timer configuration */

#define TIMER_BASE XPAR_AXI_TIMER_0_BASEADDR
#define TIMER_FREQ XPAR_AXI_TIMER_0_CLOCK_FREQUENCY
#define TIMER_ID   0U

/* Previously measured FPGA performance */

#define FPGA_LATENCY_US 56.38f
#define FPGA_CYCLES     5638U

#define TOLERANCE       0.0001f

/* ===================================================
 * Debug and benchmark variables
 * =================================================== */

volatile u32 timer_start = 0;
volatile u32 timer_end = 0;

volatile u32 cpu_cycles = 0;

volatile float cpu_latency_us = 0.0f;
volatile float cpu_latency_ms = 0.0f;
volatile float cpu_inferences_per_sec = 0.0f;

volatile float cpu_max_abs_error = 0.0f;
volatile u32 cpu_failed_count = 0;

volatile u32 cpu_pass = 0;
volatile u32 benchmark_pass = 0;
volatile u32 test_stage = 0;

volatile float fpga_latency_reference_us =
    FPGA_LATENCY_US;

volatile float fpga_speedup = 0.0f;

volatile float latency_reduction_percent = 0.0f;

volatile float actual_output[OUTPUT_COUNT];

/* Static buffers to protect limited stack memory */

static float x[TOKENS][DIM];
static float y[TOKENS][DIM];

static float q[TOKENS][DIM];
static float k[TOKENS][DIM];
static float v[TOKENS][DIM];

static float probability[TOKENS][TOKENS];
static float context[TOKENS][DIM];

/* ===================================================
 * Initialize and start AXI Timer
 * =================================================== */

static void timer_initialize(void)
{
    XTmrCtr_SetControlStatusReg(
        TIMER_BASE, TIMER_ID, 0U
    );

    XTmrCtr_SetLoadReg(
        TIMER_BASE, TIMER_ID, 0U
    );

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        XTC_CSR_LOAD_MASK
    );

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE, TIMER_ID, 0U
    );

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        XTC_CSR_ENABLE_TMR_MASK
    );
}

/* ===================================================
 * Check for NaN and infinity
 * =================================================== */

static u32 float_to_u32(float value)
{
    union {
        float f;
        u32 u;
    } converter;

    converter.f = value;

    return converter.u;
}

static int is_valid_float(float value)
{
    u32 raw = float_to_u32(value);

    return ((raw & 0x7F800000U)
            != 0x7F800000U);
}

/* ===================================================
 * Q / K / V PROJECTIONS
 *
 * Adapted from verified resource-limited V2 source.
 * Executed entirely by MicroBlaze software.
 * =================================================== */

static void project_qkv_limited(
    const float input[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    float q_out[TOKENS][DIM],
    float k_out[TOKENS][DIM],
    float v_out[TOKENS][DIM])
{
    int projection;
    int offset;
    int t;
    int j;
    int i;

    for (projection = 0;
         projection < 3;
         projection++) {

        offset = (projection == 0) ? WQ :
                 (projection == 1) ? WK : WV;

        for (t = 0; t < TOKENS; t++) {

            for (j = 0; j < DIM; j++) {

                float sum = 0.0f;

                for (i = 0; i < DIM; i++) {

                    sum += input[t][i] *
                        weights[offset + i * DIM + j];
                }

                if (projection == 0) {

                    q_out[t][j] = sum;

                } else if (projection == 1) {

                    k_out[t][j] = sum;

                } else {

                    v_out[t][j] = sum;
                }
            }
        }
    }
}

/* ===================================================
 * OUTPUT PROJECTION
 * =================================================== */

static void project_output_limited(
    const float ctx[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    float output[TOKENS][DIM])
{
    int t;
    int j;
    int i;

    for (t = 0; t < TOKENS; t++) {

        for (j = 0; j < DIM; j++) {

            float sum = 0.0f;

            for (i = 0; i < DIM; i++) {

                sum += ctx[t][i] *
                    weights[WO + i * DIM + j];
            }

            output[t][j] = sum;
        }
    }
}

/* ===================================================
 * COMPLETE CPU ATTENTION ALGORITHM
 * =================================================== */

static void attention_cpu(
    const float input[TOKENS][DIM],
    const float weights[WEIGHT_COUNT],
    float output[TOKENS][DIM])
{
    int t;
    int s;
    int i;

    /* Stage A: Q/K/V projections */

    project_qkv_limited(
        input,
        weights,
        q,
        k,
        v
    );

    /* Stage B: Scaled dot-product attention */

    for (t = 0; t < TOKENS; t++) {

        float score[TOKENS];
        float max_score = -1.0e30f;

        for (s = 0; s < TOKENS; s++) {

            float dot = 0.0f;

            for (i = 0; i < DIM; i++) {

                dot += q[t][i] * k[s][i];
            }

            /* Scale = 1 / sqrt(16) = 0.25 */

            score[s] = dot * 0.25f;

            if (score[s] > max_score) {

                max_score = score[s];
            }
        }

        /* Stage C: Stable Softmax */

        float denominator = 0.0f;

        for (s = 0; s < TOKENS; s++) {

            float e = expf(
                score[s] - max_score
            );

            probability[t][s] = e;

            denominator += e;
        }

        for (s = 0; s < TOKENS; s++) {

            probability[t][s] /= denominator;
        }
    }

    /* Stage D: Attention-weighted context */

    for (t = 0; t < TOKENS; t++) {

        for (i = 0; i < DIM; i++) {

            float sum = 0.0f;

            for (s = 0; s < TOKENS; s++) {

                sum += probability[t][s] *
                       v[s][i];
            }

            context[t][i] = sum;
        }
    }

    /* Stage E: Output projection */

    project_output_limited(
        context,
        weights,
        output
    );
}

/* ===================================================
 * MAIN PROGRAM
 * =================================================== */

int main(void)
{
    int t;
    int i;
    int index;

    float actual;
    float expected;
    float error;

    /* =================================================
     * STAGE 1 - Prepare identical reference input
     * ================================================= */

    test_stage = 1;

    for (t = 0; t < TOKENS; t++) {

        for (i = 0; i < DIM; i++) {

            index = t * DIM + i;

            x[t][i] = test_input[index];

            y[t][i] = 0.0f;
        }
    }

    /* =================================================
     * STAGE 2 - Initialize timer
     * ================================================= */

    test_stage = 2;

    timer_initialize();

    test_stage = 3;

    /* ================================================
     * START CPU BENCHMARK
     * ================================================ */

    timer_start = XTmrCtr_GetTimerCounterReg(
        TIMER_BASE,
        TIMER_ID
    );

    /* Execute complete attention on MicroBlaze */

    attention_cpu(
        x,
        test_weights,
        y
    );

    /* ================================================
     * END CPU BENCHMARK
     * ================================================ */

    timer_end = XTmrCtr_GetTimerCounterReg(
        TIMER_BASE,
        TIMER_ID
    );

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        0U
    );

    /* =================================================
     * STAGE 4 - Calculate CPU performance
     * ================================================= */

    test_stage = 4;

    cpu_cycles = timer_end - timer_start;

    cpu_latency_us =
        ((float)cpu_cycles * 1000000.0f)
        / (float)TIMER_FREQ;

    cpu_latency_ms =
        cpu_latency_us / 1000.0f;

    if (cpu_latency_us > 0.0f) {

        cpu_inferences_per_sec =
            1000000.0f / cpu_latency_us;
    }

    /* =================================================
     * STAGE 5 - Numerical accuracy verification
     * ================================================= */

    test_stage = 5;

    for (t = 0; t < TOKENS; t++) {

        for (i = 0; i < DIM; i++) {

            index = t * DIM + i;

            actual = y[t][i];

            expected = expected_output[index];

            actual_output[index] = actual;

            /* Reject NaN and infinity */

            if (!is_valid_float(actual) ||
                !is_valid_float(expected)) {

                cpu_failed_count++;

                continue;
            }

            /* Absolute numerical error */

            error = actual - expected;

            if (error < 0.0f) {

                error = -error;
            }

            if (error > cpu_max_abs_error) {

                cpu_max_abs_error = error;
            }

            if (error > TOLERANCE) {

                cpu_failed_count++;
            }
        }
    }

    /* =================================================
     * STAGE 6 - CPU verification result
     * ================================================= */

    test_stage = 6;

    if (cpu_failed_count == 0 &&
        cpu_cycles > 0U) {

        cpu_pass = 1U;
    }

    /* =================================================
     * STAGE 7 - CPU vs FPGA comparison
     * ================================================= */

    if (cpu_pass && cpu_latency_us > 0.0f) {

        fpga_speedup =
            (float)cpu_cycles / (float)FPGA_CYCLES;

        latency_reduction_percent =
            (1.0f -
            (FPGA_LATENCY_US / cpu_latency_us))
            * 100.0f;

        benchmark_pass = 1U;
    }

    test_stage = 7;

    /* =================================================
     * FINAL BREAKPOINT
     * Inspect results in Vitis WATCH
     * ================================================= */

    while (1) {
    }

    return 0;
}
