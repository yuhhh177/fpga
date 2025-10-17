set moduleName filter2d_accel
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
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
set C_modelName {filter2d_accel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict kernel { MEM_WIDTH 8 MEM_SIZE 9 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ msrc int 8 regular {axi_master 2}  }
	{ kernel int 8 regular {axi_slave 0}  }
	{ height int 32 regular {axi_slave 0}  }
	{ width int 32 regular {axi_slave 0}  }
	{ src int 64 regular {axi_slave 0}  }
	{ dst int 64 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "msrc", "interface" : "axi_master", "bitwidth" : 8, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "src","offset": { "type": "dynamic","port_name": "src","bundle": "CTRL"},"direction": "READONLY"},{"cName": "dst","offset": { "type": "dynamic","port_name": "dst","bundle": "CTRL"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "kernel", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_memory","bitwidth" : 8, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":31}} , 
 	{ "Name" : "height", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":32}, "offset_end" : {"in":39}} , 
 	{ "Name" : "width", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":40}, "offset_end" : {"in":47}} , 
 	{ "Name" : "src", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":48}, "offset_end" : {"in":59}} , 
 	{ "Name" : "dst", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":60}, "offset_end" : {"in":71}} ]}
# RTL Port declarations: 
set portNum 65
set portList { 
	{ s_axi_CTRL_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWADDR sc_in sc_lv 7 signal -1 } 
	{ s_axi_CTRL_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_CTRL_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_CTRL_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARADDR sc_in sc_lv 7 signal -1 } 
	{ s_axi_CTRL_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_CTRL_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_CTRL_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
	{ m_axi_msrc_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_msrc_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_msrc_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_msrc_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_msrc_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_msrc_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_msrc_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_msrc_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_msrc_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_msrc_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_msrc_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_msrc_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_msrc_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_msrc_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_msrc_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_msrc_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_msrc_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_msrc_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_msrc_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_msrc_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_msrc_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_msrc_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_msrc_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_msrc_BUSER sc_in sc_lv 1 signal 0 } 
}
set NewPortList {[ 
	{ "name": "s_axi_CTRL_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "CTRL", "role": "AWADDR" },"address":[{"name":"filter2d_accel","role":"start","value":"0","valid_bit":"0"},{"name":"filter2d_accel","role":"continue","value":"0","valid_bit":"4"},{"name":"filter2d_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"kernel","role":"data","value":"16"},{"name":"height","role":"data","value":"32"},{"name":"width","role":"data","value":"40"},{"name":"src","role":"data","value":"48"},{"name":"dst","role":"data","value":"60"}] },
	{ "name": "s_axi_CTRL_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWVALID" } },
	{ "name": "s_axi_CTRL_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWREADY" } },
	{ "name": "s_axi_CTRL_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WVALID" } },
	{ "name": "s_axi_CTRL_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WREADY" } },
	{ "name": "s_axi_CTRL_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "WDATA" } },
	{ "name": "s_axi_CTRL_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "CTRL", "role": "WSTRB" } },
	{ "name": "s_axi_CTRL_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "CTRL", "role": "ARADDR" },"address":[{"name":"filter2d_accel","role":"start","value":"0","valid_bit":"0"},{"name":"filter2d_accel","role":"done","value":"0","valid_bit":"1"},{"name":"filter2d_accel","role":"idle","value":"0","valid_bit":"2"},{"name":"filter2d_accel","role":"ready","value":"0","valid_bit":"3"},{"name":"filter2d_accel","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_CTRL_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARVALID" } },
	{ "name": "s_axi_CTRL_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARREADY" } },
	{ "name": "s_axi_CTRL_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RVALID" } },
	{ "name": "s_axi_CTRL_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RREADY" } },
	{ "name": "s_axi_CTRL_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "RDATA" } },
	{ "name": "s_axi_CTRL_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "RRESP" } },
	{ "name": "s_axi_CTRL_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BVALID" } },
	{ "name": "s_axi_CTRL_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BREADY" } },
	{ "name": "s_axi_CTRL_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_msrc_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "AWVALID" }} , 
 	{ "name": "m_axi_msrc_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "AWREADY" }} , 
 	{ "name": "m_axi_msrc_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "msrc", "role": "AWADDR" }} , 
 	{ "name": "m_axi_msrc_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "AWID" }} , 
 	{ "name": "m_axi_msrc_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "msrc", "role": "AWLEN" }} , 
 	{ "name": "m_axi_msrc_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_msrc_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "AWBURST" }} , 
 	{ "name": "m_axi_msrc_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_msrc_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_msrc_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "AWPROT" }} , 
 	{ "name": "m_axi_msrc_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "AWQOS" }} , 
 	{ "name": "m_axi_msrc_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "AWREGION" }} , 
 	{ "name": "m_axi_msrc_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "AWUSER" }} , 
 	{ "name": "m_axi_msrc_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "WVALID" }} , 
 	{ "name": "m_axi_msrc_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "WREADY" }} , 
 	{ "name": "m_axi_msrc_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "msrc", "role": "WDATA" }} , 
 	{ "name": "m_axi_msrc_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "WSTRB" }} , 
 	{ "name": "m_axi_msrc_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "WLAST" }} , 
 	{ "name": "m_axi_msrc_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "WID" }} , 
 	{ "name": "m_axi_msrc_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "WUSER" }} , 
 	{ "name": "m_axi_msrc_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "ARVALID" }} , 
 	{ "name": "m_axi_msrc_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "ARREADY" }} , 
 	{ "name": "m_axi_msrc_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "msrc", "role": "ARADDR" }} , 
 	{ "name": "m_axi_msrc_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "ARID" }} , 
 	{ "name": "m_axi_msrc_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "msrc", "role": "ARLEN" }} , 
 	{ "name": "m_axi_msrc_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_msrc_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "ARBURST" }} , 
 	{ "name": "m_axi_msrc_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_msrc_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_msrc_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msrc", "role": "ARPROT" }} , 
 	{ "name": "m_axi_msrc_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "ARQOS" }} , 
 	{ "name": "m_axi_msrc_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "msrc", "role": "ARREGION" }} , 
 	{ "name": "m_axi_msrc_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "ARUSER" }} , 
 	{ "name": "m_axi_msrc_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "RVALID" }} , 
 	{ "name": "m_axi_msrc_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "RREADY" }} , 
 	{ "name": "m_axi_msrc_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "msrc", "role": "RDATA" }} , 
 	{ "name": "m_axi_msrc_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "RLAST" }} , 
 	{ "name": "m_axi_msrc_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "RID" }} , 
 	{ "name": "m_axi_msrc_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "RUSER" }} , 
 	{ "name": "m_axi_msrc_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "RRESP" }} , 
 	{ "name": "m_axi_msrc_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "BVALID" }} , 
 	{ "name": "m_axi_msrc_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "BREADY" }} , 
 	{ "name": "m_axi_msrc_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "msrc", "role": "BRESP" }} , 
 	{ "name": "m_axi_msrc_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "BID" }} , 
 	{ "name": "m_axi_msrc_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "msrc", "role": "BUSER" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "10", "16", "30", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49"],
		"CDFG" : "filter2d_accel",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15910", "EstimateLatencyMax" : "16531",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "3", "Name" : "entry_proc_U0"},
			{"ID" : "4", "Name" : "ReadFromMem_U0"}],
		"OutputProcess" : [
			{"ID" : "30", "Name" : "WriteToMem_U0"}],
		"Port" : [
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "ReadFromMem_U0", "Port" : "msrc"},
					{"ID" : "30", "SubInstance" : "WriteToMem_U0", "Port" : "msrc"}]},
			{"Name" : "kernel", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "ReadFromMem_U0", "Port" : "kernel"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "src", "Type" : "None", "Direction" : "I"},
			{"Name" : "dst", "Type" : "None", "Direction" : "I"},
			{"Name" : "col_ptr", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "10", "SubInstance" : "Window2D_U0", "Port" : "col_ptr"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CTRL_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.msrc_m_axi_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.entry_proc_U0", "Parent" : "0",
		"CDFG" : "entry_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "dst", "Type" : "None", "Direction" : "I"},
			{"Name" : "dst_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["30"], "DependentChan" : "36", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "dst_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0", "Parent" : "0", "Child" : ["5", "7", "9"],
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
					{"ID" : "5", "SubInstance" : "grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Port" : "kernel", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "coefs_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "37", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Port" : "coefs_stream", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "msrc_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_ReadFromMem_Pipeline_read_image_fu_156", "Port" : "msrc", "Inst_start_state" : "12", "Inst_end_state" : "13"}]},
			{"Name" : "src", "Type" : "None", "Direction" : "I"},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["10"], "DependentChan" : "38", "DependentChanDepth" : "2", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_ReadFromMem_Pipeline_read_image_fu_156", "Port" : "pixel_stream", "Inst_start_state" : "12", "Inst_end_state" : "13"}]},
			{"Name" : "height_c2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["10"], "DependentChan" : "39", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c4", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["10"], "DependentChan" : "40", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c4_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0.grp_ReadFromMem_Pipeline_read_coefs_fu_148", "Parent" : "4", "Child" : ["6"],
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
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0.grp_ReadFromMem_Pipeline_read_coefs_fu_148.flow_control_loop_pipe_sequential_init_U", "Parent" : "5"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0.grp_ReadFromMem_Pipeline_read_image_fu_156", "Parent" : "4", "Child" : ["8"],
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
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0.grp_ReadFromMem_Pipeline_read_image_fu_156.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.ReadFromMem_U0.mul_26s_26s_26_1_1_U9", "Parent" : "4"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Window2D_U0", "Parent" : "0", "Child" : ["11", "15"],
		"CDFG" : "Window2D",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "8", "EstimateLatencyMax" : "16521",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_Window2D_U0_U",
		"Port" : [
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "40", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "39", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "38", "DependentChanDepth" : "2", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_Window2D_Pipeline_update_window_fu_116", "Port" : "pixel_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "window_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "41", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_Window2D_Pipeline_update_window_fu_116", "Port" : "window_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "height_c1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "42", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "43", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "col_ptr", "Type" : "OVld", "Direction" : "IO"}]},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.Window2D_U0.grp_Window2D_Pipeline_update_window_fu_116", "Parent" : "10", "Child" : ["12", "13", "14"],
		"CDFG" : "Window2D_Pipeline_update_window",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "16516",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "col_ptr_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "num_pixels", "Type" : "None", "Direction" : "I"},
			{"Name" : "sub", "Type" : "None", "Direction" : "I"},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "pixel_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "ramp_up", "Type" : "None", "Direction" : "I"},
			{"Name" : "window_stream", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "window_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "storemerge6_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_window", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Window2D_U0.grp_Window2D_Pipeline_update_window_fu_116.LineBuffer_1_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Window2D_U0.grp_Window2D_Pipeline_update_window_fu_116.LineBuffer_U", "Parent" : "11"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Window2D_U0.grp_Window2D_Pipeline_update_window_fu_116.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.Window2D_U0.mul_32s_32s_32_2_1_U28", "Parent" : "10"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0", "Parent" : "0", "Child" : ["17", "19"],
		"CDFG" : "Filter2D",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15899", "EstimateLatencyMax" : "15899",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_Filter2D_U0_U",
		"Port" : [
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["10"], "DependentChan" : "43", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["10"], "DependentChan" : "42", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "coefs_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "37", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "grp_Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1_fu_148", "Port" : "coefs_stream", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "window_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["10"], "DependentChan" : "41", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "19", "SubInstance" : "grp_Filter2D_Pipeline_Loop1_Loop2_fu_163", "Port" : "window_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "output_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["30"], "DependentChan" : "44", "DependentChanDepth" : "64", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "19", "SubInstance" : "grp_Filter2D_Pipeline_Loop1_Loop2_fu_163", "Port" : "output_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "height_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["30"], "DependentChan" : "45", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["30"], "DependentChan" : "46", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1_fu_148", "Parent" : "16", "Child" : ["18"],
		"CDFG" : "Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1",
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
			{"Name" : "coefs_stream", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "coefs_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out3", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out4", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out5", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out6", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out7", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out8", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "load_coefs_VITIS_LOOP_152_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1_fu_148.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163", "Parent" : "16", "Child" : ["20", "21", "22", "23", "24", "25", "26", "27", "28", "29"],
		"CDFG" : "Filter2D_Pipeline_Loop1_Loop2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15884", "EstimateLatencyMax" : "15884",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "window_stream", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "window_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "conv40_2_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_1_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_1_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_112", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_219", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv40_2_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "output_stream", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "output_stream_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "Loop1_Loop2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mul_8ns_8s_16_1_1_U46", "Parent" : "19"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mul_8ns_8s_16_1_1_U47", "Parent" : "19"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mul_8ns_8s_16_1_1_U48", "Parent" : "19"},
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mul_8ns_8s_16_1_1_U49", "Parent" : "19"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mac_muladd_8ns_8s_16s_16_4_1_U50", "Parent" : "19"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mac_muladd_8ns_8s_16s_16_4_1_U51", "Parent" : "19"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mac_muladd_8ns_8s_16s_16_4_1_U52", "Parent" : "19"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mac_muladd_8ns_8s_16s_16_4_1_U53", "Parent" : "19"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.mac_muladd_8ns_8s_16ns_16_4_1_U54", "Parent" : "19"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.Filter2D_U0.grp_Filter2D_Pipeline_Loop1_Loop2_fu_163.flow_control_loop_pipe_sequential_init_U", "Parent" : "19"},
	{"ID" : "30", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0", "Parent" : "0", "Child" : ["31", "35"],
		"CDFG" : "WriteToMem",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "15888",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "3",
		"StartFifo" : "start_for_WriteToMem_U0_U",
		"Port" : [
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["16"], "DependentChan" : "46", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["16"], "DependentChan" : "45", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "output_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["16"], "DependentChan" : "44", "DependentChanDepth" : "64", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "grp_WriteToMem_Pipeline_write_image_fu_94", "Port" : "output_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "grp_WriteToMem_Pipeline_write_image_fu_94", "Port" : "msrc", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "dst", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "36", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "dst_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0.grp_WriteToMem_Pipeline_write_image_fu_94", "Parent" : "30", "Child" : ["32", "33", "34"],
		"CDFG" : "WriteToMem_Pipeline_write_image",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "15884",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul", "Type" : "None", "Direction" : "I"},
			{"Name" : "output_stream", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "output_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "dst_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "msrc", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "msrc_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "msrc_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "msrc_blk_n_B", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "write_image", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0.grp_WriteToMem_Pipeline_write_image_fu_94.printint_U76", "Parent" : "31"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0.grp_WriteToMem_Pipeline_write_image_fu_94.printint_U77", "Parent" : "31"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0.grp_WriteToMem_Pipeline_write_image_fu_94.flow_control_loop_pipe_sequential_init_U", "Parent" : "31"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.WriteToMem_U0.mul_32s_32s_32_2_1_U83", "Parent" : "30"},
	{"ID" : "36", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dst_c_U", "Parent" : "0"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.coefs_stream_U", "Parent" : "0"},
	{"ID" : "38", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pixel_stream_U", "Parent" : "0"},
	{"ID" : "39", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.height_c2_U", "Parent" : "0"},
	{"ID" : "40", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.width_c4_U", "Parent" : "0"},
	{"ID" : "41", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.window_stream_U", "Parent" : "0"},
	{"ID" : "42", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.height_c1_U", "Parent" : "0"},
	{"ID" : "43", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.width_c3_U", "Parent" : "0"},
	{"ID" : "44", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.output_stream_U", "Parent" : "0"},
	{"ID" : "45", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.height_c_U", "Parent" : "0"},
	{"ID" : "46", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.width_c_U", "Parent" : "0"},
	{"ID" : "47", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_WriteToMem_U0_U", "Parent" : "0"},
	{"ID" : "48", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_Window2D_U0_U", "Parent" : "0"},
	{"ID" : "49", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_Filter2D_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	filter2d_accel {
		msrc {Type IO LastRead 3 FirstWrite -1}
		kernel {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		src {Type I LastRead 0 FirstWrite -1}
		dst {Type I LastRead 0 FirstWrite -1}
		col_ptr {Type IO LastRead -1 FirstWrite -1}}
	entry_proc {
		dst {Type I LastRead 0 FirstWrite -1}
		dst_c {Type O LastRead -1 FirstWrite 0}}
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
		pixel_stream {Type O LastRead -1 FirstWrite 2}}
	Window2D {
		width {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		pixel_stream {Type I LastRead 2 FirstWrite -1}
		window_stream {Type O LastRead -1 FirstWrite 2}
		height_c1 {Type O LastRead -1 FirstWrite 0}
		width_c3 {Type O LastRead -1 FirstWrite 0}
		col_ptr {Type IO LastRead -1 FirstWrite -1}}
	Window2D_Pipeline_update_window {
		col_ptr_load {Type I LastRead 0 FirstWrite -1}
		num_pixels {Type I LastRead 0 FirstWrite -1}
		sub {Type I LastRead 0 FirstWrite -1}
		pixel_stream {Type I LastRead 2 FirstWrite -1}
		ramp_up {Type I LastRead 0 FirstWrite -1}
		window_stream {Type O LastRead -1 FirstWrite 2}
		storemerge6_out {Type O LastRead -1 FirstWrite 2}}
	Filter2D {
		width {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		coefs_stream {Type I LastRead 1 FirstWrite -1}
		window_stream {Type I LastRead 1 FirstWrite -1}
		output_stream {Type O LastRead -1 FirstWrite 7}
		height_c {Type O LastRead -1 FirstWrite 0}
		width_c {Type O LastRead -1 FirstWrite 0}}
	Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1 {
		coefs_stream {Type I LastRead 1 FirstWrite -1}
		p_out {Type O LastRead -1 FirstWrite 0}
		p_out1 {Type O LastRead -1 FirstWrite 0}
		p_out2 {Type O LastRead -1 FirstWrite 0}
		p_out3 {Type O LastRead -1 FirstWrite 0}
		p_out4 {Type O LastRead -1 FirstWrite 0}
		p_out5 {Type O LastRead -1 FirstWrite 0}
		p_out6 {Type O LastRead -1 FirstWrite 0}
		p_out7 {Type O LastRead -1 FirstWrite 0}
		p_out8 {Type O LastRead -1 FirstWrite 0}}
	Filter2D_Pipeline_Loop1_Loop2 {
		window_stream {Type I LastRead 1 FirstWrite -1}
		conv40_2_1 {Type I LastRead 0 FirstWrite -1}
		conv40 {Type I LastRead 0 FirstWrite -1}
		conv40_2 {Type I LastRead 0 FirstWrite -1}
		conv40_1_1 {Type I LastRead 0 FirstWrite -1}
		conv40_1 {Type I LastRead 0 FirstWrite -1}
		conv40_1_2 {Type I LastRead 0 FirstWrite -1}
		conv40_112 {Type I LastRead 0 FirstWrite -1}
		conv40_219 {Type I LastRead 0 FirstWrite -1}
		conv40_2_2 {Type I LastRead 0 FirstWrite -1}
		output_stream {Type O LastRead -1 FirstWrite 7}}
	WriteToMem {
		width {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		output_stream {Type I LastRead 1 FirstWrite -1}
		msrc {Type O LastRead 3 FirstWrite 2}
		dst {Type I LastRead 0 FirstWrite -1}}
	WriteToMem_Pipeline_write_image {
		mul {Type I LastRead 0 FirstWrite -1}
		output_stream {Type I LastRead 1 FirstWrite -1}
		dst_1 {Type I LastRead 0 FirstWrite -1}
		msrc {Type O LastRead 3 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "15910", "Max" : "16531"}
	, {"Name" : "Interval", "Min" : "15900", "Max" : "16522"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	msrc { m_axi {  { m_axi_msrc_AWVALID VALID 1 1 }  { m_axi_msrc_AWREADY READY 0 1 }  { m_axi_msrc_AWADDR ADDR 1 64 }  { m_axi_msrc_AWID ID 1 1 }  { m_axi_msrc_AWLEN SIZE 1 8 }  { m_axi_msrc_AWSIZE BURST 1 3 }  { m_axi_msrc_AWBURST LOCK 1 2 }  { m_axi_msrc_AWLOCK CACHE 1 2 }  { m_axi_msrc_AWCACHE PROT 1 4 }  { m_axi_msrc_AWPROT QOS 1 3 }  { m_axi_msrc_AWQOS REGION 1 4 }  { m_axi_msrc_AWREGION USER 1 4 }  { m_axi_msrc_AWUSER DATA 1 1 }  { m_axi_msrc_WVALID VALID 1 1 }  { m_axi_msrc_WREADY READY 0 1 }  { m_axi_msrc_WDATA FIFONUM 1 32 }  { m_axi_msrc_WSTRB STRB 1 4 }  { m_axi_msrc_WLAST LAST 1 1 }  { m_axi_msrc_WID ID 1 1 }  { m_axi_msrc_WUSER DATA 1 1 }  { m_axi_msrc_ARVALID VALID 1 1 }  { m_axi_msrc_ARREADY READY 0 1 }  { m_axi_msrc_ARADDR ADDR 1 64 }  { m_axi_msrc_ARID ID 1 1 }  { m_axi_msrc_ARLEN SIZE 1 8 }  { m_axi_msrc_ARSIZE BURST 1 3 }  { m_axi_msrc_ARBURST LOCK 1 2 }  { m_axi_msrc_ARLOCK CACHE 1 2 }  { m_axi_msrc_ARCACHE PROT 1 4 }  { m_axi_msrc_ARPROT QOS 1 3 }  { m_axi_msrc_ARQOS REGION 1 4 }  { m_axi_msrc_ARREGION USER 1 4 }  { m_axi_msrc_ARUSER DATA 1 1 }  { m_axi_msrc_RVALID VALID 0 1 }  { m_axi_msrc_RREADY READY 1 1 }  { m_axi_msrc_RDATA FIFONUM 0 32 }  { m_axi_msrc_RLAST LAST 0 1 }  { m_axi_msrc_RID ID 0 1 }  { m_axi_msrc_RUSER DATA 0 1 }  { m_axi_msrc_RRESP RESP 0 2 }  { m_axi_msrc_BVALID VALID 0 1 }  { m_axi_msrc_BREADY READY 1 1 }  { m_axi_msrc_BRESP RESP 0 2 }  { m_axi_msrc_BID ID 0 1 }  { m_axi_msrc_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict msrc { CHANNEL_NUM 0 BUNDLE msrc NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ msrc 1 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ msrc 1 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
