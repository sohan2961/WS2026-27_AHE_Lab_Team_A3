#include "xil_io.h"
#include "xil_types.h"
#include "xattention_top_hw.h"
#include "attention_test_data.h"
#include "xtmrctr_l.h"
#include "xparameters.h"

/* ===================================================
 * TEAM A3 - TINY TRANSFORMER
 * FPGA Attention Performance Benchmark
 * Nexys A7-100T - MicroBlaze - 100 MHz
 * =================================================== */

/* Hardware addresses */

#define ATTENTION_BASE  0x00010000U
#define INPUT_ADDR      0xC0000000U
#define WEIGHTS_ADDR    0xC0000200U
#define OUTPUT_ADDR     0xC0001200U

/* AXI Timer configuration */

#define TIMER_BASE XPAR_AXI_TIMER_0_BASEADDR
#define TIMER_ID   0U
#define TIMER_FREQ XPAR_AXI_TIMER_0_CLOCK_FREQUENCY

/* Transformer dimensions */

#define INPUT_COUNT     128U
#define WEIGHT_COUNT    1024U
#define OUTPUT_COUNT    128U

#define TIMEOUT_LIMIT   10000000U
#define TOLERANCE       0.0001f

/* Attention AXI-Lite register offsets */

#define CTRL_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_AP_CTRL

#define INPUT_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA

#define WEIGHTS_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA

#define OUTPUT_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA

/* ===================================================
 * Hardware verification variables
 * =================================================== */

volatile u32 input_load_pass = 0;
volatile u32 weights_load_pass = 0;
volatile u32 pointer_pass = 0;

volatile u32 attention_status = 0;
volatile u32 attention_done = 0;
volatile u32 timeout_error = 0;

volatile u32 failed_count = 0;
volatile u32 hardware_pass = 0;
volatile u32 poll_count = 0;
volatile u32 test_stage = 0;

volatile float max_abs_error = 0.0f;

volatile float actual_output[OUTPUT_COUNT];

/* ===================================================
 * Performance benchmarking variables
 * =================================================== */

volatile u32 timer_start = 0;
volatile u32 timer_end = 0;

volatile u32 fpga_cycles = 0;

volatile float fpga_latency_us = 0.0f;
volatile float fpga_latency_ms = 0.0f;
volatile float fpga_inferences_per_sec = 0.0f;

volatile u32 benchmark_pass = 0;

/* ===================================================
 * Convert FP32 into raw 32-bit representation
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

/* ===================================================
 * Convert raw 32-bit representation into FP32
 * =================================================== */

static float u32_to_float(u32 value)
{
    union {
        float f;
        u32 u;
    } converter;

    converter.u = value;

    return converter.f;
}

/* ===================================================
 * Initialize and start AXI Timer
 * =================================================== */

static void timer_initialize(void)
{
    /* Stop timer */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        0U
    );

    /* Set initial counter value to zero */

    XTmrCtr_SetLoadReg(
        TIMER_BASE,
        TIMER_ID,
        0U
    );

    /* Load initial counter value */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        XTC_CSR_LOAD_MASK
    );

    /* Clear load operation */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        0U
    );

    /* Enable upward counting */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        XTC_CSR_ENABLE_TMR_MASK
    );
}

/* ===================================================
 * MAIN PROGRAM
 * =================================================== */

