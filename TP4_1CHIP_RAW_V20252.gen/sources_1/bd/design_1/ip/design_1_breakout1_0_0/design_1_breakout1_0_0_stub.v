// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Mon Mar  2 13:52:02 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.gen/sources_1/bd/design_1/ip/design_1_breakout1_0_0/design_1_breakout1_0_0_stub.v
// Design      : design_1_breakout1_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_breakout1_0_0,breakout1,{}" *) (* CORE_GENERATION_INFO = "design_1_breakout1_0_0,breakout1,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=breakout1,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "breakout1,Vivado 2025.2" *) 
module design_1_breakout1_0_0(din, do_0, do_1, do_2, do_3, do_4, do_5, do_6, do_7, do_8, 
  do_9, do_10, do_11, do_12, do_13, do_14, do_15, do_16, do_17, do_18, do_19, do_31_20)
/* synthesis syn_black_box black_box_pad_pin="din[31:0],do_0,do_1,do_2,do_3,do_4,do_5,do_6,do_7,do_8,do_9,do_10,do_11,do_12,do_13,do_14,do_15,do_16,do_17,do_18,do_19,do_31_20[11:0]" */;
  input [31:0]din;
  output do_0;
  output do_1;
  output do_2;
  output do_3;
  output do_4;
  output do_5;
  output do_6;
  output do_7;
  output do_8;
  output do_9;
  output do_10;
  output do_11;
  output do_12;
  output do_13;
  output do_14;
  output do_15;
  output do_16;
  output do_17;
  output do_18;
  output do_19;
  output [11:0]do_31_20;
endmodule
