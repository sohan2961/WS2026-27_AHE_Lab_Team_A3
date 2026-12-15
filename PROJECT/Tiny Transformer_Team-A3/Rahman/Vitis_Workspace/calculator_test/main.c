
#include "xil_types.h"
#include "xil_io.h"
#include "xuartlite_l.h"
#include "sleep.h"

#define GPIO_INPUT_BASE   0x41200000U
#define GPIO_OUTPUT_BASE  0x41210000U
#define UART_BASE         0x40600000U

#define GPIO_DATA_OFFSET   0x00U
#define GPIO_TRI_OFFSET    0x04U
#define GPIO2_DATA_OFFSET  0x08U
#define GPIO2_TRI_OFFSET   0x0CU

volatile u32 input_a = 0;
volatile u32 input_b = 0;
volatile u32 result = 0;
volatile u32 selected_mode = 0;
volatile u32 calculation_count = 0;

static void uart_print(const char *text)
{
    while (*text != '\0')
    {
        XUartLite_SendByte(UART_BASE, (u8)*text);
        text++;
    }
}

static void uart_print_uint(u32 value)
{
    char buffer[10];
    u32 index = 0;

    do
    {
        buffer[index++] = '0' + (value % 10U);
        value /= 10U;
    }
    while (value != 0U);

    while (index > 0U)
    {
        XUartLite_SendByte(
            UART_BASE, (u8)buffer[--index]);
    }
}

static u32 read_button(void)
{
    return Xil_In32(
        GPIO_INPUT_BASE + GPIO2_DATA_OFFSET) & 1U;
}

static void display_result(u32 value)
{
    Xil_Out32(
        GPIO_OUTPUT_BASE + GPIO_DATA_OFFSET,
        value & 0xFFU);
}

static void print_result(void)
{
    uart_print("\r\n============================\r\n");

    uart_print("Input A = ");
    uart_print_uint(input_a);

    uart_print("\r\nInput B = ");
    uart_print_uint(input_b);

    uart_print("\r\nSelected mode = ");

    if (selected_mode == 0U)
        uart_print("CPU");
    else
        uart_print("FPGA");

    uart_print("\r\nExecution = Basic addition test");

    uart_print("\r\nResult = ");
    uart_print_uint(result);

    uart_print("\r\nCalculation count = ");
    uart_print_uint(calculation_count);

    uart_print("\r\n============================\r\n");
}

int main(void)
{
    u32 switches;
    u32 switches_check;

    /* Configure switch inputs */
    Xil_Out32(
        GPIO_INPUT_BASE + GPIO_TRI_OFFSET,
        0xFFFFU);

    /* Configure button input */
    Xil_Out32(
        GPIO_INPUT_BASE + GPIO2_TRI_OFFSET,
        0x01U);

    /* Configure display output */
    Xil_Out32(
        GPIO_OUTPUT_BASE + GPIO_TRI_OFFSET,
        0x00U);

    display_result(0U);

    uart_print("\r\n");
    uart_print("TEAM A3 - TINY TRANSFORMER\r\n");
    uart_print("Nexys A7-100T Calculator Test\r\n");
    uart_print("Input range: 0 to 127\r\n");
    uart_print("Maximum result: 254\r\n");
    uart_print("Transformer inference not enabled.\r\n");
    uart_print("Set switches and press BTNC.\r\n");

    while (1)
    {
        if (read_button() == 1U)
        {
            /* Button debounce: 20 ms */
            usleep(20000U);

            if (read_button() == 1U)
            {
                /* Check stable switch values */
                do
                {
                    switches = Xil_In32(
                        GPIO_INPUT_BASE +
                        GPIO_DATA_OFFSET) & 0xFFFFU;

                    usleep(1000U);

                    switches_check = Xil_In32(
                        GPIO_INPUT_BASE +
                        GPIO_DATA_OFFSET) & 0xFFFFU;
                }
                while (switches != switches_check);

                /* SW0-SW6: Input B */
                input_b = switches & 0x7FU;

                /* SW7-SW13: Input A */
                input_a = (switches >> 7U) & 0x7FU;

                /* SW14: Mode selection */
                selected_mode =
                    (switches >> 14U) & 1U;

                /* Temporary arithmetic test */
                result = input_a + input_b;

                calculation_count++;

                display_result(result);
                print_result();

                /* Wait for stable button release */
                do
                {
                    while (read_button() == 1U)
                    {
                        usleep(1000U);
                    }

                    usleep(20000U);
                }
                while (read_button() == 1U);
            }
        }

        usleep(1000U);
    }

    return 0;
}
