vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib -64 -incr -mfcu  -sv \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/646e/src/ece120_and_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_0/sim/full_adder_ece120_and_2_0_0.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_1/sim/full_adder_ece120_and_2_0_1.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_and_2_0_2/sim/full_adder_ece120_and_2_0_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/cea7/src/ece120_xor_2.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_xor_2_0_0/sim/full_adder_ece120_xor_2_0_0.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_xor_2_0_1/sim/full_adder_ece120_xor_2_0_1.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ipshared/5b29/src/ece120_or_3.sv" \
"../../../../full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_or_3_0_0/sim/full_adder_ece120_or_3_0_0.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  \
"../../../../full_adder.gen/sources_1/bd/full_adder/sim/full_adder.v" \

vlog -work xil_defaultlib \
"glbl.v"

