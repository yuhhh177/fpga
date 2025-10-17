# This script segment is generated automatically by AutoPilot

set name filter2d_accel_mul_26s_26s_26_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 13 \
    name kernel \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename kernel \
    op interface \
    ports { kernel_address0 { O 4 vector } kernel_ce0 { O 1 bit } kernel_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'kernel'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 11 \
    name width \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_width \
    op interface \
    ports { width { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 12 \
    name height \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_height \
    op interface \
    ports { height { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 14 \
    name coefs_stream \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_coefs_stream \
    op interface \
    ports { coefs_stream_din { O 8 vector } coefs_stream_full_n { I 1 bit } coefs_stream_write { O 1 bit } coefs_stream_num_data_valid { I 32 vector } coefs_stream_fifo_cap { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 15 \
    name msrc \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_msrc \
    op interface \
    ports { m_axi_msrc_0_AWVALID { O 1 bit } m_axi_msrc_0_AWREADY { I 1 bit } m_axi_msrc_0_AWADDR { O 64 vector } m_axi_msrc_0_AWID { O 1 vector } m_axi_msrc_0_AWLEN { O 32 vector } m_axi_msrc_0_AWSIZE { O 3 vector } m_axi_msrc_0_AWBURST { O 2 vector } m_axi_msrc_0_AWLOCK { O 2 vector } m_axi_msrc_0_AWCACHE { O 4 vector } m_axi_msrc_0_AWPROT { O 3 vector } m_axi_msrc_0_AWQOS { O 4 vector } m_axi_msrc_0_AWREGION { O 4 vector } m_axi_msrc_0_AWUSER { O 1 vector } m_axi_msrc_0_WVALID { O 1 bit } m_axi_msrc_0_WREADY { I 1 bit } m_axi_msrc_0_WDATA { O 8 vector } m_axi_msrc_0_WSTRB { O 1 vector } m_axi_msrc_0_WLAST { O 1 bit } m_axi_msrc_0_WID { O 1 vector } m_axi_msrc_0_WUSER { O 1 vector } m_axi_msrc_0_ARVALID { O 1 bit } m_axi_msrc_0_ARREADY { I 1 bit } m_axi_msrc_0_ARADDR { O 64 vector } m_axi_msrc_0_ARID { O 1 vector } m_axi_msrc_0_ARLEN { O 32 vector } m_axi_msrc_0_ARSIZE { O 3 vector } m_axi_msrc_0_ARBURST { O 2 vector } m_axi_msrc_0_ARLOCK { O 2 vector } m_axi_msrc_0_ARCACHE { O 4 vector } m_axi_msrc_0_ARPROT { O 3 vector } m_axi_msrc_0_ARQOS { O 4 vector } m_axi_msrc_0_ARREGION { O 4 vector } m_axi_msrc_0_ARUSER { O 1 vector } m_axi_msrc_0_RVALID { I 1 bit } m_axi_msrc_0_RREADY { O 1 bit } m_axi_msrc_0_RDATA { I 8 vector } m_axi_msrc_0_RLAST { I 1 bit } m_axi_msrc_0_RID { I 1 vector } m_axi_msrc_0_RFIFONUM { I 11 vector } m_axi_msrc_0_RUSER { I 1 vector } m_axi_msrc_0_RRESP { I 2 vector } m_axi_msrc_0_BVALID { I 1 bit } m_axi_msrc_0_BREADY { O 1 bit } m_axi_msrc_0_BRESP { I 2 vector } m_axi_msrc_0_BID { I 1 vector } m_axi_msrc_0_BUSER { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 16 \
    name src \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_src \
    op interface \
    ports { src { I 64 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 17 \
    name pixel_stream \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_pixel_stream \
    op interface \
    ports { pixel_stream_din { O 8 vector } pixel_stream_full_n { I 1 bit } pixel_stream_write { O 1 bit } pixel_stream_num_data_valid { I 3 vector } pixel_stream_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 18 \
    name height_c2 \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_height_c2 \
    op interface \
    ports { height_c2_din { O 32 vector } height_c2_full_n { I 1 bit } height_c2_write { O 1 bit } height_c2_num_data_valid { I 3 vector } height_c2_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 19 \
    name width_c4 \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_width_c4 \
    op interface \
    ports { width_c4_din { O 32 vector } width_c4_full_n { I 1 bit } width_c4_write { O 1 bit } width_c4_num_data_valid { I 3 vector } width_c4_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


