//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (lin64) Build 3865809 Sun May  7 15:04:56 MDT 2023
//Date        : Fri Feb 14 16:56:32 2025
//Host        : fastx3-25.ews.illinois.edu running 64-bit Red Hat Enterprise Linux release 8.10 (Ootpa)
//Command     : generate_target full_adder_wrapper.bd
//Design      : full_adder_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module full_adder_wrapper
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

  wire Cin;
  wire Cout;
  wire a;
  wire b;
  wire s;

  full_adder full_adder_i
       (.Cin(Cin),
        .Cout(Cout),
        .a(a),
        .b(b),
        .s(s));
endmodule
