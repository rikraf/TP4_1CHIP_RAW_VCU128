// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Mon Mar  2 13:52:18 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.gen/sources_1/bd/design_1/ip/design_1_mod0_0/design_1_mod0_0_stub.v
// Design      : design_1_mod0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_mod0_0,tp4_2pair_HS_readout,{}" *) (* CORE_GENERATION_INFO = "design_1_mod0_0,tp4_2pair_HS_readout,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tp4_2pair_HS_readout,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,COMPILE_FOR_SIM=0}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "tp4_2pair_HS_readout,Vivado 2025.2" *) 
module design_1_mod0_0(top_p, top_n, bot_p, bot_n, top_refclk_p, 
  top_refclk_n, bot_refclk_p, bot_refclk_n, init_clk, clk100, reset_all, reset_tx_pll_dp, 
  reset_tx_dp, reset_rx_pll_dp, reset_rx_dp, fifo_reset, decode_addr, decode_TOTTOA, clk322, 
  clk200, write_header_word, header_data, tx_tdata, tx_tvalid, tx_tlast, tx_tkeep, tx_tready, 
  pause, fake_rate, idle)
/* synthesis syn_black_box black_box_pad_pin="top_p,top_n,bot_p,bot_n,top_refclk_p,top_refclk_n,bot_refclk_p,bot_refclk_n,clk100,reset_all,reset_tx_pll_dp,reset_tx_dp,reset_rx_pll_dp,reset_rx_dp,fifo_reset,decode_addr,decode_TOTTOA,write_header_word,header_data[31:0],tx_tdata[511:0],tx_tvalid,tx_tlast,tx_tkeep[63:0],tx_tready,pause,fake_rate[7:0],idle" */
/* synthesis syn_force_seq_prim="init_clk" */
/* synthesis syn_force_seq_prim="clk322" */
/* synthesis syn_force_seq_prim="clk200" */;
  input top_p;
  input top_n;
  input bot_p;
  input bot_n;
  input top_refclk_p;
  input top_refclk_n;
  input bot_refclk_p;
  input bot_refclk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 init_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME init_clk, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, INSERT_VIP 0" *) input init_clk /* synthesis syn_isclock = 1 */;
  input clk100;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_all RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_all, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input reset_all;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_tx_pll_dp RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_tx_pll_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input reset_tx_pll_dp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_tx_dp RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_tx_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input reset_tx_dp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_rx_pll_dp RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_rx_pll_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input reset_rx_pll_dp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_rx_dp RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_rx_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input reset_rx_dp;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 fifo_reset RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fifo_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1" *) input fifo_reset;
  input decode_addr;
  input decode_TOTTOA;
  input clk322 /* synthesis syn_isclock = 1 */;
  input clk200 /* synthesis syn_isclock = 1 */;
  input write_header_word;
  input [31:0]header_data;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 tx TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME tx, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [511:0]tx_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 tx TVALID" *) output tx_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 tx TLAST" *) output tx_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 tx TKEEP" *) output [63:0]tx_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 tx TREADY" *) input tx_tready;
  input pause;
  input [7:0]fake_rate;
  output idle;
endmodule
