
#include "xil_types.h"
#include "xuartlite_l.h"
#include "xparameters.h"
#include "arithmetic_inference.h"

#define UART_BASE XPAR_AXI_UARTLITE_0_BASEADDR

volatile unsigned int test_completed = 0;
volatile unsigned int correct_predictions = 0;
volatile unsigned int incorrect_predictions = 0;
volatile unsigned int verification_failed = 0;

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
    while (value != 0);

    while (index > 0)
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
    uart_print("MICROBLAZE CPU INFERENCE TEST\r\n");
    uart_print("============================\r\n");

    for (unsigned int i = 0; i < 8; i++)
    {
        unsigned int a = cases[i][0];
        unsigned int b = cases[i][1];
        unsigned int reference = cases[i][2];
        unsigned int prediction = 0;

        int status = arithmetic_inference(
            a,
            b,
            core_output,
            logits,
            &prediction
        );

        if (status != 0)
        {
            verification_failed++;
            uart_print("Inference execution failed\r\n");
            continue;
        }

        unsigned int expected = a + b;

        uart_print("\r\nA = ");
        uart_uint(a);

        uart_print(", B = ");
        uart_uint(b);

        uart_print("\r\nExpected = ");
        uart_uint(expected);

        uart_print("\r\nPrediction = ");
        uart_uint(prediction);

        uart_print("\r\nArithmetic accuracy: ");

        if (prediction == expected)
        {
            correct_predictions++;
            uart_print("CORRECT");
        }
        else
        {
            incorrect_predictions++;
            uart_print("INCORRECT");
        }

        uart_print("\r\nModel reference: ");

        if (prediction == reference)
        {
            uart_print("PASS\r\n");
        }
        else
        {
            verification_failed++;
            uart_print("FAIL\r\n");
        }

        uart_print("----------------------------\r\n");
    }

    uart_print("\r\nCorrect predictions: ");
    uart_uint(correct_predictions);

    uart_print("\r\nIncorrect predictions: ");
    uart_uint(incorrect_predictions);

    uart_print("\r\nReference failures: ");
    uart_uint(verification_failed);

    if (verification_failed == 0)
    {
        uart_print("\r\nCPU MODEL VERIFICATION: PASS");
    }
    else
    {
        uart_print("\r\nCPU MODEL VERIFICATION: FAIL");
    }

    uart_print("\r\nTEST COMPLETED\r\n");

    test_completed = 1;

    while (1)
    {
        // Keep results available for debugger.
    }

    return 0;
}
