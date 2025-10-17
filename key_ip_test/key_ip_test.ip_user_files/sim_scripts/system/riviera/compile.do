transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xil_defaultlib

vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xil_defaultlib  -incr -v2k5 -l xil_defaultlib \
"../../../../key_ip_test.gen/sources_1/bd/system/ipshared/4a0e/hdl/verilog/key_work.v" \
"../../../bd/system/ip/system_key_work_0_0/sim/system_key_work_0_0.v" \
"../../../bd/system/sim/system.v" \


vlog -work xil_defaultlib \
"glbl.v"

