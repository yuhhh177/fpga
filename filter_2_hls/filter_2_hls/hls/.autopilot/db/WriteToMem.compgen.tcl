# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 84 \
    name width \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_width \
    op interface \
    ports { width_dout { I 32 vector } width_empty_n { I 1 bit } width_read { O 1 bit } width_num_data_valid { I 3 vector } width_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 85 \
    name height \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_height \
    op interface \
    ports { height_dout { I 32 vector } height_empty_n { I 1 bit } height_read { O 1 bit } height_num_data_valid { I 3 vector } height_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 86 \
    name output_stream \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_output_stream \
    op interface \
    ports { output_stream_dout { I 8 vector } output_stream_empty_n { I 1 bit } output_stream_read { O 1 bit } output_stream_num_data_valid { I 7 vector } output_stream_fifo_cap { I 7 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 87 \
    name msrc \
    type other \
    dir O \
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
    id 88 \
    name dst \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dst \
    op interface \
    ports { dst_dout { I 64 vector } dst_empty_n { I 1 bit } dst_read { O 1 bit } dst_num_data_valid { I 4 vector } dst_fifo_cap { I 4 vector } } \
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


