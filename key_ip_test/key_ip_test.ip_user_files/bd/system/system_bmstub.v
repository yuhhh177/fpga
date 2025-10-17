// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module system (
  led,
  key,
  ap_rst
);

  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.LED DATA" *)
  (* X_INTERFACE_MODE = "master DATA.LED" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.LED, LAYERED_METADATA undef" *)
  output [1:0]led;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.KEY DATA" *)
  (* X_INTERFACE_MODE = "slave DATA.KEY" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.KEY, LAYERED_METADATA undef" *)
  input [1:0]key;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.AP_RST RST" *)
  (* X_INTERFACE_MODE = "slave RST.AP_RST" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.AP_RST, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input ap_rst;

  // stub module has no contents

endmodule
