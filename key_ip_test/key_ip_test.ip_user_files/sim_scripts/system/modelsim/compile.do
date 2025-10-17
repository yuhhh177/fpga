vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib  -incr -mfcu  \
"../../../../key_ip_test.gen/sources_1/bd/system/ipshared/4a0e/hdl/verilog/key_work.v" \
"../../../bd/system/ip/system_key_work_0_0/sim/system_key_work_0_0.v" \
"../../../bd/system/sim/system.v" \


vlog -work xil_defaultlib \
"glbl.v"

