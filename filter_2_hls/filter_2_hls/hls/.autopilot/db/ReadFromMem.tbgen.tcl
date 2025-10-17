set moduleName ReadFromMem
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 14
set C_modelName {ReadFromMem}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict kernel { MEM_WIDTH 8 MEM_SIZE 9 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ width int 32 regular  }
	{ height int 32 regular  }
	{ kernel int 8 regular {array 9 { 1 } 1 1 }  }
	{ coefs_stream int 8 regular {fifo 1 volatile }  }
	{ msrc int 8 regular {axi_master 0}  }
	{ src int 64 regular  }
	{ pixel_stream int 8 regular {fifo 1 volatile }  }
	{ height_c2 int 32 regular {fifo 1}  }
	{ width_c4 int 32 regular {fifo 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "width", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "height", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kernel", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "coefs_stream", "interface" : "fifo", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "msrc", "interface" : "axi_master", "bitwidth" : 8, "direction" : "READONLY", "bitSlice":[ {"cElement": [{"cName": "src","offset": { "type": "dynamic","port_name": "src","bundle": "CTRL"},"direction": "READONLY"},{"cName": "dst","offset": { "type": "dynamic","port_name": "dst","bundle": "CTRL"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "src", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "pixel_stream", "interface" : "fifo", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "height_c2", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "width_c4", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 82
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ start_full_n sc_in sc_logic 1 signal -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ start_out sc_out sc_logic 1 signal -1 } 
	{ start_write sc_out sc_logic 1 signal -1 } 
	{ width sc_in sc_lv 32 signal 0 } 
	{ height sc_in sc_lv 32 signal 1 } 
	{ kernel_address0 sc_out sc_lv 4 signal 2 } 
	{ kernel_ce0 sc_out sc_logic 1 signal 2 } 
	{ kernel_q0 sc_in sc_lv 8 signal 2 } 
	{ coefs_stream_din sc_out sc_lv 8 signal 3 } 
	{ coefs_stream_full_n sc_in sc_logic 1 signal 3 } 
	{ coefs_stream_write sc_out sc_logic 1 signal 3 } 
	{ coefs_stream_num_data_valid sc_in sc_lv 32 signal 3 } 
	{ coefs_stream_fifo_cap sc_in sc_lv 32 signal 3 } 
	{ m_axi_msrc_0_AWVALID sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_AWREADY sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_AWADDR sc_out sc_lv 64 signal 4 } 
	{ m_axi_msrc_0_AWID sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_AWLEN sc_out sc_lv 32 signal 4 } 
	{ m_axi_msrc_0_AWSIZE sc_out sc_lv 3 signal 4 } 
	{ m_axi_msrc_0_AWBURST sc_out sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_AWLOCK sc_out sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_AWCACHE sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_AWPROT sc_out sc_lv 3 signal 4 } 
	{ m_axi_msrc_0_AWQOS sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_AWREGION sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_AWUSER sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_WVALID sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_WREADY sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_WDATA sc_out sc_lv 8 signal 4 } 
	{ m_axi_msrc_0_WSTRB sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_WLAST sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_WID sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_WUSER sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_ARVALID sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_ARREADY sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_ARADDR sc_out sc_lv 64 signal 4 } 
	{ m_axi_msrc_0_ARID sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_ARLEN sc_out sc_lv 32 signal 4 } 
	{ m_axi_msrc_0_ARSIZE sc_out sc_lv 3 signal 4 } 
	{ m_axi_msrc_0_ARBURST sc_out sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_ARLOCK sc_out sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_ARCACHE sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_ARPROT sc_out sc_lv 3 signal 4 } 
	{ m_axi_msrc_0_ARQOS sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_ARREGION sc_out sc_lv 4 signal 4 } 
	{ m_axi_msrc_0_ARUSER sc_out sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_RVALID sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_RREADY sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_RDATA sc_in sc_lv 8 signal 4 } 
	{ m_axi_msrc_0_RLAST sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_RID sc_in sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_RFIFONUM sc_in sc_lv 11 signal 4 } 
	{ m_axi_msrc_0_RUSER sc_in sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_RRESP sc_in sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_BVALID sc_in sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_BREADY sc_out sc_logic 1 signal 4 } 
	{ m_axi_msrc_0_BRESP sc_in sc_lv 2 signal 4 } 
	{ m_axi_msrc_0_BID sc_in sc_lv 1 signal 4 } 
	{ m_axi_msrc_0_BUSER sc_in sc_lv 1 signal 4 } 
	{ src sc_in sc_lv 64 signal 5 } 
	{ pixel_stream_din sc_out sc_lv 8 signal 6 } 
	{ pixel_stream_full_n sc_in sc_logic 1 signal 6 } 
	{ pixel_stream_write sc_out sc_logic 1 signal 6 } 
	{ pixel_stream_num_data_valid sc_in sc_lv 3 signal 6 } 
	{ pixel_stream_fifo_cap sc_in sc_lv 3 signal 6 } 
	{ height_c2_din sc_out sc_lv 32 signal 7 } 
	{ height_c2_full_n sc_in sc_logic 1 signal 7 } 
	{ height_c2_write sc_out sc_logic 1 signal 7 } 
	{ height_c2_num_data_valid sc_in sc_lv 3 signal 7 } 
	{ height_c2_fifo_cap sc_in sc_lv 3 signal 7 } 
	{ width_c4_din sc_out sc_lv 32 signal 8 } 
	{ width_c4_full_n sc_in sc_logic 1 signal 8 } 
	{ width_c4_write sc_out sc_logic 1 signal 8 } 
	{ width_c4_num_data_valid sc_in sc_lv 3 signal 8 } 
	{ width_c4_fifo_cap sc_in sc_lv 3 signal 8 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "start_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_full_n", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "start_out", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_out", "role": "default" }} , 
 	{ "name": "start_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_write", "role": "default" }} , 
 	{ "name": "width", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "width", "role": "default" }} , 
 	{ "name": "height", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "height", "role": "default" }} , 
 	{ "name": "kernel_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "kernel", "role": "address0" }} , 
 	{ "name": "kernel_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "kernel", "role": "ce0" }} , 
 	{ "name": "kernel_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "kernel", "role": "q0" }} , 
 	{ "name": "coefs_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "coefs_stream", "role": "din" }} , 
 	{ "name": "coefs_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "coefs_stream", "role": "full_n" }} , 
 	{ "name": "coefs_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "coefs_stream", "role": "write" }} , 
 	{ "name": "coefs_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "coefs_stream", "role": "num_data_valid" }} , 
 	{ "name": "coefs_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "coefs_stream", "role": "fifo_cap" }} , 
 	{ "name": "m_axi_msrc_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_msrc_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_msrc_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_msrc_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWID" }} , 
 	{ "name": "m_axi_msrc_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_msrc_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_msrc_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_msrc_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_msrc_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_msrc_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_msrc_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_msrc_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_msrc_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_msrc_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_msrc_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_msrc_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "msrc", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_msrc_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_msrc_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_msrc_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WID" }} , 
 	{ "name": "m_axi_msrc_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_msrc_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_msrc_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_msrc_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_msrc_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARID" }} , 
 	{ "name": "m_axi_msrc_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_msrc_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_msrc_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_msrc_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_msrc_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_msrc_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_msrc_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_msrc_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_msrc_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_msrc_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_msrc_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_msrc_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "msrc", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_msrc_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_msrc_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_RID" }} , 
 	{ "name": "m_axi_msrc_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "msrc", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_msrc_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_msrc_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_msrc_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_msrc_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_msrc_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_msrc_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_BID" }} , 
 	{ "name": "m_axi_msrc_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "0_BUSER" }} , 
 	{ "name": "src", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "src", "role": "default" }} , 
 	{ "name": "pixel_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pixel_stream", "role": "din" }} , 
 	{ "name": "pixel_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pixel_stream", "role": "full_n" }} , 
 	{ "name": "pixel_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pixel_stream", "role": "write" }} , 
 	{ "name": "pixel_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pixel_stream", "role": "num_data_valid" }} , 
 	{ "name": "pixel_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pixel_stream", "role": "fifo_cap" }} , 
 	{ "name": "height_c2_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "height_c2", "role": "din" }} , 
 	{ "name": "height_c2_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height_c2", "role": "full_n" }} , 
 	{ "name": "height_c2_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height_c2", "role": "write" }} , 
 	{ "name": "height_c2_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height_c2", "role": "num_data_valid" }} , 
 	{ "name": "height_c2_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height_c2", "role": "fifo_cap" }} , 
 	{ "name": "width_c4_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "width_c4", "role": "din" }} , 
 	{ "name": "width_c4_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width_c4", "role": "full_n" }} , 
 	{ "name": "width_c4_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width_c4", "role": "write" }} , 
 	{ "name": "width_c4_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width_c4", "role": "num_data_valid" }} , 
 	{ "name": "width_c4_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width_c4", "role": "fifo_cap" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "5"],
		"CDFG" : "ReadFromMem",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "25", "EstimateLatencyMax" : "16410",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "kernel", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Port" : "kernel", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "coefs_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Port" : "coefs_stream", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "msrc_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_ReadFromMem_Pipeline_read_image_fu_156", "Port" : "msrc", "Inst_start_state" : "12", "Inst_end_state" : "13"}]},
			{"Name" : "src", "Type" : "None", "Direction" : "I"},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_ReadFromMem_Pipeline_read_image_fu_156", "Port" : "pixel_stream", "Inst_start_state" : "12", "Inst_end_state" : "13"}]},
			{"Name" : "height_c2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c4_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "ReadFromMem_Pipeline_read_coefs",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "kernel", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "coefs_stream", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "coefs_stream_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "read_coefs", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_ReadFromMem_Pipeline_read_coefs_fu_148.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_ReadFromMem_Pipeline_read_image_fu_156", "Parent" : "0", "Child" : ["4"],
		"CDFG" : "ReadFromMem_Pipeline_read_image",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "16387",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul5", "Type" : "None", "Direction" : "I"},
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "msrc_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "src", "Type" : "None", "Direction" : "I"},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "pixel_stream_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "read_image", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_ReadFromMem_Pipeline_read_image_fu_156.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_26s_26s_26_1_1_U9", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	ReadFromMem {
		width {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		kernel {Type I LastRead 0 FirstWrite -1}
		coefs_stream {Type O LastRead -1 FirstWrite 1}
		msrc {Type I LastRead 3 FirstWrite -1}
		src {Type I LastRead 3 FirstWrite -1}
		pixel_stream {Type O LastRead -1 FirstWrite 2}
		height_c2 {Type O LastRead -1 FirstWrite 0}
		width_c4 {Type O LastRead -1 FirstWrite 0}}
	ReadFromMem_Pipeline_read_coefs {
		kernel {Type I LastRead 0 FirstWrite -1}
		coefs_stream {Type O LastRead -1 FirstWrite 1}}
	ReadFromMem_Pipeline_read_image {
		mul5 {Type I LastRead 0 FirstWrite -1}
		msrc {Type I LastRead 1 FirstWrite -1}
		src {Type I LastRead 0 FirstWrite -1}
		pixel_stream {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "25", "Max" : "16410"}
	, {"Name" : "Interval", "Min" : "25", "Max" : "16410"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	width { ap_none {  { width in_data 0 32 } } }
	height { ap_none {  { height in_data 0 32 } } }
	kernel { ap_memory {  { kernel_address0 mem_address 1 4 }  { kernel_ce0 mem_ce 1 1 }  { kernel_q0 mem_dout 0 8 } } }
	coefs_stream { ap_fifo {  { coefs_stream_din fifo_data_in 1 8 }  { coefs_stream_full_n fifo_status 0 1 }  { coefs_stream_write fifo_port_we 1 1 }  { coefs_stream_num_data_valid fifo_status_num_data_valid 0 32 }  { coefs_stream_fifo_cap fifo_update 0 32 } } }
	 { m_axi {  { m_axi_msrc_0_AWVALID VALID 1 1 }  { m_axi_msrc_0_AWREADY READY 0 1 }  { m_axi_msrc_0_AWADDR ADDR 1 64 }  { m_axi_msrc_0_AWID ID 1 1 }  { m_axi_msrc_0_AWLEN SIZE 1 32 }  { m_axi_msrc_0_AWSIZE BURST 1 3 }  { m_axi_msrc_0_AWBURST LOCK 1 2 }  { m_axi_msrc_0_AWLOCK CACHE 1 2 }  { m_axi_msrc_0_AWCACHE PROT 1 4 }  { m_axi_msrc_0_AWPROT QOS 1 3 }  { m_axi_msrc_0_AWQOS REGION 1 4 }  { m_axi_msrc_0_AWREGION USER 1 4 }  { m_axi_msrc_0_AWUSER DATA 1 1 }  { m_axi_msrc_0_WVALID VALID 1 1 }  { m_axi_msrc_0_WREADY READY 0 1 }  { m_axi_msrc_0_WDATA FIFONUM 1 8 }  { m_axi_msrc_0_WSTRB STRB 1 1 }  { m_axi_msrc_0_WLAST LAST 1 1 }  { m_axi_msrc_0_WID ID 1 1 }  { m_axi_msrc_0_WUSER DATA 1 1 }  { m_axi_msrc_0_ARVALID VALID 1 1 }  { m_axi_msrc_0_ARREADY READY 0 1 }  { m_axi_msrc_0_ARADDR ADDR 1 64 }  { m_axi_msrc_0_ARID ID 1 1 }  { m_axi_msrc_0_ARLEN SIZE 1 32 }  { m_axi_msrc_0_ARSIZE BURST 1 3 }  { m_axi_msrc_0_ARBURST LOCK 1 2 }  { m_axi_msrc_0_ARLOCK CACHE 1 2 }  { m_axi_msrc_0_ARCACHE PROT 1 4 }  { m_axi_msrc_0_ARPROT QOS 1 3 }  { m_axi_msrc_0_ARQOS REGION 1 4 }  { m_axi_msrc_0_ARREGION USER 1 4 }  { m_axi_msrc_0_ARUSER DATA 1 1 }  { m_axi_msrc_0_RVALID VALID 0 1 }  { m_axi_msrc_0_RREADY READY 1 1 }  { m_axi_msrc_0_RDATA FIFONUM 0 8 }  { m_axi_msrc_0_RLAST LAST 0 1 }  { m_axi_msrc_0_RID ID 0 1 }  { m_axi_msrc_0_RFIFONUM LEN 0 11 }  { m_axi_msrc_0_RUSER DATA 0 1 }  { m_axi_msrc_0_RRESP RESP 0 2 }  { m_axi_msrc_0_BVALID VALID 0 1 }  { m_axi_msrc_0_BREADY READY 1 1 }  { m_axi_msrc_0_BRESP RESP 0 2 }  { m_axi_msrc_0_BID ID 0 1 }  { m_axi_msrc_0_BUSER DATA 0 1 } } }
	src { ap_none {  { src in_data 0 64 } } }
	pixel_stream { ap_fifo {  { pixel_stream_din fifo_data_in 1 8 }  { pixel_stream_full_n fifo_status 0 1 }  { pixel_stream_write fifo_port_we 1 1 }  { pixel_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { pixel_stream_fifo_cap fifo_update 0 3 } } }
	height_c2 { ap_fifo {  { height_c2_din fifo_data_in 1 32 }  { height_c2_full_n fifo_status 0 1 }  { height_c2_write fifo_port_we 1 1 }  { height_c2_num_data_valid fifo_status_num_data_valid 0 3 }  { height_c2_fifo_cap fifo_update 0 3 } } }
	width_c4 { ap_fifo {  { width_c4_din fifo_data_in 1 32 }  { width_c4_full_n fifo_status 0 1 }  { width_c4_write fifo_port_we 1 1 }  { width_c4_num_data_valid fifo_status_num_data_valid 0 3 }  { width_c4_fifo_cap fifo_update 0 3 } } }
}
