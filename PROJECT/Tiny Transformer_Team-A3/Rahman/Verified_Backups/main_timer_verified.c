#include "xil_io.h"
#include "xil_types.h"
#include "xtmrctr_l.h"

#define TIMER_BASE 0x41C00000U
#define TIMER_ID   0U

volatile u32 timer_start = 0;
volatile u32 timer_end = 0;
volatile u32 timer_cycles = 0;

volatile u32 timer_pass = 0;
volatile u32 test_stage = 0;

volatile float timer_us = 0.0f;

int main(void)
{
    volatile u32 i;

    /* Stage 1: Stop and initialize timer */

    test_stage = 1;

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

    /* Stage 2: Start counting upward */

    test_stage = 2;

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE,
        TIMER_ID,
        XTC_CSR_ENABLE_TMR_MASK
    );

    timer_start = XTmrCtr_GetTimerCounterReg(
        TIMER_BASE, TIMER_ID
    );

    /* Stage 3: Test delay */

    test_stage = 3;

    for (i = 0; i < 10000U; i++) {
    }

    timer_end = XTmrCtr_GetTimerCounterReg(
        TIMER_BASE, TIMER_ID
    );

    /* Stop timer */

    XTmrCtr_SetControlStatusReg(
        TIMER_BASE, TIMER_ID, 0U
    );

    /* Stage 4: Verify counter operation */

    test_stage = 4;

    timer_cycles = timer_end - timer_start;

    timer_us = (float)timer_cycles / 100.0f;

    if (timer_end > timer_start) {
        timer_pass = 1U;
    }

    test_stage = 5;

    while (1) {
    }

    return 0;
}
