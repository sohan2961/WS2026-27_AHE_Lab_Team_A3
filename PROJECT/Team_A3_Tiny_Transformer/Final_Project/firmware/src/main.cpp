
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

// Debugger variables
volatile u32 input_a = 0;
volatile u32 input_b = 0;
volatile u32 prediction_result = 0;
volatile u32 expected_result = 0;
volatile u32 selected_mode = 0;
volatile u32 benchmark_mode = 0;
volatile u32 inference_cycles = 0;
volatile u32 inference_count = 0;
volatile int last_status = 0;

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
        TIMER_BASE + TCSR0, TIMER_ENABLE);
}

static u32 timer_read()
{
    return Xil_In32(TIMER_BASE + TCR0);
}

// Delay without using BSP sleep timer
static void delay_ms(u32 milliseconds)
{
    u32 start = timer_read();
    u32 ticks = milliseconds * 100000U;

    while ((u32)(timer_read() - start) < ticks)
    {
    }
}

// Print microseconds with two decimal places
static void uart_latency(u32 cycles)
{
    uart_uint(cycles / 100U);

    uart_print(".");

    u32 fraction = cycles % 100U;

    if (fraction < 10U)
        uart_print("0");

    uart_uint(fraction);
    uart_print(" us");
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

static void display_result(u32 value)
{
    Xil_Out32(
        GPIO_OUTPUT_BASE + GPIO_DATA,
        value & 0xFFU);
}

static void read_switches()
{
    u32 first;
    u32 second;

    do
    {
        first = Xil_In32(
            GPIO_INPUT_BASE + GPIO_DATA);

        delay_ms(1U);

        second = Xil_In32(
            GPIO_INPUT_BASE + GPIO_DATA);

    }
    while ((first & 0xFFFFU) !=
           (second & 0xFFFFU));

    input_b = first & 0x7FU;

    input_a = (first >> 7U) & 0x7FU;

    selected_mode = (first >> 14U) & 1U;

    benchmark_mode = (first >> 15U) & 1U;
}

// Execute and measure real trained inference
static int run_inference()
{
    unsigned int prediction = 0;

    transformer_set_mode(selected_mode);

    u32 start = timer_read();

    int status = arithmetic_inference(
        input_a,
        input_b,
        core_output,
        logits,
        &prediction
    );

    u32 end = timer_read();

    inference_cycles = end - start;

    int hw_status = transformer_get_status();

    if (hw_status != 0)
    {
        last_status = hw_status;
        return -1;
    }

    if (status != 0 || prediction > 255U)
    {
        last_status = -3;
        return -1;
    }

    prediction_result = prediction;

    // Conventional addition is ONLY
    // used as verification reference.
    expected_result = input_a + input_b;

    last_status = 0;
    inference_count++;

    return 0;
}

static void print_error()
{
    uart_print("\r\nINFERENCE ERROR: ");

    if (last_status == -1)
        uart_print("FPGA NOT IDLE");
    else if (last_status == -2)
        uart_print("FPGA TIMEOUT");
    else
        uart_print("MODEL EXECUTION FAILED");

    uart_print("\r\n");
}

// Single inference demonstration
static void single_inference()
{
    uart_print("\r\nSINGLE INFERENCE\r\n");

    if (run_inference() != 0)
    {
        print_error();
        return;
    }

    display_result(prediction_result);

    uart_print("Input A = ");
    uart_uint(input_a);

    uart_print("\r\nInput B = ");
    uart_uint(input_b);

    uart_print("\r\nMode = ");

    if (selected_mode == 0U)
        uart_print("CPU ONLY");
    else
        uart_print("FPGA HYBRID");

    uart_print("\r\nPrediction = ");
    uart_uint(prediction_result);

    uart_print("\r\nExpected = ");
    uart_uint(expected_result);

    uart_print("\r\nClock cycles = ");
    uart_uint(inference_cycles);

    uart_print("\r\nInference latency = ");
    uart_latency(inference_cycles);

    uart_print("\r\nArithmetic accuracy = ");

    if (prediction_result == expected_result)
        uart_print("CORRECT");
    else
        uart_print("INCORRECT");

    uart_print("\r\n------------------------\r\n");
}

// Automatic full-model benchmark
static void benchmark_inference()
{
    u64 total_cycles = 0;

    u32 min_cycles = 0xFFFFFFFFU;
    u32 max_cycles = 0;
    u32 correct = 0;
    u32 completed = 0;

    uart_print("\r\nBENCHMARK START\r\n");

    uart_print(
        "run,mode,a,b,prediction,"
        "expected,cycles,correct\r\n");

    for (u32 i = 0; i < BENCHMARK_RUNS; ++i)
    {
        if (run_inference() != 0)
        {
            print_error();
            break;
        }

        u32 cycles = inference_cycles;

        total_cycles += cycles;

        if (cycles < min_cycles)
            min_cycles = cycles;

        if (cycles > max_cycles)
            max_cycles = cycles;

        u32 match =
            prediction_result == expected_result
            ? 1U : 0U;

        correct += match;
        completed++;

        display_result(prediction_result);

        // CSV output outside measured interval
        uart_uint(i + 1U);
        uart_print(",");

        uart_print(
            selected_mode == 0U
            ? "CPU," : "FPGA,");

        uart_uint(input_a);
        uart_print(",");

        uart_uint(input_b);
        uart_print(",");

        uart_uint(prediction_result);
        uart_print(",");

        uart_uint(expected_result);
        uart_print(",");

        uart_uint(cycles);
        uart_print(",");

        uart_uint(match);
        uart_print("\r\n");
    }

    uart_print("\r\nBENCHMARK SUMMARY\r\n");

    uart_print("Completed runs = ");
    uart_uint(completed);

    uart_print("\r\nCorrect runs = ");
    uart_uint(correct);

    if (completed > 0U)
    {
        u32 average =
            (u32)(total_cycles / completed);

        uart_print("\r\nAverage latency = ");
        uart_latency(average);

        uart_print("\r\nMinimum latency = ");
        uart_latency(min_cycles);

        uart_print("\r\nMaximum latency = ");
        uart_latency(max_cycles);
    }

    uart_print("\r\n");

    if (completed == BENCHMARK_RUNS)
        uart_print("BENCHMARK COMPLETE\r\n");
    else
        uart_print("BENCHMARK ABORTED\r\n");
}

int main()
{
    timer_init();
    gpio_init();

    uart_print("\r\n");
    uart_print("============================\r\n");
    uart_print("TEAM A3 - TINY TRANSFORMER\r\n");
    uart_print("TRAINED CPU-FPGA INFERENCE\r\n");
    uart_print("============================\r\n");

    uart_print("SW0-SW6: Input B\r\n");
    uart_print("SW7-SW13: Input A\r\n");
    uart_print("SW14: CPU / FPGA\r\n");
    uart_print("SW15: Single / Benchmark\r\n");
    uart_print("Press BTNC to start\r\n");

    while (1)
    {
        if (read_button() == 1U)
        {
            delay_ms(20U);

            if (read_button() == 1U)
            {
                read_switches();

                if (benchmark_mode == 0U)
                    single_inference();
                else
                    benchmark_inference();

                // Wait for button release
                do
                {
                    while (read_button() == 1U)
                    {
                        delay_ms(1U);
                    }

                    delay_ms(20U);

                }
                while (read_button() == 1U);
            }
        }

        delay_ms(1U);
    }

    return 0;
}
