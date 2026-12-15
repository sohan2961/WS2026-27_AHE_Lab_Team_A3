
#include "attention_fpga.h"
#include "xil_io.h"
#include "xil_types.h"
#include <cstring>

#define ATTENTION_BASE  0x00010000U

#define INPUT_ADDR      0xC0000000U
#define WEIGHTS_ADDR    0xC0000200U
#define OUTPUT_ADDR     0xC0001200U

// HLS AXI-Lite control registers
#define AP_CTRL         0x00U

#define INPUT_LOW       0x10U
#define INPUT_HIGH      0x14U

#define WEIGHTS_LOW     0x1CU
#define WEIGHTS_HIGH    0x20U

#define OUTPUT_LOW      0x28U
#define OUTPUT_HIGH     0x2CU

#define AP_START        0x01U
#define AP_DONE         0x02U
#define AP_IDLE         0x04U

#define MAX_POLLS       1000000U

static_assert(sizeof(float) == 4,
              "FP32 required");

static void write_float(u32 address, float value)
{
    u32 bits;

    std::memcpy(&bits, &value, sizeof(bits));

    Xil_Out32(address, bits);
}

static float read_float(u32 address)
{
    u32 bits = Xil_In32(address);

    float value;

    std::memcpy(&value, &bits, sizeof(value));

    return value;
}

int attention_fpga(
    const float input[8][16],
    const float weights[1024],
    float output[8][16])
{
    bool idle = false;

    // 1. Confirm accelerator is idle
    for (u32 i = 0; i < MAX_POLLS; ++i)
    {
        if (Xil_In32(ATTENTION_BASE + AP_CTRL)
            & AP_IDLE)
        {
            idle = true;
            break;
        }
    }

    if (!idle)
        return -1;

    // 2. Write LayerNorm output into shared BRAM
    for (u32 t = 0; t < 8; ++t)
    {
        for (u32 j = 0; j < 16; ++j)
        {
            u32 index = t * 16U + j;

            write_float(
                INPUT_ADDR + index * 4U,
                input[t][j]
            );
        }
    }

    // 3. Write trained attention weights
    for (u32 i = 0; i < 1024; ++i)
    {
        write_float(
            WEIGHTS_ADDR + i * 4U,
            weights[i]
        );
    }

    // 4. Configure input pointer
    Xil_Out32(
        ATTENTION_BASE + INPUT_LOW,
        INPUT_ADDR
    );

    Xil_Out32(
        ATTENTION_BASE + INPUT_HIGH,
        0U
    );

    // 5. Configure weight pointer
    Xil_Out32(
        ATTENTION_BASE + WEIGHTS_LOW,
        WEIGHTS_ADDR
    );

    Xil_Out32(
        ATTENTION_BASE + WEIGHTS_HIGH,
        0U
    );

    // 6. Configure output pointer
    Xil_Out32(
        ATTENTION_BASE + OUTPUT_LOW,
        OUTPUT_ADDR
    );

    Xil_Out32(
        ATTENTION_BASE + OUTPUT_HIGH,
        0U
    );

    // Clear any previous completion indication
    (void)Xil_In32(
        ATTENTION_BASE + AP_CTRL
    );

    // 7. Start hardware accelerator
    Xil_Out32(
        ATTENTION_BASE + AP_CTRL,
        AP_START
    );

    // 8. Wait for completion
    bool completed = false;

    for (u32 i = 0; i < MAX_POLLS; ++i)
    {
        u32 status = Xil_In32(
            ATTENTION_BASE + AP_CTRL
        );

        if (status & AP_DONE)
        {
            completed = true;
            break;
        }
    }

    if (!completed)
        return -2;

    // 9. Read attention output
    for (u32 t = 0; t < 8; ++t)
    {
        for (u32 j = 0; j < 16; ++j)
        {
            u32 index = t * 16U + j;

            output[t][j] = read_float(
                OUTPUT_ADDR + index * 4U
            );
        }
    }

    return 0;
}
