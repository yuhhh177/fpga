set moduleName Filter2D_Pipeline_Loop1_Loop2
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type loop_auto_rewind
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
set C_modelName {Filter2D_Pipeline_Loop1_Loop2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ window_stream int 72 regular {fifo 0 volatile }  }
	{ conv40_2_1 int 8 regular  }
	{ conv40 int 8 regular  }
	{ conv40_2 int 8 regular  }
	{ conv40_1_1 int 8 regular  }
	{ conv40_1 int 8 regular  }
	{ conv40_1_2 int 8 regular  }
	{ conv40_112 int 8 regular  }
	{ conv40_219 int 8 regular  }
	{ conv40_2_2 int 8 regular  }
	{ output_stream int 8 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "window_stream", "interface" : "fifo", "bitwidth" : 72, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_2_1", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_2", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_1_1", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_1", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_1_2", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_112", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_219", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "conv40_2_2", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "output_stream", "interface" : "fifo", "bitwidth" : 8, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 25
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ window_stream_dout sc_in sc_lv 72 signal 0 } 
	{ window_stream_empty_n sc_in sc_logic 1 signal 0 } 
	{ window_stream_read sc_out sc_logic 1 signal 0 } 
	{ window_stream_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ window_stream_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ output_stream_din sc_out sc_lv 8 signal 10 } 
	{ output_stream_full_n sc_in sc_logic 1 signal 10 } 
	{ output_stream_write sc_out sc_logic 1 signal 10 } 
	{ output_stream_num_data_valid sc_in sc_lv 32 signal 10 } 
	{ output_stream_fifo_cap sc_in sc_lv 32 signal 10 } 
	{ conv40_2_1 sc_in sc_lv 8 signal 1 } 
	{ conv40 sc_in sc_lv 8 signal 2 } 
	{ conv40_2 sc_in sc_lv 8 signal 3 } 
	{ conv40_1_1 sc_in sc_lv 8 signal 4 } 
	{ conv40_1 sc_in sc_lv 8 signal 5 } 
	{ conv40_1_2 sc_in sc_lv 8 signal 6 } 
	{ conv40_112 sc_in sc_lv 8 signal 7 } 
	{ conv40_219 sc_in sc_lv 8 signal 8 } 
	{ conv40_2_2 sc_in sc_lv 8 signal 9 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "window_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":72, "type": "signal", "bundle":{"name": "window_stream", "role": "dout" }} , 
 	{ "name": "window_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "window_stream", "role": "empty_n" }} , 
 	{ "name": "window_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "window_stream", "role": "read" }} , 
 	{ "name": "window_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "window_stream", "role": "num_data_valid" }} , 
 	{ "name": "window_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "window_stream", "role": "fifo_cap" }} , 
 	{ "name": "output_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "output_stream", "role": "din" }} , 
 	{ "name": "output_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "output_stream", "role": "full_n" }} , 
 	{ "name": "output_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "output_stream", "role": "write" }} , 
 	{ "name": "output_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "output_stream", "role": "num_data_valid" }} , 
 	{ "name": "output_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "output_stream", "role": "fifo_cap" }} , 
 	{ "name": "conv40_2_1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_2_1", "role": "default" }} , 
 	{ "name": "conv40", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40", "role": "default" }} , 
 	{ "name": "conv40_2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_2", "role": "default" }} , 
 	{ "name": "conv40_1_1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_1_1", "role": "default" }} , 
 	{ "name": "conv40_1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_1", "role": "default" }} , 
 	{ "name": "conv40_1_2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_1_2", "role": "default" }} , 
 	{ "name": "conv40_112", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_112", "role": "default" }} , 
 	{ "name": "conv40_219", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_219", "role": "default" }} , 
 	{ "name": "conv40_2_2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "conv40_2_2", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_8ns_8s_16_1_1_U46", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_8ns_8s_16_1_1_U47", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_8ns_8s_16_1_1_U48", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_8ns_8s_16_1_1_U49", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_8ns_8s_16s_16_4_1_U50", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_8ns_8s_16s_16_4_1_U51", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_8ns_8s_16s_16_4_1_U52", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_8ns_8s_16s_16_4_1_U53", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_8ns_8s_16ns_16_4_1_U54", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		output_stream {Type O LastRead -1 FirstWrite 7}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "15884", "Max" : "15884"}
	, {"Name" : "Interval", "Min" : "15884", "Max" : "15884"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	window_stream { ap_fifo {  { window_stream_dout fifo_data_in 0 72 }  { window_stream_empty_n fifo_status 0 1 }  { window_stream_read fifo_port_we 1 1 }  { window_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { window_stream_fifo_cap fifo_update 0 3 } } }
	conv40_2_1 { ap_none {  { conv40_2_1 in_data 0 8 } } }
	conv40 { ap_none {  { conv40 in_data 0 8 } } }
	conv40_2 { ap_none {  { conv40_2 in_data 0 8 } } }
	conv40_1_1 { ap_none {  { conv40_1_1 in_data 0 8 } } }
	conv40_1 { ap_none {  { conv40_1 in_data 0 8 } } }
	conv40_1_2 { ap_none {  { conv40_1_2 in_data 0 8 } } }
	conv40_112 { ap_none {  { conv40_112 in_data 0 8 } } }
	conv40_219 { ap_none {  { conv40_219 in_data 0 8 } } }
	conv40_2_2 { ap_none {  { conv40_2_2 in_data 0 8 } } }
	output_stream { ap_fifo {  { output_stream_din fifo_data_in 1 8 }  { output_stream_full_n fifo_status 0 1 }  { output_stream_write fifo_port_we 1 1 }  { output_stream_num_data_valid fifo_status_num_data_valid 0 32 }  { output_stream_fifo_cap fifo_update 0 32 } } }
}
