//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Thu Sep 18 16:50:10 2025
//Host        : MetamechBook running 64-bit major release  (build 9200)
//Command     : generate_target system_wrapper.bd
//Design      : system_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_wrapper
   (ap_rst,
    key,
    led);
  input ap_rst;
  input [1:0]key;
  output [1:0]led;

  wire ap_rst;
  wire [1:0]key;
  wire [1:0]led;

  system system_i
       (.ap_rst(ap_rst),
        .key(key),
        .led(led));
endmodule
