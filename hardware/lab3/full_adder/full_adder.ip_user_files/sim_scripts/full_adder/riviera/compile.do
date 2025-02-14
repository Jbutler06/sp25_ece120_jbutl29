transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vmap -link {/home/ubhowmik/ece120/hardware/lab3/full_adder/full_adder.cache/compile_simlib/riviera}
vlib riviera/xil_defaultlib

vlog -work xil_defaultlib  -incr -l xil_defaultlib \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/646e/src/ece120_and_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_0/sim/full_adder_ece120_and_2_0_0.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_1/sim/full_adder_ece120_and_2_0_1.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_2/sim/full_adder_ece120_and_2_0_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/cea7/src/ece120_xor_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_xor_2_0_0/sim/full_adder_ece120_xor_2_0_0.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_xor_2_0_1/sim/full_adder_ece120_xor_2_0_1.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/5b29/src/ece120_or_3.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_or_3_0_0/sim/full_adder_ece120_or_3_0_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 -l xil_defaultlib \
"../../../../full_adder.gen/sources_1/bd/full_adder/sim/full_adder.v" \

vlog -work xil_defaultlib \
"glbl.v"

