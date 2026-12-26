#include "xil_types.h"
#include "xuartlite_l.h"

#define UART_BASE 0x40600000U

volatile u32 uart_test_stage = 0;
volatile u32 uart_test_pass = 0;

static void uart_print(const char *text)
{
    while (*text != '\0')
    {
        XUartLite_SendByte(UART_BASE, (u8)*text);
        text++;
    }
}

int main(void)
{
    uart_test_stage = 1;

    uart_print("\r\n");
    uart_print("================================\r\n");
    uart_print("TEAM A3 - TINY TRANSFORMER\r\n");
    uart_print("Nexys A7-100T\r\n");
    uart_print("MicroBlaze UART Test\r\n");
    uart_print("================================\r\n");
    uart_print("Hello World!\r\n");
    uart_print("UART transmission completed.\r\n");

    uart_test_stage = 2;
    uart_test_pass = 1;

    while (1)
    {
    }

    return 0;
}