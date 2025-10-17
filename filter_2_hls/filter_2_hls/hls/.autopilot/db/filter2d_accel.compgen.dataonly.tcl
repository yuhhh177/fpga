# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_CTRL {
kernel { 
	dir I
	width 8
	depth 9
	mode ap_memory
	offset 16
	offset_end 31
	core_op ram_1p
	core_impl auto
	core_latency 1
	byte_write 0
}
height { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 32
	offset_end 39
}
width { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 40
	offset_end 47
}
src { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 48
	offset_end 59
}
dst { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 60
	offset_end 71
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
interrupt {
}
}
dict set axilite_register_dict CTRL $port_CTRL


