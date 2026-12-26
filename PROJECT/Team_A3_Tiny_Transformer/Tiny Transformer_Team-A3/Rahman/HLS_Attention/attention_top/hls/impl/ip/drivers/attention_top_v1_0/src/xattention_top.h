// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XATTENTION_TOP_H
#define XATTENTION_TOP_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xattention_top_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XAttention_top_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XAttention_top;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XAttention_top_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XAttention_top_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XAttention_top_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XAttention_top_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XAttention_top_Initialize(XAttention_top *InstancePtr, UINTPTR BaseAddress);
XAttention_top_Config* XAttention_top_LookupConfig(UINTPTR BaseAddress);
#else
int XAttention_top_Initialize(XAttention_top *InstancePtr, u16 DeviceId);
XAttention_top_Config* XAttention_top_LookupConfig(u16 DeviceId);
#endif
int XAttention_top_CfgInitialize(XAttention_top *InstancePtr, XAttention_top_Config *ConfigPtr);
#else
int XAttention_top_Initialize(XAttention_top *InstancePtr, const char* InstanceName);
int XAttention_top_Release(XAttention_top *InstancePtr);
#endif

void XAttention_top_Start(XAttention_top *InstancePtr);
u32 XAttention_top_IsDone(XAttention_top *InstancePtr);
u32 XAttention_top_IsIdle(XAttention_top *InstancePtr);
u32 XAttention_top_IsReady(XAttention_top *InstancePtr);
void XAttention_top_EnableAutoRestart(XAttention_top *InstancePtr);
void XAttention_top_DisableAutoRestart(XAttention_top *InstancePtr);

void XAttention_top_Set_input_r(XAttention_top *InstancePtr, u64 Data);
u64 XAttention_top_Get_input_r(XAttention_top *InstancePtr);
void XAttention_top_Set_weights(XAttention_top *InstancePtr, u64 Data);
u64 XAttention_top_Get_weights(XAttention_top *InstancePtr);
void XAttention_top_Set_output_r(XAttention_top *InstancePtr, u64 Data);
u64 XAttention_top_Get_output_r(XAttention_top *InstancePtr);

void XAttention_top_InterruptGlobalEnable(XAttention_top *InstancePtr);
void XAttention_top_InterruptGlobalDisable(XAttention_top *InstancePtr);
void XAttention_top_InterruptEnable(XAttention_top *InstancePtr, u32 Mask);
void XAttention_top_InterruptDisable(XAttention_top *InstancePtr, u32 Mask);
void XAttention_top_InterruptClear(XAttention_top *InstancePtr, u32 Mask);
u32 XAttention_top_InterruptGetEnabled(XAttention_top *InstancePtr);
u32 XAttention_top_InterruptGetStatus(XAttention_top *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
