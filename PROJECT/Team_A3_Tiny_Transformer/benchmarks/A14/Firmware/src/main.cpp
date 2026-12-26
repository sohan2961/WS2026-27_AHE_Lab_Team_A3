// Separate test application for the Team A3 integrated platform.

#include "xil_types.h"
#include "xil_io.h"
#include "xuartlite_l.h"
#include "xparameters.h"

#include "arithmetic_inference.h"
#include "attention_fpga.h"

// Hardware addresses
#define GPIO_INPUT_BASE  XPAR_AXI_GPIO_0_BASEADDR
#define GPIO_OUTPUT_BASE XPAR_AXI_GPIO_1_BASEADDR
#define UART_BASE        XPAR_AXI_UARTLITE_0_BASEADDR
#define TIMER_BASE       XPAR_AXI_TIMER_0_BASEADDR

// GPIO registers
#define GPIO_DATA  0x00U
#define GPIO_TRI   0x04U
#define GPIO2_DATA 0x08U
#define GPIO2_TRI  0x0CU

// AXI Timer registers
#define TCSR0 0x00U
#define TLR0  0x04U
#define TCR0  0x08U

#define TIMER_LOAD   0x20U
#define TIMER_ENABLE 0x80U

#define BENCHMARK_RUNS 100U

static float core_output[128];
static float logits[8];

// UART functions
static void uart_print(const char *text)
{
    while (*text)
    {
        XUartLite_SendByte(
            UART_BASE, (u8)*text++);
    }
}

static void uart_uint(u32 value)
{
    char buffer[10];
    u32 index = 0;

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

// Initialize free-running 100 MHz timer
static void timer_init()
{
    Xil_Out32(TIMER_BASE + TCSR0, 0U);
    Xil_Out32(TIMER_BASE + TLR0, 0U);

    Xil_Out32(
        TIMER_BASE + TCSR0, TIMER_LOAD);

    Xil_Out32(TIMER_BASE + TCSR0, 0U);

    Xil_Out32(
        TIMER_BASE + TCSR0, TIMER_ENABLE | 0x10U); // automatic reload
}

static u32 timer_read()
{
    return Xil_In32(TIMER_BASE + TCR0);
}

// GPIO configuration
static void gpio_init()
{
    Xil_Out32(
        GPIO_INPUT_BASE + GPIO_TRI,
        0xFFFFU);

    Xil_Out32(
        GPIO_INPUT_BASE + GPIO2_TRI,
        0x01U);

    Xil_Out32(
        GPIO_OUTPUT_BASE + GPIO_TRI,
        0x00U);

    Xil_Out32(
        GPIO_OUTPUT_BASE + GPIO_DATA,
        0U);
}

static u32 read_button()
{
    return Xil_In32(
        GPIO_INPUT_BASE + GPIO2_DATA) & 1U;
}

#include "attention.h"

#include "pairs.h"
#include <cmath>
static_assert(TOKENS == 8 && DIM == 16 && WEIGHT_COUNT == 2112, "Team A3 model required");

static void field(u32 x) { uart_print(",");uart_uint(x); }
static bool error_line(const char *msg) {
    uart_print("ABORT,"); uart_print(msg); uart_print("\r\n"); return false;
}
static bool model_test() {
    if(!pair_count) return error_line("A14 needs generated pairs.h");
    uart_print("BEGIN,A14\r\nrun,mode,a,b,prediction,expected,cycles,correct\r\n");
    for(u32 r=0;r<pair_count;++r) {
        unsigned a=pairs[r][0],b=pairs[r][1];
        for(u32 mode=0;mode<2;++mode) {
            transformer_set_mode(mode);
            unsigned int pred=0;
            const u32 start=timer_read();
            int rc=arithmetic_inference(a,b,core_output,logits,&pred);
            const u32 elapsed=timer_read()-start;
            if(rc || transformer_get_status()!=0 || pred>255 || !elapsed) return error_line("model or timer");
            uart_uint(r+1);uart_print(mode?",FPGA":",CPU");field(a);field(b);
            field(pred);field(a+b);field(elapsed);field(pred==a+b);
            uart_print("\r\n");
        }
    }
    uart_print("END,A14\r\n");return true;
}
int main() {
    timer_init();gpio_init();
    const u32 first=timer_read();
    u32 retries=10000;
    while(timer_read()==first && --retries) {}
    if(!retries) {error_line("AXI timer stalled");return 1;}
    uart_print("\r\nA14 READY. SW15 high. Press BTNC.\r\n");
    for(;;) {
        while(!read_button()) {}
        const u32 press=timer_read();
        while((u32)(timer_read()-press)<2000000U) {}
        if(!read_button()) continue;
        const u32 sw=Xil_In32(GPIO_INPUT_BASE+GPIO_DATA);
        if(sw&0x8000U) model_test(); else error_line("Set SW15 high");
        while(read_button()) {}
    }
}
