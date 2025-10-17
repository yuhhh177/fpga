set moduleName Window2D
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
set C_modelName {Window2D}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ width int 32 regular {fifo 0}  }
	{ height int 32 regular {fifo 0}  }
	{ pixel_stream int 8 regular {fifo 0 volatile }  }
	{ window_stream int 72 regular {fifo 1 volatile }  }
	{ height_c1 int 32 regular {fifo 1}  }
	{ width_c3 int 32 regular {fifo 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "width", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "height", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "pixel_stream", "interface" : "fifo", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "window_stream", "interface" : "fifo", "bitwidth" : 72, "direction" : "WRITEONLY"} , 
 	{ "Name" : "height_c1", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "width_c3", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 37
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ width_dout sc_in sc_lv 32 signal 0 } 
	{ width_empty_n sc_in sc_logic 1 signal 0 } 
	{ width_read sc_out sc_logic 1 signal 0 } 
	{ width_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ width_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ height_dout sc_in sc_lv 32 signal 1 } 
	{ height_empty_n sc_in sc_logic 1 signal 1 } 
	{ height_read sc_out sc_logic 1 signal 1 } 
	{ height_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ height_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ pixel_stream_dout sc_in sc_lv 8 signal 2 } 
	{ pixel_stream_empty_n sc_in sc_logic 1 signal 2 } 
	{ pixel_stream_read sc_out sc_logic 1 signal 2 } 
	{ pixel_stream_num_data_valid sc_in sc_lv 3 signal 2 } 
	{ pixel_stream_fifo_cap sc_in sc_lv 3 signal 2 } 
	{ window_stream_din sc_out sc_lv 72 signal 3 } 
	{ window_stream_full_n sc_in sc_logic 1 signal 3 } 
	{ window_stream_write sc_out sc_logic 1 signal 3 } 
	{ window_stream_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ window_stream_fifo_cap sc_in sc_lv 3 signal 3 } 
	{ height_c1_din sc_out sc_lv 32 signal 4 } 
	{ height_c1_full_n sc_in sc_logic 1 signal 4 } 
	{ height_c1_write sc_out sc_logic 1 signal 4 } 
	{ height_c1_num_data_valid sc_in sc_lv 3 signal 4 } 
	{ height_c1_fifo_cap sc_in sc_lv 3 signal 4 } 
	{ width_c3_din sc_out sc_lv 32 signal 5 } 
	{ width_c3_full_n sc_in sc_logic 1 signal 5 } 
	{ width_c3_write sc_out sc_logic 1 signal 5 } 
	{ width_c3_num_data_valid sc_in sc_lv 3 signal 5 } 
	{ width_c3_fifo_cap sc_in sc_lv 3 signal 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "width_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "width", "role": "dout" }} , 
 	{ "name": "width_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width", "role": "empty_n" }} , 
 	{ "name": "width_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width", "role": "read" }} , 
 	{ "name": "width_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width", "role": "num_data_valid" }} , 
 	{ "name": "width_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width", "role": "fifo_cap" }} , 
 	{ "name": "height_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "height", "role": "dout" }} , 
 	{ "name": "height_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height", "role": "empty_n" }} , 
 	{ "name": "height_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height", "role": "read" }} , 
 	{ "name": "height_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height", "role": "num_data_valid" }} , 
 	{ "name": "height_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height", "role": "fifo_cap" }} , 
 	{ "name": "pixel_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pixel_stream", "role": "dout" }} , 
 	{ "name": "pixel_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pixel_stream", "role": "empty_n" }} , 
 	{ "name": "pixel_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pixel_stream", "role": "read" }} , 
 	{ "name": "pixel_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pixel_stream", "role": "num_data_valid" }} , 
 	{ "name": "pixel_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pixel_stream", "role": "fifo_cap" }} , 
 	{ "name": "window_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":72, "type": "signal", "bundle":{"name": "window_stream", "role": "din" }} , 
 	{ "name": "window_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "window_stream", "role": "full_n" }} , 
 	{ "name": "window_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "window_stream", "role": "write" }} , 
 	{ "name": "window_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "window_stream", "role": "num_data_valid" }} , 
 	{ "name": "window_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "window_stream", "role": "fifo_cap" }} , 
 	{ "name": "height_c1_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "height_c1", "role": "din" }} , 
 	{ "name": "height_c1_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height_c1", "role": "full_n" }} , 
 	{ "name": "height_c1_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "height_c1", "role": "write" }} , 
 	{ "name": "height_c1_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height_c1", "role": "num_data_valid" }} , 
 	{ "name": "height_c1_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "height_c1", "role": "fifo_cap" }} , 
 	{ "name": "width_c3_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "width_c3", "role": "din" }} , 
 	{ "name": "width_c3_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width_c3", "role": "full_n" }} , 
 	{ "name": "width_c3_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "width_c3", "role": "write" }} , 
 	{ "name": "width_c3_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width_c3", "role": "num_data_valid" }} , 
 	{ "name": "width_c3_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "width_c3", "role": "fifo_cap" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "5"],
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
		"Port" : [
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "pixel_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_Window2D_Pipeline_update_window_fu_116", "Port" : "pixel_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "window_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_Window2D_Pipeline_update_window_fu_116", "Port" : "window_stream", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "height_c1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "col_ptr", "Type" : "OVld", "Direction" : "IO"}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_Window2D_Pipeline_update_window_fu_116", "Parent" : "0", "Child" : ["2", "3", "4"],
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
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_Window2D_Pipeline_update_window_fu_116.LineBuffer_1_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_Window2D_Pipeline_update_window_fu_116.LineBuffer_U", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_Window2D_Pipeline_update_window_fu_116.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_32s_32s_32_2_1_U28", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		storemerge6_out {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "8", "Max" : "16521"}
	, {"Name" : "Interval", "Min" : "8", "Max" : "16521"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	width { ap_fifo {  { width_dout fifo_data_in 0 32 }  { width_empty_n fifo_status 0 1 }  { width_read fifo_port_we 1 1 }  { width_num_data_valid fifo_status_num_data_valid 0 3 }  { width_fifo_cap fifo_update 0 3 } } }
	height { ap_fifo {  { height_dout fifo_data_in 0 32 }  { height_empty_n fifo_status 0 1 }  { height_read fifo_port_we 1 1 }  { height_num_data_valid fifo_status_num_data_valid 0 3 }  { height_fifo_cap fifo_update 0 3 } } }
	pixel_stream { ap_fifo {  { pixel_stream_dout fifo_data_in 0 8 }  { pixel_stream_empty_n fifo_status 0 1 }  { pixel_stream_read fifo_port_we 1 1 }  { pixel_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { pixel_stream_fifo_cap fifo_update 0 3 } } }
	window_stream { ap_fifo {  { window_stream_din fifo_data_in 1 72 }  { window_stream_full_n fifo_status 0 1 }  { window_stream_write fifo_port_we 1 1 }  { window_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { window_stream_fifo_cap fifo_update 0 3 } } }
	height_c1 { ap_fifo {  { height_c1_din fifo_data_in 1 32 }  { height_c1_full_n fifo_status 0 1 }  { height_c1_write fifo_port_we 1 1 }  { height_c1_num_data_valid fifo_status_num_data_valid 0 3 }  { height_c1_fifo_cap fifo_update 0 3 } } }
	width_c3 { ap_fifo {  { width_c3_din fifo_data_in 1 32 }  { width_c3_full_n fifo_status 0 1 }  { width_c3_write fifo_port_we 1 1 }  { width_c3_num_data_valid fifo_status_num_data_valid 0 3 }  { width_c3_fifo_cap fifo_update 0 3 } } }
}
