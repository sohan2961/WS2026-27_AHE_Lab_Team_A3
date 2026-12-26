
#include "xil_io.h"
#include "xil_types.h"
#include "xattention_top_hw.h"

#define ATTENTION_BASE  0x00010000U

#define INPUT_ADDR      0xC0000000U
#define WEIGHTS_ADDR    0xC0000200U
#define OUTPUT_ADDR     0xC0001200U

#define INPUT_OFFSET    XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA
#define WEIGHTS_OFFSET  XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA
#define OUTPUT_OFFSET   XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA

volatile u32 input_low = 0;
volatile u32 input_high = 0;

volatile u32 weights_low = 0;
volatile u32 weights_high = 0;

volatile u32 output_low = 0;
volatile u32 output_high = 0;

volatile u32 pointer_pass = 0;

int main(void)
{
    /* Configure input pointer */
    Xil_Out32(ATTENTION_BASE + INPUT_OFFSET,
              INPUT_ADDR);

    Xil_Out32(ATTENTION_BASE + INPUT_OFFSET + 4U,
              0U);

    /* Configure weights pointer */
    Xil_Out32(ATTENTION_BASE + WEIGHTS_OFFSET,
              WEIGHTS_ADDR);

    Xil_Out32(ATTENTION_BASE + WEIGHTS_OFFSET + 4U,
              0U);

    /* Configure output pointer */
    Xil_Out32(ATTENTION_BASE + OUTPUT_OFFSET,
              OUTPUT_ADDR);

    Xil_Out32(ATTENTION_BASE + OUTPUT_OFFSET + 4U,
              0U);

    /* Read back input pointer */
    input_low = Xil_In32(
        ATTENTION_BASE + INPUT_OFFSET);

    input_high = Xil_In32(
        ATTENTION_BASE + INPUT_OFFSET + 4U);

    /* Read back weights pointer */
    weights_low = Xil_In32(
        ATTENTION_BASE + WEIGHTS_OFFSET);

    weights_high = Xil_In32(
        ATTENTION_BASE + WEIGHTS_OFFSET + 4U);

    /* Read back output pointer */
    output_low = Xil_In32(
        ATTENTION_BASE + OUTPUT_OFFSET);

    output_high = Xil_In32(
        ATTENTION_BASE + OUTPUT_OFFSET + 4U);

    /* Verify all pointer registers */
    if ((input_low == INPUT_ADDR) &&
        (input_high == 0U) &&
        (weights_low == WEIGHTS_ADDR) &&
        (weights_high == 0U) &&
        (output_low == OUTPUT_ADDR) &&
        (output_high == 0U))
    {
        pointer_pass = 1U;
    }
    else
    {
        pointer_pass = 0U;
    }

    /* Inspect results in debugger */
    while (1)
    {
    }

    return 0;
}
