
#include "xil_types.h"
#include "xuartlite_l.h"
#include "xparameters.h"

#include "arithmetic_inference.h"
#include "attention_fpga.h"

#define UART_BASE XPAR_AXI_UARTLITE_0_BASEADDR

volatile unsigned int test_completed = 0;

volatile unsigned int cpu_reference_failures = 0;
volatile unsigned int fpga_reference_failures = 0;

volatile unsigned int cpu_correct = 0;
volatile unsigned int fpga_correct = 0;

volatile unsigned int hardware_failures = 0;

static float core_output[128];
static float logits[8];

static void uart_print(const char *text)
{
    while (*text)
    {
        XUartLite_SendByte(
            UART_BASE, (u8)*text++);
    }
}

static void uart_uint(unsigned int value)
{
    char buffer[10];
    unsigned int index = 0;

    do
    {
        buffer[index++] = '0' + value % 10U;
        value /= 10U;
    }
    while (value != 0U);

    while (index > 0U)
    {
        XUartLite_SendByte(
            UART_BASE, (u8)buffer[--index]);
    }
}

int main()
{
    const unsigned int cases[8][3] = {
        {0,   0,   0},
        {1,   1,   2},
        {10,  20,  30},
        {47,  25,  72},
        {63,  64,  127},
        {100, 27,  127},
        {127, 127, 254},
        {15,  15,  62}
    };

    uart_print("\r\nTEAM A3 - TINY TRANSFORMER\r\n");
    uart_print("CPU VS FPGA VERIFICATION\r\n");
    uart_print("============================\r\n");

    // Test both execution modes
    for (unsigned int mode = 0; mode < 2; ++mode)
    {
        transformer_set_mode(mode);

        uart_print("\r\nMODE: ");

        if (mode == 0)
            uart_print("CPU ONLY\r\n");
        else
            uart_print("FPGA HYBRID\r\n");

        for (unsigned int i = 0; i < 8; ++i)
        {
            unsigned int a = cases[i][0];
            unsigned int b = cases[i][1];
            unsigned int reference = cases[i][2];
            unsigned int prediction = 0;

            uart_print("\r\nA = ");
            uart_uint(a);

            uart_print(", B = ");
            uart_uint(b);

            int status = arithmetic_inference(
                a,
                b,
                core_output,
                logits,
                &prediction
            );

            // Reject invalid hardware inference
            if (transformer_get_status() != 0)
            {
                hardware_failures++;
                fpga_reference_failures++;

                uart_print("\r\nFPGA ERROR: ");

                if (transformer_get_status() == -1)
                    uart_print("NOT IDLE\r\n");
                else
                    uart_print("TIMEOUT\r\n");

                continue;
            }

            if (status != 0)
            {
                if (mode == 0)
                    cpu_reference_failures++;
                else
                    fpga_reference_failures++;

                uart_print("\r\nINFERENCE ERROR\r\n");
                continue;
            }

            unsigned int expected = a + b;

            uart_print("\r\nPrediction = ");
            uart_uint(prediction);

            uart_print("\r\nExpected = ");
            uart_uint(expected);

            uart_print("\r\nModel reference = ");
            uart_uint(reference);

            if (prediction == expected)
            {
                if (mode == 0)
                    cpu_correct++;
                else
                    fpga_correct++;

                uart_print("\r\nArithmetic: CORRECT");
            }
            else
            {
                uart_print("\r\nArithmetic: INCORRECT");
            }

            if (prediction == reference)
            {
                uart_print("\r\nReference: PASS\r\n");
            }
            else
            {
                if (mode == 0)
                    cpu_reference_failures++;
                else
                    fpga_reference_failures++;

                uart_print("\r\nReference: FAIL\r\n");
            }
        }
    }

    uart_print("\r\n============================\r\n");
    uart_print("FINAL VERIFICATION SUMMARY\r\n");

    uart_print("CPU correct: ");
    uart_uint(cpu_correct);

    uart_print("/8\r\nFPGA correct: ");
    uart_uint(fpga_correct);

    uart_print("/8\r\nCPU reference failures: ");
    uart_uint(cpu_reference_failures);

    uart_print("\r\nFPGA reference failures: ");
    uart_uint(fpga_reference_failures);

    uart_print("\r\nHardware failures: ");
    uart_uint(hardware_failures);

    if (cpu_reference_failures == 0 &&
        fpga_reference_failures == 0 &&
        hardware_failures == 0)
    {
        uart_print("\r\nOVERALL VERIFICATION: PASS");
    }
    else
    {
        uart_print("\r\nOVERALL VERIFICATION: FAIL");
    }

    uart_print("\r\nTEST COMPLETED\r\n");

    test_completed = 1;

    while (1)
    {
        // Keep debugger variables accessible.
    }

    return 0;
}
