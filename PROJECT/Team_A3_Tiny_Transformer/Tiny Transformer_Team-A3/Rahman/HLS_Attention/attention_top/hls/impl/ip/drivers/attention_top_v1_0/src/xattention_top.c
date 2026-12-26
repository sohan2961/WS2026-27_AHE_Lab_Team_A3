// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xattention_top.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XAttention_top_CfgInitialize(XAttention_top *InstancePtr, XAttention_top_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XAttention_top_Start(XAttention_top *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL) & 0x80;
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XAttention_top_IsDone(XAttention_top *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XAttention_top_IsIdle(XAttention_top *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XAttention_top_IsReady(XAttention_top *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XAttention_top_EnableAutoRestart(XAttention_top *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XAttention_top_DisableAutoRestart(XAttention_top *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_AP_CTRL, 0);
}

void XAttention_top_Set_input_r(XAttention_top *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA, (u32)(Data));
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA + 4, (u32)(Data >> 32));
}

u64 XAttention_top_Get_input_r(XAttention_top *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA);
    Data += (u64)XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_INPUT_R_DATA + 4) << 32;
    return Data;
}

void XAttention_top_Set_weights(XAttention_top *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA, (u32)(Data));
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA + 4, (u32)(Data >> 32));
}

u64 XAttention_top_Get_weights(XAttention_top *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA);
    Data += (u64)XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_WEIGHTS_DATA + 4) << 32;
    return Data;
}

void XAttention_top_Set_output_r(XAttention_top *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA, (u32)(Data));
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA + 4, (u32)(Data >> 32));
}

u64 XAttention_top_Get_output_r(XAttention_top *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA);
    Data += (u64)XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_OUTPUT_R_DATA + 4) << 32;
    return Data;
}

void XAttention_top_InterruptGlobalEnable(XAttention_top *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_GIE, 1);
}

void XAttention_top_InterruptGlobalDisable(XAttention_top *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_GIE, 0);
}

void XAttention_top_InterruptEnable(XAttention_top *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_IER);
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_IER, Register | Mask);
}

void XAttention_top_InterruptDisable(XAttention_top *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_IER);
    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_IER, Register & (~Mask));
}

void XAttention_top_InterruptClear(XAttention_top *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAttention_top_WriteReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_ISR, Mask);
}

u32 XAttention_top_InterruptGetEnabled(XAttention_top *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_IER);
}

u32 XAttention_top_InterruptGetStatus(XAttention_top *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XAttention_top_ReadReg(InstancePtr->Control_BaseAddress, XATTENTION_TOP_CONTROL_ADDR_ISR);
}

