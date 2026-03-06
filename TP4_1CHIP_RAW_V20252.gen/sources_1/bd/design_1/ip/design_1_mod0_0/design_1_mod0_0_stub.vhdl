-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
-- Date        : Mon Mar  2 13:52:18 2026
-- Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.gen/sources_1/bd/design_1/ip/design_1_mod0_0/design_1_mod0_0_stub.vhdl
-- Design      : design_1_mod0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcvu37p-fsvh2892-2L-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_mod0_0 is
  Port ( 
    top_p : in STD_LOGIC;
    top_n : in STD_LOGIC;
    bot_p : in STD_LOGIC;
    bot_n : in STD_LOGIC;
    top_refclk_p : in STD_LOGIC;
    top_refclk_n : in STD_LOGIC;
    bot_refclk_p : in STD_LOGIC;
    bot_refclk_n : in STD_LOGIC;
    init_clk : in STD_LOGIC;
    clk100 : in STD_LOGIC;
    reset_all : in STD_LOGIC;
    reset_tx_pll_dp : in STD_LOGIC;
    reset_tx_dp : in STD_LOGIC;
    reset_rx_pll_dp : in STD_LOGIC;
    reset_rx_dp : in STD_LOGIC;
    fifo_reset : in STD_LOGIC;
    decode_addr : in STD_LOGIC;
    decode_TOTTOA : in STD_LOGIC;
    clk322 : in STD_LOGIC;
    clk200 : in STD_LOGIC;
    write_header_word : in STD_LOGIC;
    header_data : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tx_tdata : out STD_LOGIC_VECTOR ( 511 downto 0 );
    tx_tvalid : out STD_LOGIC;
    tx_tlast : out STD_LOGIC;
    tx_tkeep : out STD_LOGIC_VECTOR ( 63 downto 0 );
    tx_tready : in STD_LOGIC;
    pause : in STD_LOGIC;
    fake_rate : in STD_LOGIC_VECTOR ( 7 downto 0 );
    idle : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_mod0_0 : entity is "design_1_mod0_0,tp4_2pair_HS_readout,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_mod0_0 : entity is "design_1_mod0_0,tp4_2pair_HS_readout,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tp4_2pair_HS_readout,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,COMPILE_FOR_SIM=0}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_mod0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_mod0_0 : entity is "module_ref";
end design_1_mod0_0;

architecture stub of design_1_mod0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "top_p,top_n,bot_p,bot_n,top_refclk_p,top_refclk_n,bot_refclk_p,bot_refclk_n,init_clk,clk100,reset_all,reset_tx_pll_dp,reset_tx_dp,reset_rx_pll_dp,reset_rx_dp,fifo_reset,decode_addr,decode_TOTTOA,clk322,clk200,write_header_word,header_data[31:0],tx_tdata[511:0],tx_tvalid,tx_tlast,tx_tkeep[63:0],tx_tready,pause,fake_rate[7:0],idle";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of init_clk : signal is "xilinx.com:signal:clock:1.0 init_clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of init_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of init_clk : signal is "XIL_INTERFACENAME init_clk, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_all : signal is "xilinx.com:signal:reset:1.0 reset_all RST";
  attribute X_INTERFACE_MODE of reset_all : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_all : signal is "XIL_INTERFACENAME reset_all, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of reset_tx_pll_dp : signal is "xilinx.com:signal:reset:1.0 reset_tx_pll_dp RST";
  attribute X_INTERFACE_MODE of reset_tx_pll_dp : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_tx_pll_dp : signal is "XIL_INTERFACENAME reset_tx_pll_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of reset_tx_dp : signal is "xilinx.com:signal:reset:1.0 reset_tx_dp RST";
  attribute X_INTERFACE_MODE of reset_tx_dp : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_tx_dp : signal is "XIL_INTERFACENAME reset_tx_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of reset_rx_pll_dp : signal is "xilinx.com:signal:reset:1.0 reset_rx_pll_dp RST";
  attribute X_INTERFACE_MODE of reset_rx_pll_dp : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_rx_pll_dp : signal is "XIL_INTERFACENAME reset_rx_pll_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of reset_rx_dp : signal is "xilinx.com:signal:reset:1.0 reset_rx_dp RST";
  attribute X_INTERFACE_MODE of reset_rx_dp : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset_rx_dp : signal is "XIL_INTERFACENAME reset_rx_dp, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of fifo_reset : signal is "xilinx.com:signal:reset:1.0 fifo_reset RST";
  attribute X_INTERFACE_MODE of fifo_reset : signal is "slave";
  attribute X_INTERFACE_PARAMETER of fifo_reset : signal is "XIL_INTERFACENAME fifo_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0, PortWidth 1";
  attribute X_INTERFACE_INFO of tx_tdata : signal is "xilinx.com:interface:axis:1.0 tx TDATA";
  attribute X_INTERFACE_MODE of tx_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of tx_tdata : signal is "XIL_INTERFACENAME tx, TDATA_NUM_BYTES 64, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tx_tvalid : signal is "xilinx.com:interface:axis:1.0 tx TVALID";
  attribute X_INTERFACE_INFO of tx_tlast : signal is "xilinx.com:interface:axis:1.0 tx TLAST";
  attribute X_INTERFACE_INFO of tx_tkeep : signal is "xilinx.com:interface:axis:1.0 tx TKEEP";
  attribute X_INTERFACE_INFO of tx_tready : signal is "xilinx.com:interface:axis:1.0 tx TREADY";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "tp4_2pair_HS_readout,Vivado 2025.2";
begin
end;
