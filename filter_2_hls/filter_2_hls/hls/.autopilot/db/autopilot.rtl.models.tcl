set SynModuleInfo {
  {SRCNAME entry_proc MODELNAME entry_proc RTLNAME filter2d_accel_entry_proc}
  {SRCNAME ReadFromMem_Pipeline_read_coefs MODELNAME ReadFromMem_Pipeline_read_coefs RTLNAME filter2d_accel_ReadFromMem_Pipeline_read_coefs
    SUBMODULES {
      {MODELNAME filter2d_accel_flow_control_loop_pipe_sequential_init RTLNAME filter2d_accel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME filter2d_accel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME ReadFromMem_Pipeline_read_image MODELNAME ReadFromMem_Pipeline_read_image RTLNAME filter2d_accel_ReadFromMem_Pipeline_read_image}
  {SRCNAME ReadFromMem MODELNAME ReadFromMem RTLNAME filter2d_accel_ReadFromMem
    SUBMODULES {
      {MODELNAME filter2d_accel_mul_26s_26s_26_1_1 RTLNAME filter2d_accel_mul_26s_26s_26_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME Window2D_Pipeline_update_window MODELNAME Window2D_Pipeline_update_window RTLNAME filter2d_accel_Window2D_Pipeline_update_window
    SUBMODULES {
      {MODELNAME filter2d_accel_Window2D_Pipeline_update_window_LineBuffer_1_RAM_AUTO_1R1W RTLNAME filter2d_accel_Window2D_Pipeline_update_window_LineBuffer_1_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME Window2D MODELNAME Window2D RTLNAME filter2d_accel_Window2D
    SUBMODULES {
      {MODELNAME filter2d_accel_mul_32s_32s_32_2_1 RTLNAME filter2d_accel_mul_32s_32s_32_2_1 BINDTYPE op TYPE mul IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1 MODELNAME Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1 RTLNAME filter2d_accel_Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1}
  {SRCNAME Filter2D_Pipeline_Loop1_Loop2 MODELNAME Filter2D_Pipeline_Loop1_Loop2 RTLNAME filter2d_accel_Filter2D_Pipeline_Loop1_Loop2
    SUBMODULES {
      {MODELNAME filter2d_accel_mul_8ns_8s_16_1_1 RTLNAME filter2d_accel_mul_8ns_8s_16_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME filter2d_accel_mac_muladd_8ns_8s_16s_16_4_1 RTLNAME filter2d_accel_mac_muladd_8ns_8s_16s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME filter2d_accel_mac_muladd_8ns_8s_16ns_16_4_1 RTLNAME filter2d_accel_mac_muladd_8ns_8s_16ns_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
    }
  }
  {SRCNAME Filter2D MODELNAME Filter2D RTLNAME filter2d_accel_Filter2D}
  {SRCNAME WriteToMem_Pipeline_write_image MODELNAME WriteToMem_Pipeline_write_image RTLNAME filter2d_accel_WriteToMem_Pipeline_write_image
    SUBMODULES {
      {MODELNAME filter2d_accel_printint RTLNAME filter2d_accel_printint BINDTYPE op TYPE printint IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME WriteToMem MODELNAME WriteToMem RTLNAME filter2d_accel_WriteToMem}
  {SRCNAME filter2d_accel MODELNAME filter2d_accel RTLNAME filter2d_accel IS_TOP 1
    SUBMODULES {
      {MODELNAME filter2d_accel_fifo_w64_d5_S RTLNAME filter2d_accel_fifo_w64_d5_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME dst_c_U}
      {MODELNAME filter2d_accel_fifo_w8_d3_S RTLNAME filter2d_accel_fifo_w8_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME coefs_stream_U}
      {MODELNAME filter2d_accel_fifo_w8_d2_S RTLNAME filter2d_accel_fifo_w8_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME pixel_stream_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c2_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c4_U}
      {MODELNAME filter2d_accel_fifo_w72_d3_S RTLNAME filter2d_accel_fifo_w72_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME window_stream_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c1_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c3_U}
      {MODELNAME filter2d_accel_fifo_w8_d64_S RTLNAME filter2d_accel_fifo_w8_d64_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME output_stream_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME filter2d_accel_fifo_w32_d2_S RTLNAME filter2d_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME filter2d_accel_start_for_WriteToMem_U0 RTLNAME filter2d_accel_start_for_WriteToMem_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_WriteToMem_U0_U}
      {MODELNAME filter2d_accel_start_for_Window2D_U0 RTLNAME filter2d_accel_start_for_Window2D_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_Window2D_U0_U}
      {MODELNAME filter2d_accel_start_for_Filter2D_U0 RTLNAME filter2d_accel_start_for_Filter2D_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_Filter2D_U0_U}
      {MODELNAME filter2d_accel_msrc_m_axi RTLNAME filter2d_accel_msrc_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME filter2d_accel_CTRL_s_axi RTLNAME filter2d_accel_CTRL_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
