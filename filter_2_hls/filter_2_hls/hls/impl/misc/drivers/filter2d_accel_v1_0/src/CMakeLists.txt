# ==============================================================
# Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
# Tool Version Limit: 2024.11
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
# 
# ==============================================================
cmake_minimum_required(VERSION 3.15)
project(filter2d_accel)
find_package(common)
collector_create (PROJECT_LIB_SOURCES "${CMAKE_CURRENT_SOURCE_DIR}")
collect (PROJECT_LIB_SOURCES xfilter2d_accel.c)
collect (PROJECT_LIB_SOURCES xfilter2d_accel_sinit.c)
collect (PROJECT_LIB_SOURCES xfilter2d_accel_linux.c)
collect (PROJECT_LIB_SOURCES xfilter2d_accel_g.c)
collector_list (_sources PROJECT_LIB_SOURCES)
collector_create (PROJECT_LIB_HEADERS "${CMAKE_CURRENT_SOURCE_DIR}")
collect (PROJECT_LIB_HEADERS xfilter2d_accel.h)
collect (PROJECT_LIB_HEADERS xfilter2d_accel_hw.h)
collector_list (_headers PROJECT_LIB_HEADERS)
file(COPY ${_headers} DESTINATION ${CMAKE_BINARY_DIR}/include)
include_directories(${CMAKE_BINARY_DIR}/include)
add_library(filter2d_accel STATIC ${_sources})
set_target_properties(filter2d_accel PROPERTIES LINKER_LANGUAGE C)

