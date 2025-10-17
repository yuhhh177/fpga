set ModuleHierarchy {[{
"Name" : "filter2d_accel","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "entry_proc_U0","ID" : "1","Type" : "sequential"},
	{"Name" : "ReadFromMem_U0","ID" : "2","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_ReadFromMem_Pipeline_read_coefs_fu_148","ID" : "3","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "read_coefs","ID" : "4","Type" : "pipeline"},]},
		{"Name" : "grp_ReadFromMem_Pipeline_read_image_fu_156","ID" : "5","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "read_image","ID" : "6","Type" : "pipeline"},]},]},
	{"Name" : "Window2D_U0","ID" : "7","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_Window2D_Pipeline_update_window_fu_116","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "update_window","ID" : "9","Type" : "pipeline"},]},]},
	{"Name" : "Filter2D_U0","ID" : "10","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_Filter2D_Pipeline_load_coefs_VITIS_LOOP_152_1_fu_148","ID" : "11","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "load_coefs_VITIS_LOOP_152_1","ID" : "12","Type" : "pipeline"},]},
		{"Name" : "grp_Filter2D_Pipeline_Loop1_Loop2_fu_163","ID" : "13","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop1_Loop2","ID" : "14","Type" : "pipeline"},]},]},
	{"Name" : "WriteToMem_U0","ID" : "15","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_WriteToMem_Pipeline_write_image_fu_94","ID" : "16","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "write_image","ID" : "17","Type" : "pipeline"},]},]},]
}]}