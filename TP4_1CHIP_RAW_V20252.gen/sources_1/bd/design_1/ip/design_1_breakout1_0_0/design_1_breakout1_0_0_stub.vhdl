-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Mon Mar  2 13:52:02 2026
-- Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.gen/sources_1/bd/design_1/ip/design_1_breakout1_0_0/design_1_breakout1_0_0_stub.vhdl
-- Design      : design_1_breakout1_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcvu37p-fsvh2892-2L-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_breakout1_0_0 is
  Port ( 
    din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    do_0 : out STD_LOGIC;
    do_1 : out STD_LOGIC;
    do_2 : out STD_LOGIC;
    do_3 : out STD_LOGIC;
    do_4 : out STD_LOGIC;
    do_5 : out STD_LOGIC;
    do_6 : out STD_LOGIC;
    do_7 : out STD_LOGIC;
    do_8 : out STD_LOGIC;
    do_9 : out STD_LOGIC;
    do_10 : out STD_LOGIC;
    do_11 : out STD_LOGIC;
    do_12 : out STD_LOGIC;
    do_13 : out STD_LOGIC;
    do_14 : out STD_LOGIC;
    do_15 : out STD_LOGIC;
    do_16 : out STD_LOGIC;
    do_17 : out STD_LOGIC;
    do_18 : out STD_LOGIC;
    do_19 : out STD_LOGIC;
    do_31_20 : out STD_LOGIC_VECTOR ( 11 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_breakout1_0_0 : entity is "design_1_breakout1_0_0,breakout1,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_breakout1_0_0 : entity is "design_1_breakout1_0_0,breakout1,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=breakout1,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_breakout1_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_breakout1_0_0 : entity is "module_ref";
end design_1_breakout1_0_0;

architecture stub of design_1_breakout1_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "din[31:0],do_0,do_1,do_2,do_3,do_4,do_5,do_6,do_7,do_8,do_9,do_10,do_11,do_12,do_13,do_14,do_15,do_16,do_17,do_18,do_19,do_31_20[11:0]";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "breakout1,Vivado 2025.2";
begin
end;
