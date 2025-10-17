// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xfilter2d_accel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XFilter2d_accel_CfgInitialize(XFilter2d_accel *InstancePtr, XFilter2d_accel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XFilter2d_accel_Start(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL) & 0x80;
    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XFilter2d_accel_IsDone(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XFilter2d_accel_IsIdle(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XFilter2d_accel_IsReady(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XFilter2d_accel_EnableAutoRestart(XFilter2d_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL, 0x80);
}

void XFilter2d_accel_DisableAutoRestart(XFilter2d_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_AP_CTRL, 0);
}

void XFilter2d_accel_Set_height(XFilter2d_accel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_HEIGHT_DATA, Data);
}

u32 XFilter2d_accel_Get_height(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_HEIGHT_DATA);
    return Data;
}

void XFilter2d_accel_Set_width(XFilter2d_accel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_WIDTH_DATA, Data);
}

u32 XFilter2d_accel_Get_width(XFilter2d_accel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_WIDTH_DATA);
    return Data;
}

void XFilter2d_accel_Set_src(XFilter2d_accel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_SRC_DATA, (u32)(Data));
    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_SRC_DATA + 4, (u32)(Data >> 32));
}

u64 XFilter2d_accel_Get_src(XFilter2d_accel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_SRC_DATA);
    Data += (u64)XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_SRC_DATA + 4) << 32;
    return Data;
}

void XFilter2d_accel_Set_dst(XFilter2d_accel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_DST_DATA, (u32)(Data));
    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_DST_DATA + 4, (u32)(Data >> 32));
}

u64 XFilter2d_accel_Get_dst(XFilter2d_accel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_DST_DATA);
    Data += (u64)XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_DST_DATA + 4) << 32;
    return Data;
}

u32 XFilter2d_accel_Get_kernel_BaseAddress(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE);
}

u32 XFilter2d_accel_Get_kernel_HighAddress(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH);
}

u32 XFilter2d_accel_Get_kernel_TotalBytes(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH - XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + 1);
}

u32 XFilter2d_accel_Get_kernel_BitWidth(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFILTER2D_ACCEL_CTRL_WIDTH_KERNEL;
}

u32 XFilter2d_accel_Get_kernel_Depth(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFILTER2D_ACCEL_CTRL_DEPTH_KERNEL;
}

u32 XFilter2d_accel_Write_kernel_Words(XFilter2d_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH - XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XFilter2d_accel_Read_kernel_Words(XFilter2d_accel *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH - XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + (offset + i)*4);
    }
    return length;
}

u32 XFilter2d_accel_Write_kernel_Bytes(XFilter2d_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH - XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XFilter2d_accel_Read_kernel_Bytes(XFilter2d_accel *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_HIGH - XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XFILTER2D_ACCEL_CTRL_ADDR_KERNEL_BASE + offset + i);
    }
    return length;
}

void XFilter2d_accel_InterruptGlobalEnable(XFilter2d_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_GIE, 1);
}

void XFilter2d_accel_InterruptGlobalDisable(XFilter2d_accel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_GIE, 0);
}

void XFilter2d_accel_InterruptEnable(XFilter2d_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_IER);
    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_IER, Register | Mask);
}

void XFilter2d_accel_InterruptDisable(XFilter2d_accel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_IER);
    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_IER, Register & (~Mask));
}

void XFilter2d_accel_InterruptClear(XFilter2d_accel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFilter2d_accel_WriteReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_ISR, Mask);
}

u32 XFilter2d_accel_InterruptGetEnabled(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_IER);
}

u32 XFilter2d_accel_InterruptGetStatus(XFilter2d_accel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFilter2d_accel_ReadReg(InstancePtr->Ctrl_BaseAddress, XFILTER2D_ACCEL_CTRL_ADDR_ISR);
}

