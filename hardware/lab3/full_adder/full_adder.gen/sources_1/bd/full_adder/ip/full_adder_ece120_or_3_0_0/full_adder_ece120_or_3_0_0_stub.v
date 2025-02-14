// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (lin64) Build 3865809 Sun May  7 15:04:56 MDT 2023
// Date        : Fri Feb 14 16:57:31 2025
// Host        : fastx3-25.ews.illinois.edu running 64-bit Red Hat Enterprise Linux release 8.10 (Ootpa)
// Command     : write_verilog -force -mode synth_stub
//               /home/ubhowmik/ece120/hardware/lab3/full_adder/full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_or_3_0_0/full_adder_ece120_or_3_0_0_stub.v
// Design      : full_adder_ece120_or_3_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a200tfbg676-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ece120_or_3,Vivado 2023.1" *)
module full_adder_ece120_or_3_0_0(op1, op2, op3, res)
/* synthesis syn_black_box black_box_pad_pin="op1,op2,op3,res" */;
  input op1;
  input op2;
  input op3;
  output res;
endmodule
