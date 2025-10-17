set SynModuleInfo {
  {SRCNAME filter2d_accel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_35_2 MODELNAME filter2d_accel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_35_2 RTLNAME filter2d_accel_filter2d_accel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_35_2
    SUBMODULES {
      {MODELNAME filter2d_accel_mul_32s_32s_32_2_1 RTLNAME filter2d_accel_mul_32s_32s_32_2_1 BINDTYPE op TYPE mul IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME filter2d_accel_flow_control_loop_pipe_sequential_init RTLNAME filter2d_accel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME filter2d_accel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME filter2d_accel MODELNAME filter2d_accel RTLNAME filter2d_accel IS_TOP 1
    SUBMODULES {
      {MODELNAME filter2d_accel_mul_32ns_32ns_64_2_1 RTLNAME filter2d_accel_mul_32ns_32ns_64_2_1 BINDTYPE op TYPE mul IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME filter2d_accel_gmem_m_axi RTLNAME filter2d_accel_gmem_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME filter2d_accel_CTRL_s_axi RTLNAME filter2d_accel_CTRL_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
