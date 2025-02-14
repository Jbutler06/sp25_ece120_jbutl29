//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (lin64) Build 3865809 Sun May  7 15:04:56 MDT 2023
//Date        : Fri Feb 14 16:56:32 2025
//Host        : fastx3-25.ews.illinois.edu running 64-bit Red Hat Enterprise Linux release 8.10 (Ootpa)
//Command     : generate_target full_adder.bd
//Design      : full_adder
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "full_adder,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=full_adder,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=6,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "full_adder.hwdef" *) 
module full_adder
   (Cin,
    Cout,
    a,
    b,
    s);
  input Cin;
  output Cout;
  input a;
  input b;
  output s;

  wire Cin_1;
  wire a_1;
  wire b_1;
  wire ece120_and_2_0_res;
  wire ece120_and_2_1_res;
  wire ece120_and_2_2_res;
  wire ece120_or_3_0_res;
  wire ece120_xor_2_0_res;
  wire ece120_xor_2_1_res;

  assign Cin_1 = Cin;
  assign Cout = ece120_or_3_0_res;
  assign a_1 = a;
  assign b_1 = b;
  assign s = ece120_xor_2_1_res;
  full_adder_ece120_and_2_0_0 ece120_and_2_0
       (.op1(a_1),
        .op2(b_1),
        .res(ece120_and_2_0_res));
  full_adder_ece120_and_2_0_1 ece120_and_2_1
       (.op1(b_1),
        .op2(Cin_1),
        .res(ece120_and_2_1_res));
  full_adder_ece120_and_2_0_2 ece120_and_2_2
       (.op1(Cin_1),
        .op2(a_1),
        .res(ece120_and_2_2_res));
  full_adder_ece120_or_3_0_0 ece120_or_3_0
       (.op1(ece120_and_2_0_res),
        .op2(ece120_and_2_1_res),
        .op3(ece120_and_2_2_res),
        .res(ece120_or_3_0_res));
  full_adder_ece120_xor_2_0_0 ece120_xor_2_0
       (.op1(a_1),
        .op2(b_1),
        .res(ece120_xor_2_0_res));
  full_adder_ece120_xor_2_0_1 ece120_xor_2_1
       (.op1(ece120_xor_2_0_res),
        .op2(Cin_1),
        .res(ece120_xor_2_1_res));
endmodule
