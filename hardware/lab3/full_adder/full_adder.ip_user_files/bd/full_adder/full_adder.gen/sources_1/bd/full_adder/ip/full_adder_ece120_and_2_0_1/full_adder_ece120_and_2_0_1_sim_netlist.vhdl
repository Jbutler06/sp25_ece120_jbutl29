-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (lin64) Build 3865809 Sun May  7 15:04:56 MDT 2023
-- Date        : Fri Feb 14 16:57:30 2025
-- Host        : fastx3-25.ews.illinois.edu running 64-bit Red Hat Enterprise Linux release 8.10 (Ootpa)
-- Command     : write_vhdl -force -mode funcsim -rename_top full_adder_ece120_and_2_0_1 -prefix
--               full_adder_ece120_and_2_0_1_ full_adder_ece120_and_2_0_0_sim_netlist.vhdl
-- Design      : full_adder_ece120_and_2_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a200tfbg676-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_ece120_and_2_0_1 is
  port (
    op1 : in STD_LOGIC;
    op2 : in STD_LOGIC;
    res : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_adder_ece120_and_2_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_adder_ece120_and_2_0_1 : entity is "full_adder_ece120_and_2_0_0,ece120_and_2,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_adder_ece120_and_2_0_1 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_adder_ece120_and_2_0_1 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_adder_ece120_and_2_0_1 : entity is "ece120_and_2,Vivado 2023.1";
end full_adder_ece120_and_2_0_1;

architecture STRUCTURE of full_adder_ece120_and_2_0_1 is
begin
res_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => op1,
      I1 => op2,
      O => res
    );
end STRUCTURE;
