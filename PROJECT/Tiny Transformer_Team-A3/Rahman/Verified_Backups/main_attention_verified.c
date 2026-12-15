#include "xil_io.h"
#include "xil_types.h"
#include "xattention_top_hw.h"
#include "attention_test_data.h"

#define ATTENTION_BASE  0x00010000U
#define INPUT_ADDR      0xC0000000U
#define WEIGHTS_ADDR    0xC0000200U
#define OUTPUT_ADDR     0xC0001200U

#define INPUT_COUNT     128U
#define WEIGHT_COUNT    1024U
#define OUTPUT_COUNT    128U

#define TIMEOUT_LIMIT   10000000U
#define TOLERANCE       0.0001f

#define CTRL_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_AP_CTRL

#define INPUT_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA

#define WEIGHTS_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA

#define OUTPUT_OFFSET \
    XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA

/* Debug and verification variables */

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

/* Convert FP32 to raw 32-bit representation */

static u32 float_to_u32(float value)
{
    union {
        float f;
        u32 u;
    } converter;

    converter.f = value;
    return converter.u;
}

/* Convert raw 32-bit representation to FP32 */

static float u32_to_float(u32 value)
{
    union {
        float f;
        u32 u;
    } converter;

    converter.u = value;
    return converter.f;
}

int main(void)
{
    u32 i;
    u32 raw;

    float actual;
    float expected;
    float error;

    /* Stage 1: Load input into shared BRAM */

    test_stage = 1;

    for (i = 0; i < INPUT_COUNT; i++) {
        Xil_Out32(
            INPUT_ADDR + i * 4U,
            float_to_u32(test_input[i])
        );
    }

    input_load_pass = 1;

    for (i = 0; i < INPUT_COUNT; i++) {
        if (Xil_In32(INPUT_ADDR + i * 4U)
            != float_to_u32(test_input[i])) {
            input_load_pass = 0;
        }
    }

    /* Stage 2: Load attention weights */

    test_stage = 2;

    for (i = 0; i < WEIGHT_COUNT; i++) {
        Xil_Out32(
            WEIGHTS_ADDR + i * 4U,
            float_to_u32(test_weights[i])
        );
    }

    weights_load_pass = 1;

    for (i = 0; i < WEIGHT_COUNT; i++) {
        if (Xil_In32(WEIGHTS_ADDR + i * 4U)
            != float_to_u32(test_weights[i])) {
            weights_load_pass = 0;
        }
    }

    /* Initialize output memory with NaN pattern */

    for (i = 0; i < OUTPUT_COUNT; i++) {
        Xil_Out32(
            OUTPUT_ADDR + i * 4U,
            0x7FC00000U
        );
    }

    /* Stage 3: Configure accelerator pointers */

    test_stage = 3;

    Xil_Out32(ATTENTION_BASE + INPUT_OFFSET,
              INPUT_ADDR);

    Xil_Out32(ATTENTION_BASE + INPUT_OFFSET + 4U,
              0U);

    Xil_Out32(ATTENTION_BASE + WEIGHTS_OFFSET,
              WEIGHTS_ADDR);

    Xil_Out32(ATTENTION_BASE + WEIGHTS_OFFSET + 4U,
              0U);

    Xil_Out32(ATTENTION_BASE + OUTPUT_OFFSET,
              OUTPUT_ADDR);

    Xil_Out32(ATTENTION_BASE + OUTPUT_OFFSET + 4U,
              0U);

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

    /* Do not start if memory verification failed */

    if (!input_load_pass ||
        !weights_load_pass ||
        !pointer_pass) {

        while (1) {}
    }

    /* Stage 4: Check idle state and start */

    test_stage = 4;

    attention_status =
        Xil_In32(ATTENTION_BASE + CTRL_OFFSET);

    if (!(attention_status & 0x04U)) {
        while (1) {}
    }

    Xil_Out32(
        ATTENTION_BASE + CTRL_OFFSET,
        0x01U
    );

    /* Stage 5: Wait for hardware completion */

    test_stage = 5;

    for (poll_count = 0;
         poll_count < TIMEOUT_LIMIT;
         poll_count++) {

        attention_status =
            Xil_In32(ATTENTION_BASE + CTRL_OFFSET);

        if (attention_status & 0x02U) {
            attention_done = 1;
            break;
        }
    }

    if (!attention_done) {
        timeout_error = 1;

        while (1) {}
    }

    /* Stage 6: Read and verify FPGA output */

    test_stage = 6;

    for (i = 0; i < OUTPUT_COUNT; i++) {

        raw = Xil_In32(OUTPUT_ADDR + i * 4U);

        actual = u32_to_float(raw);

        actual_output[i] = actual;

        /* Reject NaN and infinity */

        if ((raw & 0x7F800000U)
                == 0x7F800000U) {
            failed_count++;
            continue;
        }

        expected = expected_output[i];

        error = actual - expected;

        if (error < 0.0f) {
            error = -error;
        }

        if (error > max_abs_error) {
            max_abs_error = error;
        }

        if (error > TOLERANCE) {
            failed_count++;
        }
    }

    /* Stage 7: Final result */

    if (failed_count == 0 &&
        attention_done &&
        !timeout_error &&
        input_load_pass &&
        weights_load_pass &&
        pointer_pass) {

        hardware_pass = 1;
    }

    test_stage = 7;

    while (1) {
    }

    return 0;
}