int main(void)
{
    u32 i;
    u32 raw;

    float actual;
    float expected;
    float error;

    /* =================================================
     * STAGE 1 - Load input into shared BRAM
     * ================================================= */

    test_stage = 1;

    for (i = 0; i < INPUT_COUNT; i++) {

        Xil_Out32(
            INPUT_ADDR + i * 4U,
            float_to_u32(test_input[i])
        );
    }

    /* Verify input memory */

    input_load_pass = 1;

    for (i = 0; i < INPUT_COUNT; i++) {

        if (Xil_In32(INPUT_ADDR + i * 4U)
            != float_to_u32(test_input[i])) {

            input_load_pass = 0;
        }
    }

    /* =================================================
     * STAGE 2 - Load attention weights
     * ================================================= */

    test_stage = 2;

    for (i = 0; i < WEIGHT_COUNT; i++) {

        Xil_Out32(
            WEIGHTS_ADDR + i * 4U,
            float_to_u32(test_weights[i])
        );
    }

    /* Verify weights memory */

    weights_load_pass = 1;

    for (i = 0; i < WEIGHT_COUNT; i++) {

        if (Xil_In32(WEIGHTS_ADDR + i * 4U)
            != float_to_u32(test_weights[i])) {

            weights_load_pass = 0;
        }
    }

    /* Initialize output BRAM with NaN pattern */

    for (i = 0; i < OUTPUT_COUNT; i++) {

        Xil_Out32(
            OUTPUT_ADDR + i * 4U,
            0x7FC00000U
        );
    }

    /* =================================================
     * STAGE 3 - Configure accelerator pointers
     * ================================================= */

    test_stage = 3;

    /* Input pointer - lower 32 bits */

    Xil_Out32(
        ATTENTION_BASE + INPUT_OFFSET,
        INPUT_ADDR
    );

    /* Input pointer - upper 32 bits */

    Xil_Out32(
        ATTENTION_BASE + INPUT_OFFSET + 4U,
        0U
    );

    /* Weights pointer - lower 32 bits */

    Xil_Out32(
        ATTENTION_BASE + WEIGHTS_OFFSET,
        WEIGHTS_ADDR
    );

    /* Weights pointer - upper 32 bits */

    Xil_Out32(
        ATTENTION_BASE + WEIGHTS_OFFSET + 4U,
        0U
    );

    /* Output pointer - lower 32 bits */

    Xil_Out32(
        ATTENTION_BASE + OUTPUT_OFFSET,
        OUTPUT_ADDR
    );

    /* Output pointer - upper 32 bits */

    Xil_Out32(
        ATTENTION_BASE + OUTPUT_OFFSET + 4U,
        0U
    );

    /* Verify all pointer registers */

    if (
        Xil_In32(ATTENTION_BASE + INPUT_OFFSET)
            == INPUT_ADDR &&

        Xil_In32(ATTENTION_BASE + INPUT_OFFSET + 4U)
            == 0U &&

        Xil_In32(ATTENTION_BASE + WEIGHTS_OFFSET)
            == WEIGHTS_ADDR &&

        Xil_In32(ATTENTION_BASE + WEIGHTS_OFFSET + 4U)
            == 0U &&

        Xil_In32(ATTENTION_BASE + OUTPUT_OFFSET)
            == OUTPUT_ADDR &&

        Xil_In32(ATTENTION_BASE + OUTPUT_OFFSET + 4U)
            == 0U
    ) {

        pointer_pass = 1;
    }

    /* Stop if memory verification failed */

    if (!input_load_pass ||
        !weights_load_pass ||
        !pointer_pass) {

        while (1) {
        }
    }

    /* =================================================
     * STAGE 4 - Check accelerator and start timer
     * ================================================= */

    test_stage = 4;

    attention_status = Xil_In32(
        ATTENTION_BASE + CTRL_OFFSET
    );

    /* Check ap_idle - bit 2 */

    if (!(attention_status & 0x04U)) {

        while (1) {
        }
    }

    /* Initialize AXI Timer */

    timer_initialize();

    /* Prepare polling stage before timed interval */

    test_stage = 5;

    /* ================================================
     * START FPGA LATENCY MEASUREMENT
     * ================================================ */

    timer_start = XTmrCtr_GetTimerCounterReg(
        TIMER_BASE,
        TIMER_ID
    );

    /* Start attention accelerator - ap_start */

    Xil_Out32(
        ATTENTION_BASE + CTRL_OFFSET,
        0x01U
    );

    /* =================================================
     * STAGE 5 - Wait for FPGA completion
     * ================================================= */

    for (poll_count = 0;
         poll_count < TIMEOUT_LIMIT;
         poll_count++) {

        attention_status = Xil_In32(
            ATTENTION_BASE + CTRL_OFFSET
        );

        /* Check ap_done - bit 1 */

        if (attention_status & 0x02U) {

            /* Record completion time immediately */

            timer_end = XTmrCtr_GetTimerCounterReg(
                TIMER_BASE,
                TIMER_ID
            );

            attention_done = 1;

            break;
        }
    }

    /* ================================================
     * END FPGA LATENCY MEASUREMENT
     * ================================================ */

    /* Stop AXI Timer */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        0U
    );

    /* Check accelerator timeout */

    if (!attention_done) {

        timeout_error = 1;

        while (1) {
        }
    }

    /* =================================================
     * Calculate FPGA performance
     * ================================================= */

    fpga_cycles = timer_end - timer_start;

    /* Convert clock cycles to microseconds */

    fpga_latency_us =
        ((float)fpga_cycles * 1000000.0f)
        / (float)TIMER_FREQ;

    /* Convert microseconds to milliseconds */

    fpga_latency_ms =
        fpga_latency_us / 1000.0f;

    /* Calculate estimated sequential invocation rate */

    if (fpga_latency_us > 0.0f) {

        fpga_inferences_per_sec =
            1000000.0f / fpga_latency_us;
    }

    /* =================================================
     * STAGE 6 - Read and verify FPGA output
     * ================================================= */

    test_stage = 6;

    for (i = 0; i < OUTPUT_COUNT; i++) {

        raw = Xil_In32(
            OUTPUT_ADDR + i * 4U
        );

        actual = u32_to_float(raw);

        actual_output[i] = actual;

        /* Reject NaN and infinity */

        if ((raw & 0x7F800000U)
            == 0x7F800000U) {

            failed_count++;

            continue;
        }

        expected = expected_output[i];

        /* Reject invalid reference values */

        if ((float_to_u32(expected) & 0x7F800000U)
            == 0x7F800000U) {

            failed_count++;

            continue;
        }

        /* Calculate absolute numerical error */

        error = actual - expected;

        if (error < 0.0f) {

            error = -error;
        }

        /* Record maximum absolute error */

        if (error > max_abs_error) {

            max_abs_error = error;
        }

        /* Compare against tolerance */

        if (error > TOLERANCE) {

            failed_count++;
        }
    }

    /* =================================================
     * STAGE 7 - Final hardware verification
     * ================================================= */

    if (failed_count == 0 &&
        attention_done &&
        !timeout_error &&
        input_load_pass &&
        weights_load_pass &&
        pointer_pass) {

        hardware_pass = 1;
    }

    /* Final benchmark verification */

    if (hardware_pass &&
        attention_done &&
        fpga_cycles > 0U) {

        benchmark_pass = 1;
    }

    test_stage = 7;

    /* =================================================
     * FINAL BREAKPOINT
     * Inspect all results using Vitis WATCH
     * ================================================= */

    while (1) {
    }

    return 0;
}
