-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (lin64) Build 3865809 Sun May  7 15:04:56 MDT 2023
-- Date        : Fri Feb 14 16:57:31 2025
-- Host        : fastx3-25.ews.illinois.edu running 64-bit Red Hat Enterprise Linux release 8.10 (Ootpa)
-- Command     : write_vhdl -force -mode synth_stub
--               /home/ubhowmik/ece120/hardware/lab3/full_adder/full_adder.gen/sources_1/bd/full_adder/ip/full_adder_ece120_or_3_0_0/full_adder_ece120_or_3_0_0_stub.vhdl
-- Design      : full_adder_ece120_or_3_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a200tfbg676-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_ece120_or_3_0_0 is
  Port ( 
    op1 : in STD_LOGIC;
    op2 : in STD_LOGIC;
    op3 : in STD_LOGIC;
    res : out STD_LOGIC
  );

end full_adder_ece120_or_3_0_0;

architecture stub of full_adder_ece120_or_3_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "op1,op2,op3,res";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "ece120_or_3,Vivado 2023.1";
begin
end;
