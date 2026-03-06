// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Mon Mar  2 13:52:15 2026
// Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.gen/sources_1/bd/design_1/ip/design_1_timepix4_sc_in_AXI_0_0/design_1_timepix4_sc_in_AXI_0_0_sim_netlist.v
// Design      : design_1_timepix4_sc_in_AXI_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcvu37p-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_timepix4_sc_in_AXI_0_0,timepix4_sc_in_AXI,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "timepix4_sc_in_AXI,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_timepix4_sc_in_AXI_0_0
   (tpx_reset_n,
    SC_CLK_OUT_P,
    SC_CLK_OUT_N,
    SC_DATA_OUT_P,
    SC_DATA_OUT_N,
    sc_irq,
    S_AXI_ACLK,
    S_AXI_ARESETN,
    S_AXI_AWADDR,
    S_AXI_AWPROT,
    S_AXI_AWVALID,
    S_AXI_AWREADY,
    S_AXI_WDATA,
    S_AXI_WSTRB,
    S_AXI_WVALID,
    S_AXI_WREADY,
    S_AXI_BRESP,
    S_AXI_BVALID,
    S_AXI_BREADY,
    S_AXI_ARADDR,
    S_AXI_ARPROT,
    S_AXI_ARVALID,
    S_AXI_ARREADY,
    S_AXI_RDATA,
    S_AXI_RRESP,
    S_AXI_RVALID,
    S_AXI_RREADY);
  input tpx_reset_n;
  input SC_CLK_OUT_P;
  input SC_CLK_OUT_N;
  input SC_DATA_OUT_P;
  input SC_DATA_OUT_N;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 sc_irq INTERRUPT" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sc_irq, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output sc_irq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, INSERT_VIP 0" *) input S_AXI_ACLK;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input S_AXI_ARESETN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_100, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [3:0]S_AXI_AWADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input [2:0]S_AXI_AWPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input S_AXI_AWVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output S_AXI_AWREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]S_AXI_WDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]S_AXI_WSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input S_AXI_WVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output S_AXI_WREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]S_AXI_BRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output S_AXI_BVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input S_AXI_BREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [3:0]S_AXI_ARADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input [2:0]S_AXI_ARPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input S_AXI_ARVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output S_AXI_ARREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]S_AXI_RDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]S_AXI_RRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output S_AXI_RVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input S_AXI_RREADY;

  wire \<const0> ;
  (* IBUF_LOW_PWR *) wire SC_CLK_OUT_N;
  (* IBUF_LOW_PWR *) wire SC_CLK_OUT_P;
  (* IBUF_LOW_PWR *) wire SC_DATA_OUT_N;
  (* IBUF_LOW_PWR *) wire SC_DATA_OUT_P;
  wire S_AXI_ACLK;
  wire [3:0]S_AXI_ARADDR;
  wire S_AXI_ARESETN;
  wire S_AXI_ARREADY;
  wire S_AXI_ARVALID;
  wire [3:0]S_AXI_AWADDR;
  wire S_AXI_AWREADY;
  wire S_AXI_AWVALID;
  wire S_AXI_BREADY;
  wire S_AXI_BVALID;
  wire [31:0]S_AXI_RDATA;
  wire S_AXI_RREADY;
  wire S_AXI_RVALID;
  wire [31:0]S_AXI_WDATA;
  wire S_AXI_WREADY;
  wire S_AXI_WVALID;
  wire sc_irq;
  wire tpx_reset_n;
  wire [1:0]NLW_inst_S_AXI_BRESP_UNCONNECTED;
  wire [1:0]NLW_inst_S_AXI_RRESP_UNCONNECTED;

  assign S_AXI_BRESP[1] = \<const0> ;
  assign S_AXI_BRESP[0] = \<const0> ;
  assign S_AXI_RRESP[1] = \<const0> ;
  assign S_AXI_RRESP[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* ADDR_LSB = "2" *) 
  (* C_S_AXI_ADDR_WIDTH = "4" *) 
  (* C_S_AXI_DATA_WIDTH = "32" *) 
  (* OPT_MEM_ADDR_BITS = "1" *) 
  design_1_timepix4_sc_in_AXI_0_0_timepix4_sc_in_AXI inst
       (.SC_CLK_OUT_N(SC_CLK_OUT_N),
        .SC_CLK_OUT_P(SC_CLK_OUT_P),
        .SC_DATA_OUT_N(SC_DATA_OUT_N),
        .SC_DATA_OUT_P(SC_DATA_OUT_P),
        .S_AXI_ACLK(S_AXI_ACLK),
        .S_AXI_ARADDR({S_AXI_ARADDR[3:2],1'b0,1'b0}),
        .S_AXI_ARESETN(S_AXI_ARESETN),
        .S_AXI_ARPROT({1'b0,1'b0,1'b0}),
        .S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_ARVALID(S_AXI_ARVALID),
        .S_AXI_AWADDR({S_AXI_AWADDR[3:2],1'b0,1'b0}),
        .S_AXI_AWPROT({1'b0,1'b0,1'b0}),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_AWVALID(S_AXI_AWVALID),
        .S_AXI_BREADY(S_AXI_BREADY),
        .S_AXI_BRESP(NLW_inst_S_AXI_BRESP_UNCONNECTED[1:0]),
        .S_AXI_BVALID(S_AXI_BVALID),
        .S_AXI_RDATA(S_AXI_RDATA),
        .S_AXI_RREADY(S_AXI_RREADY),
        .S_AXI_RRESP(NLW_inst_S_AXI_RRESP_UNCONNECTED[1:0]),
        .S_AXI_RVALID(S_AXI_RVALID),
        .S_AXI_WDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,S_AXI_WDATA[0]}),
        .S_AXI_WREADY(S_AXI_WREADY),
        .S_AXI_WSTRB({1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_WVALID(S_AXI_WVALID),
        .sc_irq(sc_irq),
        .tpx_reset_n(tpx_reset_n));
endmodule

(* CHECK_LICENSE_TYPE = "sc_fifo_1024x32,fifo_generator_v13_2_14,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* ORIG_REF_NAME = "sc_fifo_1024x32" *) 
(* X_CORE_INFO = "fifo_generator_v13_2_14,Vivado 2025.2" *) 
module design_1_timepix4_sc_in_AXI_0_0_sc_fifo_1024x32
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    rd_data_count,
    wr_data_count,
    wr_rst_busy,
    rd_rst_busy);
  input rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* X_INTERFACE_MODE = "slave write_clk" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input wr_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* X_INTERFACE_MODE = "slave read_clk" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input rd_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) (* X_INTERFACE_MODE = "slave FIFO_WRITE" *) input [31:0]din;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) (* X_INTERFACE_MODE = "slave FIFO_READ" *) input rd_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [31:0]dout;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output [10:0]rd_data_count;
  output [10:0]wr_data_count;
  output wr_rst_busy;
  output rd_rst_busy;

  wire \<const0> ;
  wire [31:0]din;
  wire [31:0]dout;
  wire empty;
  wire rd_clk;
  wire [10:0]rd_data_count;
  wire rd_en;
  wire rst;
  wire wr_clk;
  wire wr_en;
  wire NLW_U0_almost_empty_UNCONNECTED;
  wire NLW_U0_almost_full_UNCONNECTED;
  wire NLW_U0_axi_ar_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_overflow_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_full_UNCONNECTED;
  wire NLW_U0_axi_ar_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_underflow_UNCONNECTED;
  wire NLW_U0_axi_aw_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_overflow_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_full_UNCONNECTED;
  wire NLW_U0_axi_aw_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_underflow_UNCONNECTED;
  wire NLW_U0_axi_b_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_overflow_UNCONNECTED;
  wire NLW_U0_axi_b_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_b_prog_full_UNCONNECTED;
  wire NLW_U0_axi_b_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_underflow_UNCONNECTED;
  wire NLW_U0_axi_r_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_overflow_UNCONNECTED;
  wire NLW_U0_axi_r_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_r_prog_full_UNCONNECTED;
  wire NLW_U0_axi_r_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_underflow_UNCONNECTED;
  wire NLW_U0_axi_w_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_overflow_UNCONNECTED;
  wire NLW_U0_axi_w_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_w_prog_full_UNCONNECTED;
  wire NLW_U0_axi_w_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_underflow_UNCONNECTED;
  wire NLW_U0_axis_dbiterr_UNCONNECTED;
  wire NLW_U0_axis_overflow_UNCONNECTED;
  wire NLW_U0_axis_prog_empty_UNCONNECTED;
  wire NLW_U0_axis_prog_full_UNCONNECTED;
  wire NLW_U0_axis_sbiterr_UNCONNECTED;
  wire NLW_U0_axis_underflow_UNCONNECTED;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_full_UNCONNECTED;
  wire NLW_U0_m_axi_arvalid_UNCONNECTED;
  wire NLW_U0_m_axi_awvalid_UNCONNECTED;
  wire NLW_U0_m_axi_bready_UNCONNECTED;
  wire NLW_U0_m_axi_rready_UNCONNECTED;
  wire NLW_U0_m_axi_wlast_UNCONNECTED;
  wire NLW_U0_m_axi_wvalid_UNCONNECTED;
  wire NLW_U0_m_axis_tlast_UNCONNECTED;
  wire NLW_U0_m_axis_tvalid_UNCONNECTED;
  wire NLW_U0_overflow_UNCONNECTED;
  wire NLW_U0_prog_empty_UNCONNECTED;
  wire NLW_U0_prog_full_UNCONNECTED;
  wire NLW_U0_rd_rst_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_s_axis_tready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire NLW_U0_underflow_UNCONNECTED;
  wire NLW_U0_valid_UNCONNECTED;
  wire NLW_U0_wr_ack_UNCONNECTED;
  wire NLW_U0_wr_rst_busy_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_wr_data_count_UNCONNECTED;
  wire [9:0]NLW_U0_data_count_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_araddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_arburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_arlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_aruser_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_awaddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_awburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_awlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awuser_UNCONNECTED;
  wire [63:0]NLW_U0_m_axi_wdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_wstrb_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wuser_UNCONNECTED;
  wire [7:0]NLW_U0_m_axis_tdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tid_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tkeep_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tstrb_UNCONNECTED;
  wire [3:0]NLW_U0_m_axis_tuser_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;
  wire [10:0]NLW_U0_wr_data_count_UNCONNECTED;

  assign full = \<const0> ;
  assign rd_rst_busy = \<const0> ;
  assign wr_data_count[10] = \<const0> ;
  assign wr_data_count[9] = \<const0> ;
  assign wr_data_count[8] = \<const0> ;
  assign wr_data_count[7] = \<const0> ;
  assign wr_data_count[6] = \<const0> ;
  assign wr_data_count[5] = \<const0> ;
  assign wr_data_count[4] = \<const0> ;
  assign wr_data_count[3] = \<const0> ;
  assign wr_data_count[2] = \<const0> ;
  assign wr_data_count[1] = \<const0> ;
  assign wr_data_count[0] = \<const0> ;
  assign wr_rst_busy = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_ADD_NGC_CONSTRAINT = "0" *) 
  (* C_APPLICATION_TYPE_AXIS = "0" *) 
  (* C_APPLICATION_TYPE_RACH = "0" *) 
  (* C_APPLICATION_TYPE_RDCH = "0" *) 
  (* C_APPLICATION_TYPE_WACH = "0" *) 
  (* C_APPLICATION_TYPE_WDCH = "0" *) 
  (* C_APPLICATION_TYPE_WRCH = "0" *) 
  (* C_AXIS_TDATA_WIDTH = "8" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TKEEP_WIDTH = "1" *) 
  (* C_AXIS_TSTRB_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "4" *) 
  (* C_AXIS_TYPE = "0" *) 
  (* C_AXI_ADDR_WIDTH = "32" *) 
  (* C_AXI_ARUSER_WIDTH = "1" *) 
  (* C_AXI_AWUSER_WIDTH = "1" *) 
  (* C_AXI_BUSER_WIDTH = "1" *) 
  (* C_AXI_DATA_WIDTH = "64" *) 
  (* C_AXI_ID_WIDTH = "1" *) 
  (* C_AXI_LEN_WIDTH = "8" *) 
  (* C_AXI_LOCK_WIDTH = "1" *) 
  (* C_AXI_RUSER_WIDTH = "1" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_AXI_WUSER_WIDTH = "1" *) 
  (* C_COMMON_CLOCK = "0" *) 
  (* C_COUNT_TYPE = "0" *) 
  (* C_DATA_COUNT_WIDTH = "10" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "32" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "32" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "1" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_ERROR_INJECTION_TYPE = "0" *) 
  (* C_ERROR_INJECTION_TYPE_AXIS = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WRCH = "0" *) 
  (* C_FAMILY = "virtexuplusHBM" *) 
  (* C_FULL_FLAGS_RST_VAL = "1" *) 
  (* C_HAS_ALMOST_EMPTY = "0" *) 
  (* C_HAS_ALMOST_FULL = "0" *) 
  (* C_HAS_AXIS_TDATA = "1" *) 
  (* C_HAS_AXIS_TDEST = "0" *) 
  (* C_HAS_AXIS_TID = "0" *) 
  (* C_HAS_AXIS_TKEEP = "0" *) 
  (* C_HAS_AXIS_TLAST = "0" *) 
  (* C_HAS_AXIS_TREADY = "1" *) 
  (* C_HAS_AXIS_TSTRB = "0" *) 
  (* C_HAS_AXIS_TUSER = "1" *) 
  (* C_HAS_AXI_ARUSER = "0" *) 
  (* C_HAS_AXI_AWUSER = "0" *) 
  (* C_HAS_AXI_BUSER = "0" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_AXI_RD_CHANNEL = "1" *) 
  (* C_HAS_AXI_RUSER = "0" *) 
  (* C_HAS_AXI_WR_CHANNEL = "1" *) 
  (* C_HAS_AXI_WUSER = "0" *) 
  (* C_HAS_BACKUP = "0" *) 
  (* C_HAS_DATA_COUNT = "0" *) 
  (* C_HAS_DATA_COUNTS_AXIS = "0" *) 
  (* C_HAS_DATA_COUNTS_RACH = "0" *) 
  (* C_HAS_DATA_COUNTS_RDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WACH = "0" *) 
  (* C_HAS_DATA_COUNTS_WDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WRCH = "0" *) 
  (* C_HAS_INT_CLK = "0" *) 
  (* C_HAS_MASTER_CE = "0" *) 
  (* C_HAS_MEMINIT_FILE = "0" *) 
  (* C_HAS_OVERFLOW = "0" *) 
  (* C_HAS_PROG_FLAGS_AXIS = "0" *) 
  (* C_HAS_PROG_FLAGS_RACH = "0" *) 
  (* C_HAS_PROG_FLAGS_RDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WACH = "0" *) 
  (* C_HAS_PROG_FLAGS_WDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WRCH = "0" *) 
  (* C_HAS_RD_DATA_COUNT = "1" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "0" *) 
  (* C_HAS_WR_ACK = "0" *) 
  (* C_HAS_WR_DATA_COUNT = "1" *) 
  (* C_HAS_WR_RST = "0" *) 
  (* C_IMPLEMENTATION_TYPE = "2" *) 
  (* C_IMPLEMENTATION_TYPE_AXIS = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WRCH = "1" *) 
  (* C_INIT_WR_PNTR_VAL = "0" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_MEMORY_TYPE = "1" *) 
  (* C_MIF_FILE_NAME = "BlankString" *) 
  (* C_MSGON_VAL = "1" *) 
  (* C_OPTIMIZATION_MODE = "0" *) 
  (* C_OVERFLOW_LOW = "0" *) 
  (* C_POWER_SAVING_MODE = "0" *) 
  (* C_PRELOAD_LATENCY = "0" *) 
  (* C_PRELOAD_REGS = "1" *) 
  (* C_PRIM_FIFO_TYPE = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_AXIS = "1kx18" *) 
  (* C_PRIM_FIFO_TYPE_RACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_RDCH = "512x72" *) 
  (* C_PRIM_FIFO_TYPE_WACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_WDCH = "512x72" *) 
  (* C_PRIM_FIFO_TYPE_WRCH = "512x36" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL = "4" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_AXIS = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WRCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_NEGATE_VAL = "5" *) 
  (* C_PROG_EMPTY_TYPE = "0" *) 
  (* C_PROG_EMPTY_TYPE_AXIS = "0" *) 
  (* C_PROG_EMPTY_TYPE_RACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_RDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WRCH = "0" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "1022" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "11" *) 
  (* C_RD_DEPTH = "1024" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "10" *) 
  (* C_REG_SLICE_MODE_AXIS = "0" *) 
  (* C_REG_SLICE_MODE_RACH = "0" *) 
  (* C_REG_SLICE_MODE_RDCH = "0" *) 
  (* C_REG_SLICE_MODE_WACH = "0" *) 
  (* C_REG_SLICE_MODE_WDCH = "0" *) 
  (* C_REG_SLICE_MODE_WRCH = "0" *) 
  (* C_SELECT_XPM = "0" *) 
  (* C_SYNCHRONIZER_STAGE = "2" *) 
  (* C_UNDERFLOW_LOW = "0" *) 
  (* C_USE_COMMON_OVERFLOW = "0" *) 
  (* C_USE_COMMON_UNDERFLOW = "0" *) 
  (* C_USE_DEFAULT_SETTINGS = "0" *) 
  (* C_USE_DOUT_RST = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_ECC_AXIS = "0" *) 
  (* C_USE_ECC_RACH = "0" *) 
  (* C_USE_ECC_RDCH = "0" *) 
  (* C_USE_ECC_WACH = "0" *) 
  (* C_USE_ECC_WDCH = "0" *) 
  (* C_USE_ECC_WRCH = "0" *) 
  (* C_USE_EMBEDDED_REG = "1" *) 
  (* C_USE_FIFO16_FLAGS = "0" *) 
  (* C_USE_FWFT_DATA_COUNT = "1" *) 
  (* C_USE_PIPELINE_REG = "0" *) 
  (* C_VALID_LOW = "0" *) 
  (* C_WACH_TYPE = "0" *) 
  (* C_WDCH_TYPE = "0" *) 
  (* C_WRCH_TYPE = "0" *) 
  (* C_WR_ACK_LOW = "0" *) 
  (* C_WR_DATA_COUNT_WIDTH = "11" *) 
  (* C_WR_DEPTH = "1024" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "10" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  design_1_timepix4_sc_in_AXI_0_0_fifo_generator_v13_2_14 U0
       (.almost_empty(NLW_U0_almost_empty_UNCONNECTED),
        .almost_full(NLW_U0_almost_full_UNCONNECTED),
        .axi_ar_data_count(NLW_U0_axi_ar_data_count_UNCONNECTED[4:0]),
        .axi_ar_dbiterr(NLW_U0_axi_ar_dbiterr_UNCONNECTED),
        .axi_ar_injectdbiterr(1'b0),
        .axi_ar_injectsbiterr(1'b0),
        .axi_ar_overflow(NLW_U0_axi_ar_overflow_UNCONNECTED),
        .axi_ar_prog_empty(NLW_U0_axi_ar_prog_empty_UNCONNECTED),
        .axi_ar_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_prog_full(NLW_U0_axi_ar_prog_full_UNCONNECTED),
        .axi_ar_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_rd_data_count(NLW_U0_axi_ar_rd_data_count_UNCONNECTED[4:0]),
        .axi_ar_sbiterr(NLW_U0_axi_ar_sbiterr_UNCONNECTED),
        .axi_ar_underflow(NLW_U0_axi_ar_underflow_UNCONNECTED),
        .axi_ar_wr_data_count(NLW_U0_axi_ar_wr_data_count_UNCONNECTED[4:0]),
        .axi_aw_data_count(NLW_U0_axi_aw_data_count_UNCONNECTED[4:0]),
        .axi_aw_dbiterr(NLW_U0_axi_aw_dbiterr_UNCONNECTED),
        .axi_aw_injectdbiterr(1'b0),
        .axi_aw_injectsbiterr(1'b0),
        .axi_aw_overflow(NLW_U0_axi_aw_overflow_UNCONNECTED),
        .axi_aw_prog_empty(NLW_U0_axi_aw_prog_empty_UNCONNECTED),
        .axi_aw_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_prog_full(NLW_U0_axi_aw_prog_full_UNCONNECTED),
        .axi_aw_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_rd_data_count(NLW_U0_axi_aw_rd_data_count_UNCONNECTED[4:0]),
        .axi_aw_sbiterr(NLW_U0_axi_aw_sbiterr_UNCONNECTED),
        .axi_aw_underflow(NLW_U0_axi_aw_underflow_UNCONNECTED),
        .axi_aw_wr_data_count(NLW_U0_axi_aw_wr_data_count_UNCONNECTED[4:0]),
        .axi_b_data_count(NLW_U0_axi_b_data_count_UNCONNECTED[4:0]),
        .axi_b_dbiterr(NLW_U0_axi_b_dbiterr_UNCONNECTED),
        .axi_b_injectdbiterr(1'b0),
        .axi_b_injectsbiterr(1'b0),
        .axi_b_overflow(NLW_U0_axi_b_overflow_UNCONNECTED),
        .axi_b_prog_empty(NLW_U0_axi_b_prog_empty_UNCONNECTED),
        .axi_b_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_prog_full(NLW_U0_axi_b_prog_full_UNCONNECTED),
        .axi_b_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_rd_data_count(NLW_U0_axi_b_rd_data_count_UNCONNECTED[4:0]),
        .axi_b_sbiterr(NLW_U0_axi_b_sbiterr_UNCONNECTED),
        .axi_b_underflow(NLW_U0_axi_b_underflow_UNCONNECTED),
        .axi_b_wr_data_count(NLW_U0_axi_b_wr_data_count_UNCONNECTED[4:0]),
        .axi_r_data_count(NLW_U0_axi_r_data_count_UNCONNECTED[10:0]),
        .axi_r_dbiterr(NLW_U0_axi_r_dbiterr_UNCONNECTED),
        .axi_r_injectdbiterr(1'b0),
        .axi_r_injectsbiterr(1'b0),
        .axi_r_overflow(NLW_U0_axi_r_overflow_UNCONNECTED),
        .axi_r_prog_empty(NLW_U0_axi_r_prog_empty_UNCONNECTED),
        .axi_r_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_prog_full(NLW_U0_axi_r_prog_full_UNCONNECTED),
        .axi_r_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_rd_data_count(NLW_U0_axi_r_rd_data_count_UNCONNECTED[10:0]),
        .axi_r_sbiterr(NLW_U0_axi_r_sbiterr_UNCONNECTED),
        .axi_r_underflow(NLW_U0_axi_r_underflow_UNCONNECTED),
        .axi_r_wr_data_count(NLW_U0_axi_r_wr_data_count_UNCONNECTED[10:0]),
        .axi_w_data_count(NLW_U0_axi_w_data_count_UNCONNECTED[10:0]),
        .axi_w_dbiterr(NLW_U0_axi_w_dbiterr_UNCONNECTED),
        .axi_w_injectdbiterr(1'b0),
        .axi_w_injectsbiterr(1'b0),
        .axi_w_overflow(NLW_U0_axi_w_overflow_UNCONNECTED),
        .axi_w_prog_empty(NLW_U0_axi_w_prog_empty_UNCONNECTED),
        .axi_w_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_prog_full(NLW_U0_axi_w_prog_full_UNCONNECTED),
        .axi_w_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_rd_data_count(NLW_U0_axi_w_rd_data_count_UNCONNECTED[10:0]),
        .axi_w_sbiterr(NLW_U0_axi_w_sbiterr_UNCONNECTED),
        .axi_w_underflow(NLW_U0_axi_w_underflow_UNCONNECTED),
        .axi_w_wr_data_count(NLW_U0_axi_w_wr_data_count_UNCONNECTED[10:0]),
        .axis_data_count(NLW_U0_axis_data_count_UNCONNECTED[10:0]),
        .axis_dbiterr(NLW_U0_axis_dbiterr_UNCONNECTED),
        .axis_injectdbiterr(1'b0),
        .axis_injectsbiterr(1'b0),
        .axis_overflow(NLW_U0_axis_overflow_UNCONNECTED),
        .axis_prog_empty(NLW_U0_axis_prog_empty_UNCONNECTED),
        .axis_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_prog_full(NLW_U0_axis_prog_full_UNCONNECTED),
        .axis_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_rd_data_count(NLW_U0_axis_rd_data_count_UNCONNECTED[10:0]),
        .axis_sbiterr(NLW_U0_axis_sbiterr_UNCONNECTED),
        .axis_underflow(NLW_U0_axis_underflow_UNCONNECTED),
        .axis_wr_data_count(NLW_U0_axis_wr_data_count_UNCONNECTED[10:0]),
        .backup(1'b0),
        .backup_marker(1'b0),
        .clk(1'b0),
        .data_count(NLW_U0_data_count_UNCONNECTED[9:0]),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .din(din),
        .dout(dout),
        .empty(empty),
        .full(NLW_U0_full_UNCONNECTED),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .int_clk(1'b0),
        .m_aclk(1'b0),
        .m_aclk_en(1'b0),
        .m_axi_araddr(NLW_U0_m_axi_araddr_UNCONNECTED[31:0]),
        .m_axi_arburst(NLW_U0_m_axi_arburst_UNCONNECTED[1:0]),
        .m_axi_arcache(NLW_U0_m_axi_arcache_UNCONNECTED[3:0]),
        .m_axi_arid(NLW_U0_m_axi_arid_UNCONNECTED[0]),
        .m_axi_arlen(NLW_U0_m_axi_arlen_UNCONNECTED[7:0]),
        .m_axi_arlock(NLW_U0_m_axi_arlock_UNCONNECTED[0]),
        .m_axi_arprot(NLW_U0_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arqos(NLW_U0_m_axi_arqos_UNCONNECTED[3:0]),
        .m_axi_arready(1'b0),
        .m_axi_arregion(NLW_U0_m_axi_arregion_UNCONNECTED[3:0]),
        .m_axi_arsize(NLW_U0_m_axi_arsize_UNCONNECTED[2:0]),
        .m_axi_aruser(NLW_U0_m_axi_aruser_UNCONNECTED[0]),
        .m_axi_arvalid(NLW_U0_m_axi_arvalid_UNCONNECTED),
        .m_axi_awaddr(NLW_U0_m_axi_awaddr_UNCONNECTED[31:0]),
        .m_axi_awburst(NLW_U0_m_axi_awburst_UNCONNECTED[1:0]),
        .m_axi_awcache(NLW_U0_m_axi_awcache_UNCONNECTED[3:0]),
        .m_axi_awid(NLW_U0_m_axi_awid_UNCONNECTED[0]),
        .m_axi_awlen(NLW_U0_m_axi_awlen_UNCONNECTED[7:0]),
        .m_axi_awlock(NLW_U0_m_axi_awlock_UNCONNECTED[0]),
        .m_axi_awprot(NLW_U0_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awqos(NLW_U0_m_axi_awqos_UNCONNECTED[3:0]),
        .m_axi_awready(1'b0),
        .m_axi_awregion(NLW_U0_m_axi_awregion_UNCONNECTED[3:0]),
        .m_axi_awsize(NLW_U0_m_axi_awsize_UNCONNECTED[2:0]),
        .m_axi_awuser(NLW_U0_m_axi_awuser_UNCONNECTED[0]),
        .m_axi_awvalid(NLW_U0_m_axi_awvalid_UNCONNECTED),
        .m_axi_bid(1'b0),
        .m_axi_bready(NLW_U0_m_axi_bready_UNCONNECTED),
        .m_axi_bresp({1'b0,1'b0}),
        .m_axi_buser(1'b0),
        .m_axi_bvalid(1'b0),
        .m_axi_rdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .m_axi_rid(1'b0),
        .m_axi_rlast(1'b0),
        .m_axi_rready(NLW_U0_m_axi_rready_UNCONNECTED),
        .m_axi_rresp({1'b0,1'b0}),
        .m_axi_ruser(1'b0),
        .m_axi_rvalid(1'b0),
        .m_axi_wdata(NLW_U0_m_axi_wdata_UNCONNECTED[63:0]),
        .m_axi_wid(NLW_U0_m_axi_wid_UNCONNECTED[0]),
        .m_axi_wlast(NLW_U0_m_axi_wlast_UNCONNECTED),
        .m_axi_wready(1'b0),
        .m_axi_wstrb(NLW_U0_m_axi_wstrb_UNCONNECTED[7:0]),
        .m_axi_wuser(NLW_U0_m_axi_wuser_UNCONNECTED[0]),
        .m_axi_wvalid(NLW_U0_m_axi_wvalid_UNCONNECTED),
        .m_axis_tdata(NLW_U0_m_axis_tdata_UNCONNECTED[7:0]),
        .m_axis_tdest(NLW_U0_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_U0_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_U0_m_axis_tkeep_UNCONNECTED[0]),
        .m_axis_tlast(NLW_U0_m_axis_tlast_UNCONNECTED),
        .m_axis_tready(1'b0),
        .m_axis_tstrb(NLW_U0_m_axis_tstrb_UNCONNECTED[0]),
        .m_axis_tuser(NLW_U0_m_axis_tuser_UNCONNECTED[3:0]),
        .m_axis_tvalid(NLW_U0_m_axis_tvalid_UNCONNECTED),
        .overflow(NLW_U0_overflow_UNCONNECTED),
        .prog_empty(NLW_U0_prog_empty_UNCONNECTED),
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(rd_data_count),
        .rd_en(rd_en),
        .rd_rst(1'b0),
        .rd_rst_busy(NLW_U0_rd_rst_busy_UNCONNECTED),
        .rst(rst),
        .s_aclk(1'b0),
        .s_aclk_en(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arid(1'b0),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlock(1'b0),
        .s_axi_arprot({1'b0,1'b0,1'b0}),
        .s_axi_arqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_aruser(1'b0),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awid(1'b0),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlock(1'b0),
        .s_axi_awprot({1'b0,1'b0,1'b0}),
        .s_axi_awqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awuser(1'b0),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_buser(NLW_U0_s_axi_buser_UNCONNECTED[0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[63:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_ruser(NLW_U0_s_axi_ruser_UNCONNECTED[0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wid(1'b0),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wuser(1'b0),
        .s_axi_wvalid(1'b0),
        .s_axis_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep(1'b0),
        .s_axis_tlast(1'b0),
        .s_axis_tready(NLW_U0_s_axis_tready_UNCONNECTED),
        .s_axis_tstrb(1'b0),
        .s_axis_tuser({1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .sleep(1'b0),
        .srst(1'b0),
        .underflow(NLW_U0_underflow_UNCONNECTED),
        .valid(NLW_U0_valid_UNCONNECTED),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[10:0]),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

(* CHECK_LICENSE_TYPE = "sc_fifo_1024x32,fifo_generator_v13_2_14,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* ORIG_REF_NAME = "sc_fifo_1024x32" *) 
(* X_CORE_INFO = "fifo_generator_v13_2_14,Vivado 2025.2" *) 
module design_1_timepix4_sc_in_AXI_0_0_sc_fifo_1024x32__xdcDup__1
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    rd_data_count,
    wr_data_count,
    wr_rst_busy,
    rd_rst_busy);
  input rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* X_INTERFACE_MODE = "slave write_clk" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input wr_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* X_INTERFACE_MODE = "slave read_clk" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input rd_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) (* X_INTERFACE_MODE = "slave FIFO_WRITE" *) input [31:0]din;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) (* X_INTERFACE_MODE = "slave FIFO_READ" *) input rd_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [31:0]dout;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* X_INTERFACE_INFO = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output [10:0]rd_data_count;
  output [10:0]wr_data_count;
  output wr_rst_busy;
  output rd_rst_busy;

  wire \<const0> ;
  wire [31:0]din;
  wire [31:0]dout;
  wire empty;
  wire rd_clk;
  wire [10:0]rd_data_count;
  wire rd_en;
  wire rst;
  wire wr_clk;
  wire wr_en;
  wire NLW_U0_almost_empty_UNCONNECTED;
  wire NLW_U0_almost_full_UNCONNECTED;
  wire NLW_U0_axi_ar_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_overflow_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_full_UNCONNECTED;
  wire NLW_U0_axi_ar_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_underflow_UNCONNECTED;
  wire NLW_U0_axi_aw_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_overflow_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_full_UNCONNECTED;
  wire NLW_U0_axi_aw_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_underflow_UNCONNECTED;
  wire NLW_U0_axi_b_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_overflow_UNCONNECTED;
  wire NLW_U0_axi_b_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_b_prog_full_UNCONNECTED;
  wire NLW_U0_axi_b_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_underflow_UNCONNECTED;
  wire NLW_U0_axi_r_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_overflow_UNCONNECTED;
  wire NLW_U0_axi_r_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_r_prog_full_UNCONNECTED;
  wire NLW_U0_axi_r_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_underflow_UNCONNECTED;
  wire NLW_U0_axi_w_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_overflow_UNCONNECTED;
  wire NLW_U0_axi_w_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_w_prog_full_UNCONNECTED;
  wire NLW_U0_axi_w_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_underflow_UNCONNECTED;
  wire NLW_U0_axis_dbiterr_UNCONNECTED;
  wire NLW_U0_axis_overflow_UNCONNECTED;
  wire NLW_U0_axis_prog_empty_UNCONNECTED;
  wire NLW_U0_axis_prog_full_UNCONNECTED;
  wire NLW_U0_axis_sbiterr_UNCONNECTED;
  wire NLW_U0_axis_underflow_UNCONNECTED;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_full_UNCONNECTED;
  wire NLW_U0_m_axi_arvalid_UNCONNECTED;
  wire NLW_U0_m_axi_awvalid_UNCONNECTED;
  wire NLW_U0_m_axi_bready_UNCONNECTED;
  wire NLW_U0_m_axi_rready_UNCONNECTED;
  wire NLW_U0_m_axi_wlast_UNCONNECTED;
  wire NLW_U0_m_axi_wvalid_UNCONNECTED;
  wire NLW_U0_m_axis_tlast_UNCONNECTED;
  wire NLW_U0_m_axis_tvalid_UNCONNECTED;
  wire NLW_U0_overflow_UNCONNECTED;
  wire NLW_U0_prog_empty_UNCONNECTED;
  wire NLW_U0_prog_full_UNCONNECTED;
  wire NLW_U0_rd_rst_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_s_axis_tready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire NLW_U0_underflow_UNCONNECTED;
  wire NLW_U0_valid_UNCONNECTED;
  wire NLW_U0_wr_ack_UNCONNECTED;
  wire NLW_U0_wr_rst_busy_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_wr_data_count_UNCONNECTED;
  wire [9:0]NLW_U0_data_count_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_araddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_arburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_arlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_aruser_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_awaddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_awburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_awlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awuser_UNCONNECTED;
  wire [63:0]NLW_U0_m_axi_wdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_wstrb_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wuser_UNCONNECTED;
  wire [7:0]NLW_U0_m_axis_tdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tid_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tkeep_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tstrb_UNCONNECTED;
  wire [3:0]NLW_U0_m_axis_tuser_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;
  wire [10:0]NLW_U0_wr_data_count_UNCONNECTED;

  assign full = \<const0> ;
  assign rd_rst_busy = \<const0> ;
  assign wr_data_count[10] = \<const0> ;
  assign wr_data_count[9] = \<const0> ;
  assign wr_data_count[8] = \<const0> ;
  assign wr_data_count[7] = \<const0> ;
  assign wr_data_count[6] = \<const0> ;
  assign wr_data_count[5] = \<const0> ;
  assign wr_data_count[4] = \<const0> ;
  assign wr_data_count[3] = \<const0> ;
  assign wr_data_count[2] = \<const0> ;
  assign wr_data_count[1] = \<const0> ;
  assign wr_data_count[0] = \<const0> ;
  assign wr_rst_busy = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_ADD_NGC_CONSTRAINT = "0" *) 
  (* C_APPLICATION_TYPE_AXIS = "0" *) 
  (* C_APPLICATION_TYPE_RACH = "0" *) 
  (* C_APPLICATION_TYPE_RDCH = "0" *) 
  (* C_APPLICATION_TYPE_WACH = "0" *) 
  (* C_APPLICATION_TYPE_WDCH = "0" *) 
  (* C_APPLICATION_TYPE_WRCH = "0" *) 
  (* C_AXIS_TDATA_WIDTH = "8" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TKEEP_WIDTH = "1" *) 
  (* C_AXIS_TSTRB_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "4" *) 
  (* C_AXIS_TYPE = "0" *) 
  (* C_AXI_ADDR_WIDTH = "32" *) 
  (* C_AXI_ARUSER_WIDTH = "1" *) 
  (* C_AXI_AWUSER_WIDTH = "1" *) 
  (* C_AXI_BUSER_WIDTH = "1" *) 
  (* C_AXI_DATA_WIDTH = "64" *) 
  (* C_AXI_ID_WIDTH = "1" *) 
  (* C_AXI_LEN_WIDTH = "8" *) 
  (* C_AXI_LOCK_WIDTH = "1" *) 
  (* C_AXI_RUSER_WIDTH = "1" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_AXI_WUSER_WIDTH = "1" *) 
  (* C_COMMON_CLOCK = "0" *) 
  (* C_COUNT_TYPE = "0" *) 
  (* C_DATA_COUNT_WIDTH = "10" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "32" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "32" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "1" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_ERROR_INJECTION_TYPE = "0" *) 
  (* C_ERROR_INJECTION_TYPE_AXIS = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WRCH = "0" *) 
  (* C_FAMILY = "virtexuplusHBM" *) 
  (* C_FULL_FLAGS_RST_VAL = "1" *) 
  (* C_HAS_ALMOST_EMPTY = "0" *) 
  (* C_HAS_ALMOST_FULL = "0" *) 
  (* C_HAS_AXIS_TDATA = "1" *) 
  (* C_HAS_AXIS_TDEST = "0" *) 
  (* C_HAS_AXIS_TID = "0" *) 
  (* C_HAS_AXIS_TKEEP = "0" *) 
  (* C_HAS_AXIS_TLAST = "0" *) 
  (* C_HAS_AXIS_TREADY = "1" *) 
  (* C_HAS_AXIS_TSTRB = "0" *) 
  (* C_HAS_AXIS_TUSER = "1" *) 
  (* C_HAS_AXI_ARUSER = "0" *) 
  (* C_HAS_AXI_AWUSER = "0" *) 
  (* C_HAS_AXI_BUSER = "0" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_AXI_RD_CHANNEL = "1" *) 
  (* C_HAS_AXI_RUSER = "0" *) 
  (* C_HAS_AXI_WR_CHANNEL = "1" *) 
  (* C_HAS_AXI_WUSER = "0" *) 
  (* C_HAS_BACKUP = "0" *) 
  (* C_HAS_DATA_COUNT = "0" *) 
  (* C_HAS_DATA_COUNTS_AXIS = "0" *) 
  (* C_HAS_DATA_COUNTS_RACH = "0" *) 
  (* C_HAS_DATA_COUNTS_RDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WACH = "0" *) 
  (* C_HAS_DATA_COUNTS_WDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WRCH = "0" *) 
  (* C_HAS_INT_CLK = "0" *) 
  (* C_HAS_MASTER_CE = "0" *) 
  (* C_HAS_MEMINIT_FILE = "0" *) 
  (* C_HAS_OVERFLOW = "0" *) 
  (* C_HAS_PROG_FLAGS_AXIS = "0" *) 
  (* C_HAS_PROG_FLAGS_RACH = "0" *) 
  (* C_HAS_PROG_FLAGS_RDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WACH = "0" *) 
  (* C_HAS_PROG_FLAGS_WDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WRCH = "0" *) 
  (* C_HAS_RD_DATA_COUNT = "1" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "0" *) 
  (* C_HAS_WR_ACK = "0" *) 
  (* C_HAS_WR_DATA_COUNT = "1" *) 
  (* C_HAS_WR_RST = "0" *) 
  (* C_IMPLEMENTATION_TYPE = "2" *) 
  (* C_IMPLEMENTATION_TYPE_AXIS = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WRCH = "1" *) 
  (* C_INIT_WR_PNTR_VAL = "0" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_MEMORY_TYPE = "1" *) 
  (* C_MIF_FILE_NAME = "BlankString" *) 
  (* C_MSGON_VAL = "1" *) 
  (* C_OPTIMIZATION_MODE = "0" *) 
  (* C_OVERFLOW_LOW = "0" *) 
  (* C_POWER_SAVING_MODE = "0" *) 
  (* C_PRELOAD_LATENCY = "0" *) 
  (* C_PRELOAD_REGS = "1" *) 
  (* C_PRIM_FIFO_TYPE = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_AXIS = "1kx18" *) 
  (* C_PRIM_FIFO_TYPE_RACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_RDCH = "512x72" *) 
  (* C_PRIM_FIFO_TYPE_WACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_WDCH = "512x72" *) 
  (* C_PRIM_FIFO_TYPE_WRCH = "512x36" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL = "4" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_AXIS = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WRCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_NEGATE_VAL = "5" *) 
  (* C_PROG_EMPTY_TYPE = "0" *) 
  (* C_PROG_EMPTY_TYPE_AXIS = "0" *) 
  (* C_PROG_EMPTY_TYPE_RACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_RDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WRCH = "0" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "1022" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "11" *) 
  (* C_RD_DEPTH = "1024" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "10" *) 
  (* C_REG_SLICE_MODE_AXIS = "0" *) 
  (* C_REG_SLICE_MODE_RACH = "0" *) 
  (* C_REG_SLICE_MODE_RDCH = "0" *) 
  (* C_REG_SLICE_MODE_WACH = "0" *) 
  (* C_REG_SLICE_MODE_WDCH = "0" *) 
  (* C_REG_SLICE_MODE_WRCH = "0" *) 
  (* C_SELECT_XPM = "0" *) 
  (* C_SYNCHRONIZER_STAGE = "2" *) 
  (* C_UNDERFLOW_LOW = "0" *) 
  (* C_USE_COMMON_OVERFLOW = "0" *) 
  (* C_USE_COMMON_UNDERFLOW = "0" *) 
  (* C_USE_DEFAULT_SETTINGS = "0" *) 
  (* C_USE_DOUT_RST = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_ECC_AXIS = "0" *) 
  (* C_USE_ECC_RACH = "0" *) 
  (* C_USE_ECC_RDCH = "0" *) 
  (* C_USE_ECC_WACH = "0" *) 
  (* C_USE_ECC_WDCH = "0" *) 
  (* C_USE_ECC_WRCH = "0" *) 
  (* C_USE_EMBEDDED_REG = "1" *) 
  (* C_USE_FIFO16_FLAGS = "0" *) 
  (* C_USE_FWFT_DATA_COUNT = "1" *) 
  (* C_USE_PIPELINE_REG = "0" *) 
  (* C_VALID_LOW = "0" *) 
  (* C_WACH_TYPE = "0" *) 
  (* C_WDCH_TYPE = "0" *) 
  (* C_WRCH_TYPE = "0" *) 
  (* C_WR_ACK_LOW = "0" *) 
  (* C_WR_DATA_COUNT_WIDTH = "11" *) 
  (* C_WR_DEPTH = "1024" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "10" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  design_1_timepix4_sc_in_AXI_0_0_fifo_generator_v13_2_14__2 U0
       (.almost_empty(NLW_U0_almost_empty_UNCONNECTED),
        .almost_full(NLW_U0_almost_full_UNCONNECTED),
        .axi_ar_data_count(NLW_U0_axi_ar_data_count_UNCONNECTED[4:0]),
        .axi_ar_dbiterr(NLW_U0_axi_ar_dbiterr_UNCONNECTED),
        .axi_ar_injectdbiterr(1'b0),
        .axi_ar_injectsbiterr(1'b0),
        .axi_ar_overflow(NLW_U0_axi_ar_overflow_UNCONNECTED),
        .axi_ar_prog_empty(NLW_U0_axi_ar_prog_empty_UNCONNECTED),
        .axi_ar_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_prog_full(NLW_U0_axi_ar_prog_full_UNCONNECTED),
        .axi_ar_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_rd_data_count(NLW_U0_axi_ar_rd_data_count_UNCONNECTED[4:0]),
        .axi_ar_sbiterr(NLW_U0_axi_ar_sbiterr_UNCONNECTED),
        .axi_ar_underflow(NLW_U0_axi_ar_underflow_UNCONNECTED),
        .axi_ar_wr_data_count(NLW_U0_axi_ar_wr_data_count_UNCONNECTED[4:0]),
        .axi_aw_data_count(NLW_U0_axi_aw_data_count_UNCONNECTED[4:0]),
        .axi_aw_dbiterr(NLW_U0_axi_aw_dbiterr_UNCONNECTED),
        .axi_aw_injectdbiterr(1'b0),
        .axi_aw_injectsbiterr(1'b0),
        .axi_aw_overflow(NLW_U0_axi_aw_overflow_UNCONNECTED),
        .axi_aw_prog_empty(NLW_U0_axi_aw_prog_empty_UNCONNECTED),
        .axi_aw_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_prog_full(NLW_U0_axi_aw_prog_full_UNCONNECTED),
        .axi_aw_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_rd_data_count(NLW_U0_axi_aw_rd_data_count_UNCONNECTED[4:0]),
        .axi_aw_sbiterr(NLW_U0_axi_aw_sbiterr_UNCONNECTED),
        .axi_aw_underflow(NLW_U0_axi_aw_underflow_UNCONNECTED),
        .axi_aw_wr_data_count(NLW_U0_axi_aw_wr_data_count_UNCONNECTED[4:0]),
        .axi_b_data_count(NLW_U0_axi_b_data_count_UNCONNECTED[4:0]),
        .axi_b_dbiterr(NLW_U0_axi_b_dbiterr_UNCONNECTED),
        .axi_b_injectdbiterr(1'b0),
        .axi_b_injectsbiterr(1'b0),
        .axi_b_overflow(NLW_U0_axi_b_overflow_UNCONNECTED),
        .axi_b_prog_empty(NLW_U0_axi_b_prog_empty_UNCONNECTED),
        .axi_b_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_prog_full(NLW_U0_axi_b_prog_full_UNCONNECTED),
        .axi_b_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_rd_data_count(NLW_U0_axi_b_rd_data_count_UNCONNECTED[4:0]),
        .axi_b_sbiterr(NLW_U0_axi_b_sbiterr_UNCONNECTED),
        .axi_b_underflow(NLW_U0_axi_b_underflow_UNCONNECTED),
        .axi_b_wr_data_count(NLW_U0_axi_b_wr_data_count_UNCONNECTED[4:0]),
        .axi_r_data_count(NLW_U0_axi_r_data_count_UNCONNECTED[10:0]),
        .axi_r_dbiterr(NLW_U0_axi_r_dbiterr_UNCONNECTED),
        .axi_r_injectdbiterr(1'b0),
        .axi_r_injectsbiterr(1'b0),
        .axi_r_overflow(NLW_U0_axi_r_overflow_UNCONNECTED),
        .axi_r_prog_empty(NLW_U0_axi_r_prog_empty_UNCONNECTED),
        .axi_r_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_prog_full(NLW_U0_axi_r_prog_full_UNCONNECTED),
        .axi_r_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_rd_data_count(NLW_U0_axi_r_rd_data_count_UNCONNECTED[10:0]),
        .axi_r_sbiterr(NLW_U0_axi_r_sbiterr_UNCONNECTED),
        .axi_r_underflow(NLW_U0_axi_r_underflow_UNCONNECTED),
        .axi_r_wr_data_count(NLW_U0_axi_r_wr_data_count_UNCONNECTED[10:0]),
        .axi_w_data_count(NLW_U0_axi_w_data_count_UNCONNECTED[10:0]),
        .axi_w_dbiterr(NLW_U0_axi_w_dbiterr_UNCONNECTED),
        .axi_w_injectdbiterr(1'b0),
        .axi_w_injectsbiterr(1'b0),
        .axi_w_overflow(NLW_U0_axi_w_overflow_UNCONNECTED),
        .axi_w_prog_empty(NLW_U0_axi_w_prog_empty_UNCONNECTED),
        .axi_w_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_prog_full(NLW_U0_axi_w_prog_full_UNCONNECTED),
        .axi_w_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_rd_data_count(NLW_U0_axi_w_rd_data_count_UNCONNECTED[10:0]),
        .axi_w_sbiterr(NLW_U0_axi_w_sbiterr_UNCONNECTED),
        .axi_w_underflow(NLW_U0_axi_w_underflow_UNCONNECTED),
        .axi_w_wr_data_count(NLW_U0_axi_w_wr_data_count_UNCONNECTED[10:0]),
        .axis_data_count(NLW_U0_axis_data_count_UNCONNECTED[10:0]),
        .axis_dbiterr(NLW_U0_axis_dbiterr_UNCONNECTED),
        .axis_injectdbiterr(1'b0),
        .axis_injectsbiterr(1'b0),
        .axis_overflow(NLW_U0_axis_overflow_UNCONNECTED),
        .axis_prog_empty(NLW_U0_axis_prog_empty_UNCONNECTED),
        .axis_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_prog_full(NLW_U0_axis_prog_full_UNCONNECTED),
        .axis_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_rd_data_count(NLW_U0_axis_rd_data_count_UNCONNECTED[10:0]),
        .axis_sbiterr(NLW_U0_axis_sbiterr_UNCONNECTED),
        .axis_underflow(NLW_U0_axis_underflow_UNCONNECTED),
        .axis_wr_data_count(NLW_U0_axis_wr_data_count_UNCONNECTED[10:0]),
        .backup(1'b0),
        .backup_marker(1'b0),
        .clk(1'b0),
        .data_count(NLW_U0_data_count_UNCONNECTED[9:0]),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .din(din),
        .dout(dout),
        .empty(empty),
        .full(NLW_U0_full_UNCONNECTED),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .int_clk(1'b0),
        .m_aclk(1'b0),
        .m_aclk_en(1'b0),
        .m_axi_araddr(NLW_U0_m_axi_araddr_UNCONNECTED[31:0]),
        .m_axi_arburst(NLW_U0_m_axi_arburst_UNCONNECTED[1:0]),
        .m_axi_arcache(NLW_U0_m_axi_arcache_UNCONNECTED[3:0]),
        .m_axi_arid(NLW_U0_m_axi_arid_UNCONNECTED[0]),
        .m_axi_arlen(NLW_U0_m_axi_arlen_UNCONNECTED[7:0]),
        .m_axi_arlock(NLW_U0_m_axi_arlock_UNCONNECTED[0]),
        .m_axi_arprot(NLW_U0_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arqos(NLW_U0_m_axi_arqos_UNCONNECTED[3:0]),
        .m_axi_arready(1'b0),
        .m_axi_arregion(NLW_U0_m_axi_arregion_UNCONNECTED[3:0]),
        .m_axi_arsize(NLW_U0_m_axi_arsize_UNCONNECTED[2:0]),
        .m_axi_aruser(NLW_U0_m_axi_aruser_UNCONNECTED[0]),
        .m_axi_arvalid(NLW_U0_m_axi_arvalid_UNCONNECTED),
        .m_axi_awaddr(NLW_U0_m_axi_awaddr_UNCONNECTED[31:0]),
        .m_axi_awburst(NLW_U0_m_axi_awburst_UNCONNECTED[1:0]),
        .m_axi_awcache(NLW_U0_m_axi_awcache_UNCONNECTED[3:0]),
        .m_axi_awid(NLW_U0_m_axi_awid_UNCONNECTED[0]),
        .m_axi_awlen(NLW_U0_m_axi_awlen_UNCONNECTED[7:0]),
        .m_axi_awlock(NLW_U0_m_axi_awlock_UNCONNECTED[0]),
        .m_axi_awprot(NLW_U0_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awqos(NLW_U0_m_axi_awqos_UNCONNECTED[3:0]),
        .m_axi_awready(1'b0),
        .m_axi_awregion(NLW_U0_m_axi_awregion_UNCONNECTED[3:0]),
        .m_axi_awsize(NLW_U0_m_axi_awsize_UNCONNECTED[2:0]),
        .m_axi_awuser(NLW_U0_m_axi_awuser_UNCONNECTED[0]),
        .m_axi_awvalid(NLW_U0_m_axi_awvalid_UNCONNECTED),
        .m_axi_bid(1'b0),
        .m_axi_bready(NLW_U0_m_axi_bready_UNCONNECTED),
        .m_axi_bresp({1'b0,1'b0}),
        .m_axi_buser(1'b0),
        .m_axi_bvalid(1'b0),
        .m_axi_rdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .m_axi_rid(1'b0),
        .m_axi_rlast(1'b0),
        .m_axi_rready(NLW_U0_m_axi_rready_UNCONNECTED),
        .m_axi_rresp({1'b0,1'b0}),
        .m_axi_ruser(1'b0),
        .m_axi_rvalid(1'b0),
        .m_axi_wdata(NLW_U0_m_axi_wdata_UNCONNECTED[63:0]),
        .m_axi_wid(NLW_U0_m_axi_wid_UNCONNECTED[0]),
        .m_axi_wlast(NLW_U0_m_axi_wlast_UNCONNECTED),
        .m_axi_wready(1'b0),
        .m_axi_wstrb(NLW_U0_m_axi_wstrb_UNCONNECTED[7:0]),
        .m_axi_wuser(NLW_U0_m_axi_wuser_UNCONNECTED[0]),
        .m_axi_wvalid(NLW_U0_m_axi_wvalid_UNCONNECTED),
        .m_axis_tdata(NLW_U0_m_axis_tdata_UNCONNECTED[7:0]),
        .m_axis_tdest(NLW_U0_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_U0_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_U0_m_axis_tkeep_UNCONNECTED[0]),
        .m_axis_tlast(NLW_U0_m_axis_tlast_UNCONNECTED),
        .m_axis_tready(1'b0),
        .m_axis_tstrb(NLW_U0_m_axis_tstrb_UNCONNECTED[0]),
        .m_axis_tuser(NLW_U0_m_axis_tuser_UNCONNECTED[3:0]),
        .m_axis_tvalid(NLW_U0_m_axis_tvalid_UNCONNECTED),
        .overflow(NLW_U0_overflow_UNCONNECTED),
        .prog_empty(NLW_U0_prog_empty_UNCONNECTED),
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(rd_data_count),
        .rd_en(rd_en),
        .rd_rst(1'b0),
        .rd_rst_busy(NLW_U0_rd_rst_busy_UNCONNECTED),
        .rst(rst),
        .s_aclk(1'b0),
        .s_aclk_en(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arid(1'b0),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlock(1'b0),
        .s_axi_arprot({1'b0,1'b0,1'b0}),
        .s_axi_arqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_aruser(1'b0),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awid(1'b0),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlock(1'b0),
        .s_axi_awprot({1'b0,1'b0,1'b0}),
        .s_axi_awqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awuser(1'b0),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_buser(NLW_U0_s_axi_buser_UNCONNECTED[0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[63:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_ruser(NLW_U0_s_axi_ruser_UNCONNECTED[0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wid(1'b0),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wuser(1'b0),
        .s_axi_wvalid(1'b0),
        .s_axis_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep(1'b0),
        .s_axis_tlast(1'b0),
        .s_axis_tready(NLW_U0_s_axis_tready_UNCONNECTED),
        .s_axis_tstrb(1'b0),
        .s_axis_tuser({1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .sleep(1'b0),
        .srst(1'b0),
        .underflow(NLW_U0_underflow_UNCONNECTED),
        .valid(NLW_U0_valid_UNCONNECTED),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[10:0]),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

(* ADDR_LSB = "2" *) (* C_S_AXI_ADDR_WIDTH = "4" *) (* C_S_AXI_DATA_WIDTH = "32" *) 
(* OPT_MEM_ADDR_BITS = "1" *) (* ORIG_REF_NAME = "timepix4_sc_in_AXI" *) 
module design_1_timepix4_sc_in_AXI_0_0_timepix4_sc_in_AXI
   (tpx_reset_n,
    SC_CLK_OUT_P,
    SC_CLK_OUT_N,
    SC_DATA_OUT_P,
    SC_DATA_OUT_N,
    sc_irq,
    S_AXI_ACLK,
    S_AXI_ARESETN,
    S_AXI_AWADDR,
    S_AXI_AWPROT,
    S_AXI_AWVALID,
    S_AXI_AWREADY,
    S_AXI_WDATA,
    S_AXI_WSTRB,
    S_AXI_WVALID,
    S_AXI_WREADY,
    S_AXI_BRESP,
    S_AXI_BVALID,
    S_AXI_BREADY,
    S_AXI_ARADDR,
    S_AXI_ARPROT,
    S_AXI_ARVALID,
    S_AXI_ARREADY,
    S_AXI_RDATA,
    S_AXI_RRESP,
    S_AXI_RVALID,
    S_AXI_RREADY);
  input tpx_reset_n;
  input SC_CLK_OUT_P;
  input SC_CLK_OUT_N;
  input SC_DATA_OUT_P;
  input SC_DATA_OUT_N;
  output sc_irq;
  input S_AXI_ACLK;
  input S_AXI_ARESETN;
  input [3:0]S_AXI_AWADDR;
  input [2:0]S_AXI_AWPROT;
  input S_AXI_AWVALID;
  output S_AXI_AWREADY;
  input [31:0]S_AXI_WDATA;
  input [3:0]S_AXI_WSTRB;
  input S_AXI_WVALID;
  output S_AXI_WREADY;
  output [1:0]S_AXI_BRESP;
  output S_AXI_BVALID;
  input S_AXI_BREADY;
  input [3:0]S_AXI_ARADDR;
  input [2:0]S_AXI_ARPROT;
  input S_AXI_ARVALID;
  output S_AXI_ARREADY;
  output [31:0]S_AXI_RDATA;
  output [1:0]S_AXI_RRESP;
  output S_AXI_RVALID;
  input S_AXI_RREADY;

  wire \<const0> ;
  wire SC_CLK_OUT_N;
  wire SC_CLK_OUT_P;
  wire SC_DATA_OUT_N;
  wire SC_DATA_OUT_P;
  wire S_AXI_ACLK;
  wire [3:0]S_AXI_ARADDR;
  wire S_AXI_ARESETN;
  wire S_AXI_ARREADY;
  wire S_AXI_ARVALID;
  wire [3:0]S_AXI_AWADDR;
  wire S_AXI_AWREADY;
  wire S_AXI_AWVALID;
  wire S_AXI_BREADY;
  wire S_AXI_BVALID;
  wire [31:0]S_AXI_RDATA;
  wire S_AXI_RREADY;
  wire S_AXI_RVALID;
  wire [31:0]S_AXI_WDATA;
  wire S_AXI_WREADY;
  wire S_AXI_WVALID;
  wire axi_arready0;
  wire [3:2]axi_awaddr;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire ena_irq_i_1_n_0;
  wire ena_irq_i_2_n_0;
  wire ena_irq_i_3_n_0;
  wire ena_irq_reg_n_0;
  wire [1:0]p_0_in;
  wire rd_fifo;
  wire rd_fifo_i_1_n_0;
  wire rd_fifo_i_2_n_0;
  wire rd_pack_fifo_i_1_n_0;
  wire rd_pack_fifo_reg_n_0;
  wire [31:0]reg_data_out;
  wire sc_clk_out;
  wire sc_data_out;
  wire sc_irq;
  wire slv_reg_rden;
  wire tpx_reset_n;

  assign S_AXI_BRESP[1] = \<const0> ;
  assign S_AXI_BRESP[0] = \<const0> ;
  assign S_AXI_RRESP[1] = \<const0> ;
  assign S_AXI_RRESP[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* CAPACITANCE = "DONT_CARE" *) 
  (* IBUF_DELAY_VALUE = "0" *) 
  (* IFD_DELAY_VALUE = "AUTO" *) 
  (* box_type = "PRIMITIVE" *) 
  IBUFDS #(
    .DIFF_TERM("FALSE"),
    .IOSTANDARD("DEFAULT")) 
    IBUFDS_clk
       (.I(SC_CLK_OUT_P),
        .IB(SC_CLK_OUT_N),
        .O(sc_clk_out));
  (* CAPACITANCE = "DONT_CARE" *) 
  (* IBUF_DELAY_VALUE = "0" *) 
  (* IFD_DELAY_VALUE = "AUTO" *) 
  (* box_type = "PRIMITIVE" *) 
  IBUFDS #(
    .DIFF_TERM("FALSE"),
    .IOSTANDARD("DEFAULT")) 
    IBUFDS_data
       (.I(SC_DATA_OUT_P),
        .IB(SC_DATA_OUT_N),
        .O(sc_data_out));
  design_1_timepix4_sc_in_AXI_0_0_tpx4_sc_in SC_IN
       (.D(reg_data_out),
        .Q(p_0_in),
        .S_AXI_ACLK(S_AXI_ACLK),
        .S_AXI_ARESETN(S_AXI_ARESETN),
        .ram_empty_fb_i_reg(rd_pack_fifo_reg_n_0),
        .rd_en(rd_fifo),
        .sc_clk_out(sc_clk_out),
        .sc_data_out(sc_data_out),
        .sc_irq(sc_irq),
        .sc_irq_0(ena_irq_reg_n_0),
        .tpx_reset_n(tpx_reset_n));
  FDRE \axi_araddr_reg[2] 
       (.C(S_AXI_ACLK),
        .CE(axi_arready0),
        .D(S_AXI_ARADDR[2]),
        .Q(p_0_in[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[3] 
       (.C(S_AXI_ACLK),
        .CE(axi_arready0),
        .D(S_AXI_ARADDR[3]),
        .Q(p_0_in[1]),
        .R(axi_awready_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(S_AXI_ARVALID),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[2] 
       (.C(S_AXI_ACLK),
        .CE(axi_awready0),
        .D(S_AXI_AWADDR[2]),
        .Q(axi_awaddr[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(S_AXI_ACLK),
        .CE(axi_awready0),
        .D(S_AXI_AWADDR[3]),
        .Q(axi_awaddr[3]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(S_AXI_ARESETN),
        .O(axi_awready_i_1_n_0));
  LUT3 #(
    .INIT(8'h08)) 
    axi_awready_i_2
       (.I0(S_AXI_WVALID),
        .I1(S_AXI_AWVALID),
        .I2(S_AXI_AWREADY),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h00008000FFFF8000)) 
    axi_bvalid_i_1
       (.I0(S_AXI_WVALID),
        .I1(S_AXI_AWVALID),
        .I2(S_AXI_WREADY),
        .I3(S_AXI_AWREADY),
        .I4(S_AXI_BVALID),
        .I5(S_AXI_BREADY),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(S_AXI_BVALID),
        .R(axi_awready_i_1_n_0));
  LUT3 #(
    .INIT(8'h20)) 
    \axi_rdata[31]_i_1 
       (.I0(S_AXI_ARVALID),
        .I1(S_AXI_RVALID),
        .I2(S_AXI_ARREADY),
        .O(slv_reg_rden));
  FDRE \axi_rdata_reg[0] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(S_AXI_RDATA[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(S_AXI_RDATA[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(S_AXI_RDATA[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(S_AXI_RDATA[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(S_AXI_RDATA[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(S_AXI_RDATA[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(S_AXI_RDATA[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[16] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[16]),
        .Q(S_AXI_RDATA[16]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[17] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[17]),
        .Q(S_AXI_RDATA[17]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[18] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[18]),
        .Q(S_AXI_RDATA[18]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[19] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[19]),
        .Q(S_AXI_RDATA[19]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(S_AXI_RDATA[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[20] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[20]),
        .Q(S_AXI_RDATA[20]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[21] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[21]),
        .Q(S_AXI_RDATA[21]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[22] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[22]),
        .Q(S_AXI_RDATA[22]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[23] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[23]),
        .Q(S_AXI_RDATA[23]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[24] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[24]),
        .Q(S_AXI_RDATA[24]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[25] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[25]),
        .Q(S_AXI_RDATA[25]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[26] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[26]),
        .Q(S_AXI_RDATA[26]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[27] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[27]),
        .Q(S_AXI_RDATA[27]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[28] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[28]),
        .Q(S_AXI_RDATA[28]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[29] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[29]),
        .Q(S_AXI_RDATA[29]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(S_AXI_RDATA[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(S_AXI_RDATA[30]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[31] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[31]),
        .Q(S_AXI_RDATA[31]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(S_AXI_RDATA[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(S_AXI_RDATA[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(S_AXI_RDATA[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(S_AXI_RDATA[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(S_AXI_RDATA[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(S_AXI_RDATA[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(S_AXI_ACLK),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(S_AXI_RDATA[9]),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h0F88)) 
    axi_rvalid_i_1
       (.I0(S_AXI_ARREADY),
        .I1(S_AXI_ARVALID),
        .I2(S_AXI_RREADY),
        .I3(S_AXI_RVALID),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(S_AXI_RVALID),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h08)) 
    axi_wready_i_1
       (.I0(S_AXI_WVALID),
        .I1(S_AXI_AWVALID),
        .I2(S_AXI_WREADY),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFBFFFF00080000)) 
    ena_irq_i_1
       (.I0(S_AXI_WDATA[0]),
        .I1(ena_irq_i_2_n_0),
        .I2(axi_awaddr[2]),
        .I3(axi_awaddr[3]),
        .I4(ena_irq_i_3_n_0),
        .I5(ena_irq_reg_n_0),
        .O(ena_irq_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    ena_irq_i_2
       (.I0(S_AXI_WREADY),
        .I1(S_AXI_AWREADY),
        .O(ena_irq_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ena_irq_i_3
       (.I0(S_AXI_AWVALID),
        .I1(S_AXI_WVALID),
        .O(ena_irq_i_3_n_0));
  FDRE ena_irq_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(ena_irq_i_1_n_0),
        .Q(ena_irq_reg_n_0),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hF7FF)) 
    rd_fifo_i_1
       (.I0(S_AXI_ARESETN),
        .I1(S_AXI_ARREADY),
        .I2(S_AXI_RVALID),
        .I3(S_AXI_ARVALID),
        .O(rd_fifo_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h1)) 
    rd_fifo_i_2
       (.I0(p_0_in[0]),
        .I1(p_0_in[1]),
        .O(rd_fifo_i_2_n_0));
  FDRE rd_fifo_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(rd_fifo_i_2_n_0),
        .Q(rd_fifo),
        .R(rd_fifo_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    rd_pack_fifo_i_1
       (.I0(p_0_in[0]),
        .I1(p_0_in[1]),
        .O(rd_pack_fifo_i_1_n_0));
  FDRE rd_pack_fifo_reg
       (.C(S_AXI_ACLK),
        .CE(1'b1),
        .D(rd_pack_fifo_i_1_n_0),
        .Q(rd_pack_fifo_reg_n_0),
        .R(rd_fifo_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "tpx4_sc_in" *) 
module design_1_timepix4_sc_in_AXI_0_0_tpx4_sc_in
   (sc_irq,
    D,
    sc_clk_out,
    S_AXI_ACLK,
    rd_en,
    ram_empty_fb_i_reg,
    sc_data_out,
    S_AXI_ARESETN,
    tpx_reset_n,
    sc_irq_0,
    Q);
  output sc_irq;
  output [31:0]D;
  input sc_clk_out;
  input S_AXI_ACLK;
  input rd_en;
  input ram_empty_fb_i_reg;
  input sc_data_out;
  input S_AXI_ARESETN;
  input tpx_reset_n;
  input sc_irq_0;
  input [1:0]Q;

  wire [31:0]D;
  wire [1:0]Q;
  wire S_AXI_ACLK;
  wire S_AXI_ARESETN;
  wire [4:0]clk_cnt;
  wire \clk_cnt[3]_i_1_n_0 ;
  wire \clk_cnt[3]_i_2_n_0 ;
  wire \clk_cnt[4]_i_2_n_0 ;
  wire \clk_cnt_reg_n_0_[0] ;
  wire \clk_cnt_reg_n_0_[1] ;
  wire \clk_cnt_reg_n_0_[2] ;
  wire \clk_cnt_reg_n_0_[3] ;
  wire \clk_cnt_reg_n_0_[4] ;
  wire \cmd_sr_reg_n_0_[0] ;
  wire \cmd_sr_reg_n_0_[1] ;
  wire \cmd_sr_reg_n_0_[23] ;
  wire \cmd_sr_reg_n_0_[24] ;
  wire \cmd_sr_reg_n_0_[25] ;
  wire \cmd_sr_reg_n_0_[26] ;
  wire \cmd_sr_reg_n_0_[27] ;
  wire \cmd_sr_reg_n_0_[28] ;
  wire \cmd_sr_reg_n_0_[29] ;
  wire \cmd_sr_reg_n_0_[2] ;
  wire \cmd_sr_reg_n_0_[30] ;
  wire \cmd_sr_reg_n_0_[31] ;
  wire \cmd_sr_reg_n_0_[3] ;
  wire \cmd_sr_reg_n_0_[4] ;
  wire \cmd_sr_reg_n_0_[5] ;
  wire \cmd_sr_reg_n_0_[6] ;
  wire \cmd_sr_reg_n_0_[7] ;
  wire [1:0]cmd_st;
  wire \cmd_st[0]_i_1_n_0 ;
  wire \cmd_st[1]_i_1_n_0 ;
  wire \cmd_st[1]_i_3_n_0 ;
  wire \cmd_st[1]_i_4_n_0 ;
  wire \cmd_st[1]_i_5_n_0 ;
  wire \cmd_st[1]_i_6_n_0 ;
  wire [1:1]cmd_st__0;
  wire [31:0]din;
  wire [10:0]fifo_count;
  wire fifo_din;
  wire [31:0]fifo_dout;
  wire fifo_empty;
  wire [0:0]in19;
  wire int_sc_irq;
  wire irq_i_1_n_0;
  wire irq_i_2_n_0;
  wire irq_reg_n_0;
  wire [14:0]p_0_in;
  wire [10:0]pack_fifo_count;
  wire [31:0]pack_fifo_dout;
  wire pack_fifo_empty;
  wire packet_data_i_1_n_0;
  wire packet_data_i_2_n_0;
  wire packet_data_i_3_n_0;
  wire packet_data_i_4_n_0;
  wire packet_data_i_5_n_0;
  wire packet_data_reg_n_0;
  wire ram_empty_fb_i_reg;
  wire rd_en;
  wire read_i_1_n_0;
  wire read_reg_n_0;
  wire rst;
  wire sc_clk_out;
  wire sc_data_out;
  wire sc_irq;
  wire sc_irq0__0;
  wire sc_irq_0;
  wire sc_irq_i_1_n_0;
  wire tpx_reset_n;
  wire word_cnt;
  wire word_cnt0;
  wire [7:0]word_cnt0_in;
  wire \word_cnt[1]_i_2_n_0 ;
  wire \word_cnt[2]_i_2_n_0 ;
  wire \word_cnt[2]_i_3_n_0 ;
  wire \word_cnt[2]_i_4_n_0 ;
  wire \word_cnt[2]_i_5_n_0 ;
  wire \word_cnt[2]_i_6_n_0 ;
  wire \word_cnt[2]_i_7_n_0 ;
  wire \word_cnt[3]_i_2_n_0 ;
  wire \word_cnt[3]_i_3_n_0 ;
  wire \word_cnt[3]_i_4_n_0 ;
  wire \word_cnt[3]_i_5_n_0 ;
  wire \word_cnt[3]_i_6_n_0 ;
  wire \word_cnt[3]_i_7_n_0 ;
  wire \word_cnt[4]_i_2_n_0 ;
  wire \word_cnt[5]_i_2_n_0 ;
  wire \word_cnt[6]_i_2_n_0 ;
  wire \word_cnt[6]_i_3_n_0 ;
  wire \word_cnt[6]_i_4_n_0 ;
  wire \word_cnt[7]_i_4_n_0 ;
  wire \word_cnt[7]_i_5_n_0 ;
  wire \word_cnt[7]_i_6_n_0 ;
  wire \word_cnt_reg_n_0_[0] ;
  wire \word_cnt_reg_n_0_[1] ;
  wire \word_cnt_reg_n_0_[2] ;
  wire \word_cnt_reg_n_0_[3] ;
  wire \word_cnt_reg_n_0_[4] ;
  wire \word_cnt_reg_n_0_[5] ;
  wire \word_cnt_reg_n_0_[6] ;
  wire \word_cnt_reg_n_0_[7] ;
  wire wr_fifo_i_1_n_0;
  wire wr_fifo_i_2_n_0;
  wire wr_fifo_reg_n_0;
  wire wr_pack_fifo;
  wire wr_pack_fifo_i_10_n_0;
  wire wr_pack_fifo_i_11_n_0;
  wire wr_pack_fifo_i_12_n_0;
  wire wr_pack_fifo_i_13_n_0;
  wire wr_pack_fifo_i_14_n_0;
  wire wr_pack_fifo_i_15_n_0;
  wire wr_pack_fifo_i_16_n_0;
  wire wr_pack_fifo_i_17_n_0;
  wire wr_pack_fifo_i_18_n_0;
  wire wr_pack_fifo_i_1_n_0;
  wire wr_pack_fifo_i_2_n_0;
  wire wr_pack_fifo_i_3_n_0;
  wire wr_pack_fifo_i_4_n_0;
  wire wr_pack_fifo_i_5_n_0;
  wire wr_pack_fifo_i_7_n_0;
  wire wr_pack_fifo_i_8_n_0;
  wire wr_pack_fifo_i_9_n_0;
  wire wr_pack_fifo_reg_n_0;
  wire NLW_fifo_full_UNCONNECTED;
  wire NLW_fifo_rd_rst_busy_UNCONNECTED;
  wire NLW_fifo_wr_rst_busy_UNCONNECTED;
  wire [10:0]NLW_fifo_wr_data_count_UNCONNECTED;
  wire NLW_pack_fifo_full_UNCONNECTED;
  wire NLW_pack_fifo_rd_rst_busy_UNCONNECTED;
  wire NLW_pack_fifo_wr_rst_busy_UNCONNECTED;
  wire [10:0]NLW_pack_fifo_wr_data_count_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_1 
       (.I0(pack_fifo_dout[0]),
        .I1(fifo_empty),
        .I2(Q[0]),
        .I3(fifo_count[0]),
        .I4(Q[1]),
        .I5(fifo_dout[0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[10]_i_1 
       (.I0(pack_fifo_dout[10]),
        .I1(Q[0]),
        .I2(fifo_count[10]),
        .I3(Q[1]),
        .I4(fifo_dout[10]),
        .O(D[10]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[11]_i_1 
       (.I0(pack_fifo_dout[11]),
        .I1(Q[0]),
        .I2(fifo_dout[11]),
        .I3(Q[1]),
        .O(D[11]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[12]_i_1 
       (.I0(pack_fifo_dout[12]),
        .I1(Q[0]),
        .I2(fifo_dout[12]),
        .I3(Q[1]),
        .O(D[12]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[13]_i_1 
       (.I0(pack_fifo_dout[13]),
        .I1(Q[0]),
        .I2(fifo_dout[13]),
        .I3(Q[1]),
        .O(D[13]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[14]_i_1 
       (.I0(pack_fifo_dout[14]),
        .I1(Q[0]),
        .I2(fifo_dout[14]),
        .I3(Q[1]),
        .O(D[14]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[15]_i_1 
       (.I0(pack_fifo_dout[15]),
        .I1(Q[0]),
        .I2(fifo_dout[15]),
        .I3(Q[1]),
        .O(D[15]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[16]_i_1 
       (.I0(pack_fifo_dout[16]),
        .I1(Q[0]),
        .I2(pack_fifo_count[0]),
        .I3(Q[1]),
        .I4(fifo_dout[16]),
        .O(D[16]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[17]_i_1 
       (.I0(pack_fifo_dout[17]),
        .I1(Q[0]),
        .I2(pack_fifo_count[1]),
        .I3(Q[1]),
        .I4(fifo_dout[17]),
        .O(D[17]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[18]_i_1 
       (.I0(pack_fifo_dout[18]),
        .I1(Q[0]),
        .I2(pack_fifo_count[2]),
        .I3(Q[1]),
        .I4(fifo_dout[18]),
        .O(D[18]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[19]_i_1 
       (.I0(pack_fifo_dout[19]),
        .I1(Q[0]),
        .I2(pack_fifo_count[3]),
        .I3(Q[1]),
        .I4(fifo_dout[19]),
        .O(D[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_1 
       (.I0(pack_fifo_dout[1]),
        .I1(pack_fifo_empty),
        .I2(Q[0]),
        .I3(fifo_count[1]),
        .I4(Q[1]),
        .I5(fifo_dout[1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[20]_i_1 
       (.I0(pack_fifo_dout[20]),
        .I1(Q[0]),
        .I2(pack_fifo_count[4]),
        .I3(Q[1]),
        .I4(fifo_dout[20]),
        .O(D[20]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[21]_i_1 
       (.I0(pack_fifo_dout[21]),
        .I1(Q[0]),
        .I2(pack_fifo_count[5]),
        .I3(Q[1]),
        .I4(fifo_dout[21]),
        .O(D[21]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[22]_i_1 
       (.I0(pack_fifo_dout[22]),
        .I1(Q[0]),
        .I2(pack_fifo_count[6]),
        .I3(Q[1]),
        .I4(fifo_dout[22]),
        .O(D[22]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[23]_i_1 
       (.I0(pack_fifo_dout[23]),
        .I1(Q[0]),
        .I2(pack_fifo_count[7]),
        .I3(Q[1]),
        .I4(fifo_dout[23]),
        .O(D[23]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[24]_i_1 
       (.I0(pack_fifo_dout[24]),
        .I1(Q[0]),
        .I2(pack_fifo_count[8]),
        .I3(Q[1]),
        .I4(fifo_dout[24]),
        .O(D[24]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[25]_i_1 
       (.I0(pack_fifo_dout[25]),
        .I1(Q[0]),
        .I2(pack_fifo_count[9]),
        .I3(Q[1]),
        .I4(fifo_dout[25]),
        .O(D[25]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[26]_i_1 
       (.I0(pack_fifo_dout[26]),
        .I1(Q[0]),
        .I2(pack_fifo_count[10]),
        .I3(Q[1]),
        .I4(fifo_dout[26]),
        .O(D[26]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[27]_i_1 
       (.I0(pack_fifo_dout[27]),
        .I1(Q[0]),
        .I2(fifo_dout[27]),
        .I3(Q[1]),
        .O(D[27]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[28]_i_1 
       (.I0(pack_fifo_dout[28]),
        .I1(Q[0]),
        .I2(fifo_dout[28]),
        .I3(Q[1]),
        .O(D[28]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[29]_i_1 
       (.I0(pack_fifo_dout[29]),
        .I1(Q[0]),
        .I2(fifo_dout[29]),
        .I3(Q[1]),
        .O(D[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_1 
       (.I0(pack_fifo_dout[2]),
        .I1(int_sc_irq),
        .I2(Q[0]),
        .I3(fifo_count[2]),
        .I4(Q[1]),
        .I5(fifo_dout[2]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[30]_i_1 
       (.I0(pack_fifo_dout[30]),
        .I1(Q[0]),
        .I2(fifo_dout[30]),
        .I3(Q[1]),
        .O(D[30]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[31]_i_2 
       (.I0(pack_fifo_dout[31]),
        .I1(Q[0]),
        .I2(fifo_dout[31]),
        .I3(Q[1]),
        .O(D[31]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[3]_i_1 
       (.I0(pack_fifo_dout[3]),
        .I1(Q[0]),
        .I2(fifo_count[3]),
        .I3(Q[1]),
        .I4(fifo_dout[3]),
        .O(D[3]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[4]_i_1 
       (.I0(pack_fifo_dout[4]),
        .I1(Q[0]),
        .I2(fifo_count[4]),
        .I3(Q[1]),
        .I4(fifo_dout[4]),
        .O(D[4]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[5]_i_1 
       (.I0(pack_fifo_dout[5]),
        .I1(Q[0]),
        .I2(fifo_count[5]),
        .I3(Q[1]),
        .I4(fifo_dout[5]),
        .O(D[5]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[6]_i_1 
       (.I0(pack_fifo_dout[6]),
        .I1(Q[0]),
        .I2(fifo_count[6]),
        .I3(Q[1]),
        .I4(fifo_dout[6]),
        .O(D[6]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[7]_i_1 
       (.I0(pack_fifo_dout[7]),
        .I1(Q[0]),
        .I2(fifo_count[7]),
        .I3(Q[1]),
        .I4(fifo_dout[7]),
        .O(D[7]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[8]_i_1 
       (.I0(pack_fifo_dout[8]),
        .I1(Q[0]),
        .I2(fifo_count[8]),
        .I3(Q[1]),
        .I4(fifo_dout[8]),
        .O(D[8]));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \axi_rdata[9]_i_1 
       (.I0(pack_fifo_dout[9]),
        .I1(Q[0]),
        .I2(fifo_count[9]),
        .I3(Q[1]),
        .I4(fifo_dout[9]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \clk_cnt[0]_i_1 
       (.I0(cmd_st[1]),
        .I1(cmd_st[0]),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .O(clk_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h0EE0)) 
    \clk_cnt[1]_i_1 
       (.I0(cmd_st[0]),
        .I1(cmd_st[1]),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .O(clk_cnt[1]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT5 #(
    .INIT(32'h0EE0E0E0)) 
    \clk_cnt[2]_i_1 
       (.I0(cmd_st[0]),
        .I1(cmd_st[1]),
        .I2(\clk_cnt_reg_n_0_[2] ),
        .I3(\clk_cnt_reg_n_0_[0] ),
        .I4(\clk_cnt_reg_n_0_[1] ),
        .O(clk_cnt[2]));
  LUT6 #(
    .INIT(64'h000001001100FFFF)) 
    \clk_cnt[3]_i_1 
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(\clk_cnt[4]_i_2_n_0 ),
        .I2(\cmd_st[1]_i_5_n_0 ),
        .I3(\clk_cnt_reg_n_0_[4] ),
        .I4(cmd_st[1]),
        .I5(cmd_st[0]),
        .O(\clk_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \clk_cnt[3]_i_2 
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[2] ),
        .O(\clk_cnt[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE0E00E0EE0E0A080)) 
    \clk_cnt[4]_i_1 
       (.I0(cmd_st[0]),
        .I1(cmd_st[1]),
        .I2(\clk_cnt_reg_n_0_[4] ),
        .I3(\cmd_st[1]_i_5_n_0 ),
        .I4(\clk_cnt[4]_i_2_n_0 ),
        .I5(\clk_cnt_reg_n_0_[3] ),
        .O(clk_cnt[4]));
  LUT3 #(
    .INIT(8'h7F)) 
    \clk_cnt[4]_i_2 
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .O(\clk_cnt[4]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_cnt_reg[0] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(clk_cnt[0]),
        .Q(\clk_cnt_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_cnt_reg[1] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(clk_cnt[1]),
        .Q(\clk_cnt_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_cnt_reg[2] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(clk_cnt[2]),
        .Q(\clk_cnt_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_cnt_reg[3] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\clk_cnt[3]_i_2_n_0 ),
        .Q(\clk_cnt_reg_n_0_[3] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_cnt_reg[4] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(clk_cnt[4]),
        .Q(\clk_cnt_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[0] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(in19),
        .Q(\cmd_sr_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[10] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[1]),
        .Q(p_0_in[2]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[11] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(p_0_in[3]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[12] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(p_0_in[4]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[13] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[4]),
        .Q(p_0_in[5]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[14] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[5]),
        .Q(p_0_in[6]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[15] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[6]),
        .Q(p_0_in[7]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[16] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[7]),
        .Q(p_0_in[8]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[17] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[8]),
        .Q(p_0_in[9]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[18] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[9]),
        .Q(p_0_in[10]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[19] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[10]),
        .Q(p_0_in[11]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[1] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[0] ),
        .Q(\cmd_sr_reg_n_0_[1] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[20] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[11]),
        .Q(p_0_in[12]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[21] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[12]),
        .Q(p_0_in[13]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[22] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[13]),
        .Q(p_0_in[14]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[23] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[14]),
        .Q(\cmd_sr_reg_n_0_[23] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[24] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[23] ),
        .Q(\cmd_sr_reg_n_0_[24] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[25] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[24] ),
        .Q(\cmd_sr_reg_n_0_[25] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[26] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[25] ),
        .Q(\cmd_sr_reg_n_0_[26] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[27] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[26] ),
        .Q(\cmd_sr_reg_n_0_[27] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[28] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[27] ),
        .Q(\cmd_sr_reg_n_0_[28] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[29] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[28] ),
        .Q(\cmd_sr_reg_n_0_[29] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[2] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[1] ),
        .Q(\cmd_sr_reg_n_0_[2] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[30] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[29] ),
        .Q(\cmd_sr_reg_n_0_[30] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[31] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[30] ),
        .Q(\cmd_sr_reg_n_0_[31] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[3] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[2] ),
        .Q(\cmd_sr_reg_n_0_[3] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[4] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[3] ),
        .Q(\cmd_sr_reg_n_0_[4] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[5] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[4] ),
        .Q(\cmd_sr_reg_n_0_[5] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[6] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[5] ),
        .Q(\cmd_sr_reg_n_0_[6] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[7] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[6] ),
        .Q(\cmd_sr_reg_n_0_[7] ),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[8] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(\cmd_sr_reg_n_0_[7] ),
        .Q(p_0_in[0]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cmd_sr_reg[9] 
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(p_0_in[0]),
        .Q(p_0_in[1]),
        .R(\clk_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'h45)) 
    \cmd_st[0]_i_1 
       (.I0(cmd_st[0]),
        .I1(read_reg_n_0),
        .I2(cmd_st[1]),
        .O(\cmd_st[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFBEABAA)) 
    \cmd_st[1]_i_1 
       (.I0(\cmd_st[1]_i_3_n_0 ),
        .I1(cmd_st[0]),
        .I2(cmd_st[1]),
        .I3(in19),
        .I4(\cmd_st[1]_i_4_n_0 ),
        .O(\cmd_st[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h5022)) 
    \cmd_st[1]_i_2 
       (.I0(cmd_st[0]),
        .I1(\cmd_st[1]_i_5_n_0 ),
        .I2(read_reg_n_0),
        .I3(cmd_st[1]),
        .O(cmd_st__0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \cmd_st[1]_i_3 
       (.I0(\word_cnt[7]_i_5_n_0 ),
        .I1(\word_cnt_reg_n_0_[6] ),
        .I2(\word_cnt[7]_i_6_n_0 ),
        .I3(\word_cnt_reg_n_0_[7] ),
        .O(\cmd_st[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \cmd_st[1]_i_4 
       (.I0(\clk_cnt_reg_n_0_[4] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .I4(\clk_cnt_reg_n_0_[3] ),
        .O(\cmd_st[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFFFFFFFFFFF)) 
    \cmd_st[1]_i_5 
       (.I0(p_0_in[12]),
        .I1(p_0_in[14]),
        .I2(p_0_in[13]),
        .I3(\cmd_sr_reg_n_0_[23] ),
        .I4(p_0_in[8]),
        .I5(\cmd_st[1]_i_6_n_0 ),
        .O(\cmd_st[1]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cmd_st[1]_i_6 
       (.I0(p_0_in[9]),
        .I1(p_0_in[10]),
        .O(\cmd_st[1]_i_6_n_0 ));
  (* FSM_ENCODED_STATES = "st_rd_sync:01,st_get_reg_status:10,st_idle:00,st_read:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \cmd_st_reg[0] 
       (.C(sc_clk_out),
        .CE(\cmd_st[1]_i_1_n_0 ),
        .D(\cmd_st[0]_i_1_n_0 ),
        .Q(cmd_st[0]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "st_rd_sync:01,st_get_reg_status:10,st_idle:00,st_read:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \cmd_st_reg[1] 
       (.C(sc_clk_out),
        .CE(\cmd_st[1]_i_1_n_0 ),
        .D(cmd_st__0),
        .Q(cmd_st[1]),
        .R(1'b0));
  (* CHECK_LICENSE_TYPE = "sc_fifo_1024x32,fifo_generator_v13_2_14,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "fifo_generator_v13_2_14,Vivado 2025.2" *) 
  design_1_timepix4_sc_in_AXI_0_0_sc_fifo_1024x32__xdcDup__1 fifo
       (.din(din),
        .dout(fifo_dout),
        .empty(fifo_empty),
        .full(NLW_fifo_full_UNCONNECTED),
        .rd_clk(S_AXI_ACLK),
        .rd_data_count(fifo_count),
        .rd_en(rd_en),
        .rd_rst_busy(NLW_fifo_rd_rst_busy_UNCONNECTED),
        .rst(rst),
        .wr_clk(sc_clk_out),
        .wr_data_count(NLW_fifo_wr_data_count_UNCONNECTED[10:0]),
        .wr_en(wr_fifo_reg_n_0),
        .wr_rst_busy(NLW_fifo_wr_rst_busy_UNCONNECTED));
  LUT6 #(
    .INIT(64'h2020020200020000)) 
    \fifo_din[31]_i_1 
       (.I0(\clk_cnt_reg_n_0_[4] ),
        .I1(\clk_cnt[4]_i_2_n_0 ),
        .I2(\clk_cnt_reg_n_0_[3] ),
        .I3(\cmd_st[1]_i_5_n_0 ),
        .I4(cmd_st[0]),
        .I5(cmd_st[1]),
        .O(fifo_din));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[0] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[0] ),
        .Q(din[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[10] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[2]),
        .Q(din[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[11] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[3]),
        .Q(din[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[12] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[4]),
        .Q(din[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[13] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[5]),
        .Q(din[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[14] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[6]),
        .Q(din[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[15] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[7]),
        .Q(din[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[16] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[8]),
        .Q(din[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[17] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[9]),
        .Q(din[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[18] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[10]),
        .Q(din[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[19] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[11]),
        .Q(din[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[1] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[1] ),
        .Q(din[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[20] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[12]),
        .Q(din[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[21] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[13]),
        .Q(din[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[22] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[14]),
        .Q(din[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[23] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[23] ),
        .Q(din[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[24] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[24] ),
        .Q(din[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[25] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[25] ),
        .Q(din[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[26] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[26] ),
        .Q(din[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[27] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[27] ),
        .Q(din[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[28] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[28] ),
        .Q(din[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[29] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[29] ),
        .Q(din[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[2] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[2] ),
        .Q(din[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[30] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[30] ),
        .Q(din[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[31] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[31] ),
        .Q(din[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[3] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[3] ),
        .Q(din[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[4] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[4] ),
        .Q(din[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[5] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[5] ),
        .Q(din[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[6] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[6] ),
        .Q(din[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[7] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(\cmd_sr_reg_n_0_[7] ),
        .Q(din[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[8] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[0]),
        .Q(din[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_din_reg[9] 
       (.C(sc_clk_out),
        .CE(fifo_din),
        .D(p_0_in[1]),
        .Q(din[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h7)) 
    fifo_i_1
       (.I0(S_AXI_ARESETN),
        .I1(tpx_reset_n),
        .O(rst));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF0002)) 
    irq_i_1
       (.I0(\word_cnt[7]_i_4_n_0 ),
        .I1(read_reg_n_0),
        .I2(\clk_cnt_reg_n_0_[3] ),
        .I3(irq_i_2_n_0),
        .I4(\cmd_st[1]_i_3_n_0 ),
        .I5(irq_reg_n_0),
        .O(irq_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h7)) 
    irq_i_2
       (.I0(\clk_cnt_reg_n_0_[1] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .O(irq_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    irq_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(irq_i_1_n_0),
        .Q(irq_reg_n_0),
        .R(word_cnt0));
  (* CHECK_LICENSE_TYPE = "sc_fifo_1024x32,fifo_generator_v13_2_14,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "fifo_generator_v13_2_14,Vivado 2025.2" *) 
  design_1_timepix4_sc_in_AXI_0_0_sc_fifo_1024x32 pack_fifo
       (.din(din),
        .dout(pack_fifo_dout),
        .empty(pack_fifo_empty),
        .full(NLW_pack_fifo_full_UNCONNECTED),
        .rd_clk(S_AXI_ACLK),
        .rd_data_count(pack_fifo_count),
        .rd_en(ram_empty_fb_i_reg),
        .rd_rst_busy(NLW_pack_fifo_rd_rst_busy_UNCONNECTED),
        .rst(rst),
        .wr_clk(sc_clk_out),
        .wr_data_count(NLW_pack_fifo_wr_data_count_UNCONNECTED[10:0]),
        .wr_en(wr_pack_fifo_reg_n_0),
        .wr_rst_busy(NLW_pack_fifo_wr_rst_busy_UNCONNECTED));
  LUT6 #(
    .INIT(64'hFFFFFFFB00000008)) 
    packet_data_i_1
       (.I0(read_reg_n_0),
        .I1(packet_data_i_2_n_0),
        .I2(packet_data_i_3_n_0),
        .I3(packet_data_i_4_n_0),
        .I4(packet_data_i_5_n_0),
        .I5(packet_data_reg_n_0),
        .O(packet_data_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h40000000)) 
    packet_data_i_2
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(read_reg_n_0),
        .I2(\word_cnt[7]_i_4_n_0 ),
        .I3(\clk_cnt_reg_n_0_[2] ),
        .I4(\clk_cnt_reg_n_0_[1] ),
        .O(packet_data_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    packet_data_i_3
       (.I0(p_0_in[8]),
        .I1(p_0_in[7]),
        .I2(p_0_in[6]),
        .O(packet_data_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFD)) 
    packet_data_i_4
       (.I0(p_0_in[14]),
        .I1(p_0_in[12]),
        .I2(p_0_in[11]),
        .I3(p_0_in[5]),
        .I4(p_0_in[3]),
        .I5(p_0_in[4]),
        .O(packet_data_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFBFFFFFFFFFFFF)) 
    packet_data_i_5
       (.I0(p_0_in[10]),
        .I1(p_0_in[9]),
        .I2(p_0_in[13]),
        .I3(p_0_in[2]),
        .I4(p_0_in[0]),
        .I5(p_0_in[1]),
        .O(packet_data_i_5_n_0));
  FDRE packet_data_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(packet_data_i_1_n_0),
        .Q(packet_data_reg_n_0),
        .R(word_cnt0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT5 #(
    .INIT(32'hFFFF0800)) 
    read_i_1
       (.I0(\cmd_st[1]_i_4_n_0 ),
        .I1(\cmd_sr_reg_n_0_[0] ),
        .I2(cmd_st[1]),
        .I3(cmd_st[0]),
        .I4(read_reg_n_0),
        .O(read_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    read_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(read_i_1_n_0),
        .Q(read_reg_n_0),
        .R(word_cnt0));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    sc_data_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(sc_data_out),
        .Q(in19),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hFB)) 
    sc_irq0
       (.I0(rd_en),
        .I1(S_AXI_ARESETN),
        .I2(ram_empty_fb_i_reg),
        .O(sc_irq0__0));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sc_irq_INST_0
       (.I0(int_sc_irq),
        .I1(sc_irq_0),
        .O(sc_irq));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'hE)) 
    sc_irq_i_1
       (.I0(irq_reg_n_0),
        .I1(int_sc_irq),
        .O(sc_irq_i_1_n_0));
  FDCE sc_irq_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .CLR(sc_irq0__0),
        .D(sc_irq_i_1_n_0),
        .Q(int_sc_irq));
  LUT6 #(
    .INIT(64'h0000EF00EF00EF00)) 
    \word_cnt[0]_i_1 
       (.I0(\word_cnt[2]_i_3_n_0 ),
        .I1(\word_cnt[3]_i_2_n_0 ),
        .I2(\word_cnt[2]_i_2_n_0 ),
        .I3(cmd_st[1]),
        .I4(cmd_st[0]),
        .I5(\word_cnt_reg_n_0_[0] ),
        .O(word_cnt0_in[0]));
  LUT6 #(
    .INIT(64'h00000000EEEEFEEE)) 
    \word_cnt[1]_i_1 
       (.I0(\word_cnt[2]_i_3_n_0 ),
        .I1(\word_cnt[3]_i_2_n_0 ),
        .I2(p_0_in[13]),
        .I3(p_0_in[14]),
        .I4(p_0_in[12]),
        .I5(\word_cnt[1]_i_2_n_0 ),
        .O(word_cnt0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h60FF)) 
    \word_cnt[1]_i_2 
       (.I0(\word_cnt_reg_n_0_[1] ),
        .I1(\word_cnt_reg_n_0_[0] ),
        .I2(cmd_st[0]),
        .I3(cmd_st[1]),
        .O(\word_cnt[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00D0D0D0D0D000D0)) 
    \word_cnt[2]_i_1 
       (.I0(\word_cnt[2]_i_2_n_0 ),
        .I1(\word_cnt[2]_i_3_n_0 ),
        .I2(cmd_st[1]),
        .I3(cmd_st[0]),
        .I4(\word_cnt[2]_i_4_n_0 ),
        .I5(\word_cnt_reg_n_0_[2] ),
        .O(word_cnt0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hBF)) 
    \word_cnt[2]_i_2 
       (.I0(p_0_in[12]),
        .I1(p_0_in[14]),
        .I2(p_0_in[13]),
        .O(\word_cnt[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAEAEA)) 
    \word_cnt[2]_i_3 
       (.I0(cmd_st[0]),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(\word_cnt[2]_i_5_n_0 ),
        .I4(\word_cnt[2]_i_6_n_0 ),
        .O(\word_cnt[2]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \word_cnt[2]_i_4 
       (.I0(\word_cnt_reg_n_0_[0] ),
        .I1(\word_cnt_reg_n_0_[1] ),
        .O(\word_cnt[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000020000)) 
    \word_cnt[2]_i_5 
       (.I0(\word_cnt[2]_i_7_n_0 ),
        .I1(packet_data_i_3_n_0),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[14]),
        .I5(p_0_in[4]),
        .O(\word_cnt[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFFFFFFFFFF)) 
    \word_cnt[2]_i_6 
       (.I0(wr_pack_fifo_i_3_n_0),
        .I1(p_0_in[14]),
        .I2(p_0_in[12]),
        .I3(p_0_in[3]),
        .I4(p_0_in[2]),
        .I5(wr_pack_fifo_i_13_n_0),
        .O(\word_cnt[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \word_cnt[2]_i_7 
       (.I0(p_0_in[10]),
        .I1(p_0_in[9]),
        .I2(p_0_in[13]),
        .I3(p_0_in[2]),
        .I4(p_0_in[12]),
        .I5(p_0_in[11]),
        .O(\word_cnt[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h008AAA8AAA8A008A)) 
    \word_cnt[3]_i_1 
       (.I0(cmd_st[1]),
        .I1(\word_cnt[3]_i_2_n_0 ),
        .I2(\word_cnt[3]_i_3_n_0 ),
        .I3(cmd_st[0]),
        .I4(\word_cnt[3]_i_4_n_0 ),
        .I5(\word_cnt_reg_n_0_[3] ),
        .O(word_cnt0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT5 #(
    .INIT(32'h80FF8080)) 
    \word_cnt[3]_i_2 
       (.I0(p_0_in[12]),
        .I1(p_0_in[14]),
        .I2(p_0_in[13]),
        .I3(\word_cnt[3]_i_5_n_0 ),
        .I4(\word_cnt[3]_i_6_n_0 ),
        .O(\word_cnt[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \word_cnt[3]_i_3 
       (.I0(\word_cnt[2]_i_2_n_0 ),
        .I1(p_0_in[9]),
        .I2(p_0_in[10]),
        .I3(p_0_in[8]),
        .I4(p_0_in[11]),
        .O(\word_cnt[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \word_cnt[3]_i_4 
       (.I0(\word_cnt_reg_n_0_[1] ),
        .I1(\word_cnt_reg_n_0_[0] ),
        .I2(\word_cnt_reg_n_0_[2] ),
        .O(\word_cnt[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \word_cnt[3]_i_5 
       (.I0(\word_cnt[3]_i_7_n_0 ),
        .I1(p_0_in[13]),
        .I2(p_0_in[2]),
        .I3(\cmd_sr_reg_n_0_[23] ),
        .I4(p_0_in[1]),
        .O(\word_cnt[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \word_cnt[3]_i_6 
       (.I0(wr_pack_fifo_i_13_n_0),
        .I1(p_0_in[14]),
        .I2(p_0_in[3]),
        .I3(p_0_in[12]),
        .I4(p_0_in[0]),
        .O(\word_cnt[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \word_cnt[3]_i_7 
       (.I0(p_0_in[11]),
        .I1(p_0_in[10]),
        .I2(p_0_in[9]),
        .I3(p_0_in[8]),
        .O(\word_cnt[3]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT5 #(
    .INIT(32'hEBAAAAAA)) 
    \word_cnt[4]_i_1 
       (.I0(\word_cnt[6]_i_2_n_0 ),
        .I1(\word_cnt_reg_n_0_[4] ),
        .I2(\word_cnt[4]_i_2_n_0 ),
        .I3(cmd_st[0]),
        .I4(cmd_st[1]),
        .O(word_cnt0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \word_cnt[4]_i_2 
       (.I0(\word_cnt_reg_n_0_[3] ),
        .I1(\word_cnt_reg_n_0_[2] ),
        .I2(\word_cnt_reg_n_0_[0] ),
        .I3(\word_cnt_reg_n_0_[1] ),
        .O(\word_cnt[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEBAAAAAA)) 
    \word_cnt[5]_i_1 
       (.I0(\word_cnt[6]_i_2_n_0 ),
        .I1(\word_cnt_reg_n_0_[5] ),
        .I2(\word_cnt[5]_i_2_n_0 ),
        .I3(cmd_st[0]),
        .I4(cmd_st[1]),
        .O(word_cnt0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \word_cnt[5]_i_2 
       (.I0(\word_cnt_reg_n_0_[4] ),
        .I1(\word_cnt_reg_n_0_[1] ),
        .I2(\word_cnt_reg_n_0_[0] ),
        .I3(\word_cnt_reg_n_0_[2] ),
        .I4(\word_cnt_reg_n_0_[3] ),
        .O(\word_cnt[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF9000)) 
    \word_cnt[6]_i_1 
       (.I0(\word_cnt_reg_n_0_[6] ),
        .I1(\word_cnt[7]_i_6_n_0 ),
        .I2(cmd_st[0]),
        .I3(cmd_st[1]),
        .I4(\word_cnt[6]_i_2_n_0 ),
        .O(word_cnt0_in[6]));
  LUT6 #(
    .INIT(64'h0000000000080000)) 
    \word_cnt[6]_i_2 
       (.I0(p_0_in[13]),
        .I1(\word_cnt[6]_i_3_n_0 ),
        .I2(p_0_in[11]),
        .I3(p_0_in[12]),
        .I4(p_0_in[14]),
        .I5(\word_cnt[6]_i_4_n_0 ),
        .O(\word_cnt[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \word_cnt[6]_i_3 
       (.I0(cmd_st[1]),
        .I1(cmd_st[0]),
        .O(\word_cnt[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \word_cnt[6]_i_4 
       (.I0(p_0_in[9]),
        .I1(p_0_in[10]),
        .I2(p_0_in[8]),
        .O(\word_cnt[6]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \word_cnt[7]_i_1 
       (.I0(cmd_st[1]),
        .I1(cmd_st[0]),
        .O(word_cnt0));
  LUT6 #(
    .INIT(64'hFFFFFFFF00008000)) 
    \word_cnt[7]_i_2 
       (.I0(\clk_cnt_reg_n_0_[1] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\word_cnt[7]_i_4_n_0 ),
        .I3(read_reg_n_0),
        .I4(\clk_cnt_reg_n_0_[3] ),
        .I5(\word_cnt[7]_i_5_n_0 ),
        .O(word_cnt));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'hA802)) 
    \word_cnt[7]_i_3 
       (.I0(cmd_st[0]),
        .I1(\word_cnt_reg_n_0_[6] ),
        .I2(\word_cnt[7]_i_6_n_0 ),
        .I3(\word_cnt_reg_n_0_[7] ),
        .O(word_cnt0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \word_cnt[7]_i_4 
       (.I0(cmd_st[0]),
        .I1(cmd_st[1]),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[4] ),
        .O(\word_cnt[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \word_cnt[7]_i_5 
       (.I0(cmd_st[1]),
        .I1(cmd_st[0]),
        .I2(\clk_cnt_reg_n_0_[4] ),
        .I3(\clk_cnt_reg_n_0_[3] ),
        .I4(\clk_cnt[4]_i_2_n_0 ),
        .O(\word_cnt[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \word_cnt[7]_i_6 
       (.I0(\word_cnt_reg_n_0_[5] ),
        .I1(\word_cnt_reg_n_0_[3] ),
        .I2(\word_cnt_reg_n_0_[2] ),
        .I3(\word_cnt_reg_n_0_[0] ),
        .I4(\word_cnt_reg_n_0_[1] ),
        .I5(\word_cnt_reg_n_0_[4] ),
        .O(\word_cnt[7]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[0] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[0]),
        .Q(\word_cnt_reg_n_0_[0] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[1] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[1]),
        .Q(\word_cnt_reg_n_0_[1] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[2] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[2]),
        .Q(\word_cnt_reg_n_0_[2] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[3] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[3]),
        .Q(\word_cnt_reg_n_0_[3] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[4] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[4]),
        .Q(\word_cnt_reg_n_0_[4] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[5] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[5]),
        .Q(\word_cnt_reg_n_0_[5] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[6] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[6]),
        .Q(\word_cnt_reg_n_0_[6] ),
        .R(word_cnt0));
  FDRE #(
    .INIT(1'b0)) 
    \word_cnt_reg[7] 
       (.C(sc_clk_out),
        .CE(word_cnt),
        .D(word_cnt0_in[7]),
        .Q(\word_cnt_reg_n_0_[7] ),
        .R(word_cnt0));
  LUT6 #(
    .INIT(64'hBBFBBBFB88C8B8C8)) 
    wr_fifo_i_1
       (.I0(wr_fifo_i_2_n_0),
        .I1(cmd_st[1]),
        .I2(\cmd_st[1]_i_4_n_0 ),
        .I3(cmd_st[0]),
        .I4(\cmd_st[1]_i_5_n_0 ),
        .I5(wr_fifo_reg_n_0),
        .O(wr_fifo_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    wr_fifo_i_2
       (.I0(\clk_cnt[4]_i_2_n_0 ),
        .I1(\clk_cnt_reg_n_0_[3] ),
        .I2(\clk_cnt_reg_n_0_[4] ),
        .I3(cmd_st[0]),
        .I4(cmd_st[1]),
        .I5(packet_data_reg_n_0),
        .O(wr_fifo_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    wr_fifo_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(wr_fifo_i_1_n_0),
        .Q(wr_fifo_reg_n_0),
        .R(word_cnt0));
  LUT6 #(
    .INIT(64'hA8AAFFFFA8AA0000)) 
    wr_pack_fifo_i_1
       (.I0(wr_pack_fifo_i_2_n_0),
        .I1(wr_pack_fifo_i_3_n_0),
        .I2(wr_pack_fifo_i_4_n_0),
        .I3(wr_pack_fifo_i_5_n_0),
        .I4(wr_pack_fifo),
        .I5(wr_pack_fifo_reg_n_0),
        .O(wr_pack_fifo_i_1_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    wr_pack_fifo_i_10
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .I3(\clk_cnt_reg_n_0_[3] ),
        .I4(\clk_cnt_reg_n_0_[4] ),
        .I5(cmd_st[0]),
        .O(wr_pack_fifo_i_10_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    wr_pack_fifo_i_11
       (.I0(p_0_in[3]),
        .I1(p_0_in[2]),
        .I2(p_0_in[12]),
        .I3(\cmd_sr_reg_n_0_[31] ),
        .I4(p_0_in[0]),
        .I5(p_0_in[1]),
        .O(wr_pack_fifo_i_11_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    wr_pack_fifo_i_12
       (.I0(\cmd_sr_reg_n_0_[1] ),
        .I1(p_0_in[14]),
        .I2(\cmd_sr_reg_n_0_[24] ),
        .I3(\cmd_sr_reg_n_0_[0] ),
        .O(wr_pack_fifo_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    wr_pack_fifo_i_13
       (.I0(p_0_in[7]),
        .I1(p_0_in[4]),
        .I2(p_0_in[6]),
        .I3(p_0_in[5]),
        .O(wr_pack_fifo_i_13_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    wr_pack_fifo_i_14
       (.I0(\cmd_sr_reg_n_0_[4] ),
        .I1(\cmd_sr_reg_n_0_[3] ),
        .I2(\cmd_sr_reg_n_0_[28] ),
        .I3(\cmd_sr_reg_n_0_[2] ),
        .O(wr_pack_fifo_i_14_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    wr_pack_fifo_i_15
       (.I0(p_0_in[7]),
        .I1(p_0_in[6]),
        .I2(p_0_in[13]),
        .I3(p_0_in[2]),
        .I4(p_0_in[12]),
        .I5(p_0_in[14]),
        .O(wr_pack_fifo_i_15_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_pack_fifo_i_16
       (.I0(\cmd_sr_reg_n_0_[31] ),
        .I1(p_0_in[1]),
        .I2(\cmd_sr_reg_n_0_[28] ),
        .I3(\cmd_sr_reg_n_0_[2] ),
        .O(wr_pack_fifo_i_16_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_pack_fifo_i_17
       (.I0(\cmd_sr_reg_n_0_[7] ),
        .I1(\cmd_sr_reg_n_0_[0] ),
        .I2(\cmd_sr_reg_n_0_[30] ),
        .I3(p_0_in[0]),
        .O(wr_pack_fifo_i_17_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    wr_pack_fifo_i_18
       (.I0(p_0_in[5]),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(\cmd_sr_reg_n_0_[1] ),
        .I4(\cmd_sr_reg_n_0_[6] ),
        .I5(\cmd_sr_reg_n_0_[5] ),
        .O(wr_pack_fifo_i_18_n_0));
  LUT5 #(
    .INIT(32'h0000FE00)) 
    wr_pack_fifo_i_2
       (.I0(wr_pack_fifo_i_7_n_0),
        .I1(wr_pack_fifo_i_8_n_0),
        .I2(wr_pack_fifo_i_9_n_0),
        .I3(packet_data_reg_n_0),
        .I4(wr_pack_fifo_i_10_n_0),
        .O(wr_pack_fifo_i_2_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    wr_pack_fifo_i_3
       (.I0(\cmd_sr_reg_n_0_[23] ),
        .I1(p_0_in[13]),
        .I2(p_0_in[8]),
        .I3(p_0_in[9]),
        .I4(p_0_in[10]),
        .I5(p_0_in[11]),
        .O(wr_pack_fifo_i_3_n_0));
  LUT6 #(
    .INIT(64'hEFFFFFFFFFFFFFFF)) 
    wr_pack_fifo_i_4
       (.I0(wr_pack_fifo_i_11_n_0),
        .I1(wr_pack_fifo_i_12_n_0),
        .I2(\cmd_sr_reg_n_0_[29] ),
        .I3(\cmd_sr_reg_n_0_[26] ),
        .I4(\cmd_sr_reg_n_0_[30] ),
        .I5(\cmd_sr_reg_n_0_[25] ),
        .O(wr_pack_fifo_i_4_n_0));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    wr_pack_fifo_i_5
       (.I0(wr_pack_fifo_i_13_n_0),
        .I1(wr_pack_fifo_i_14_n_0),
        .I2(\cmd_sr_reg_n_0_[6] ),
        .I3(\cmd_sr_reg_n_0_[5] ),
        .I4(\cmd_sr_reg_n_0_[27] ),
        .I5(\cmd_sr_reg_n_0_[7] ),
        .O(wr_pack_fifo_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'hB)) 
    wr_pack_fifo_i_6
       (.I0(cmd_st[1]),
        .I1(cmd_st[0]),
        .O(wr_pack_fifo));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    wr_pack_fifo_i_7
       (.I0(p_0_in[11]),
        .I1(p_0_in[8]),
        .I2(p_0_in[10]),
        .I3(p_0_in[9]),
        .O(wr_pack_fifo_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    wr_pack_fifo_i_8
       (.I0(wr_pack_fifo_i_15_n_0),
        .I1(wr_pack_fifo_i_16_n_0),
        .I2(\cmd_sr_reg_n_0_[29] ),
        .I3(\cmd_sr_reg_n_0_[23] ),
        .I4(\cmd_sr_reg_n_0_[27] ),
        .I5(\cmd_sr_reg_n_0_[4] ),
        .O(wr_pack_fifo_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    wr_pack_fifo_i_9
       (.I0(wr_pack_fifo_i_17_n_0),
        .I1(\cmd_sr_reg_n_0_[26] ),
        .I2(\cmd_sr_reg_n_0_[24] ),
        .I3(\cmd_sr_reg_n_0_[25] ),
        .I4(\cmd_sr_reg_n_0_[3] ),
        .I5(wr_pack_fifo_i_18_n_0),
        .O(wr_pack_fifo_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    wr_pack_fifo_reg
       (.C(sc_clk_out),
        .CE(1'b1),
        .D(wr_pack_fifo_i_1_n_0),
        .Q(wr_pack_fifo_reg_n_0),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) (* xpm_cdc = "GRAY" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) (* xpm_cdc = "GRAY" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_gray__2
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) (* xpm_cdc = "GRAY" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_gray__3
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) (* xpm_cdc = "GRAY" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_gray__4
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) 
(* xpm_cdc = "SINGLE" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_single
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) 
(* xpm_cdc = "SINGLE" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_single__2
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) 
(* xpm_cdc = "SINGLE" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_single__3
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "soft" *) 
(* xpm_cdc = "SINGLE" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_single__4
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "soft" *) (* xpm_cdc = "SYNC_RST" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_sync_rst
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "soft" *) (* xpm_cdc = "SYNC_RST" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_sync_rst__2
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "soft" *) (* xpm_cdc = "SYNC_RST" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_sync_rst__3
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "soft" *) (* xpm_cdc = "SYNC_RST" *) 
module design_1_timepix4_sc_in_AXI_0_0_xpm_cdc_sync_rst__4
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
YqH9kwIC39+qbZg4PSfFsXuB9k9wnuxNryS/CfnEri6Ci9fSC6fsrQ/T/hnt3u/yolbJ8DJa1Qu6
Qnm24A9jLbA+fu3Nsmm6/rM6a4vU6OfVl/gTFd/CiWDutv6Dhn6Lim4uUNPahoOR/A2Yc4Zo2tdI
kMLO9gn9WlH2l3O2oXs=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XJYO2VHd/cnMxQd3i7/2qRhl57dl+doEKuhAunQyv3vpGRG/jlNxj8PqrgLoF0HMdqE3qJUVE/oq
kBSapqjVjLDMOrNGQ+Tc6VGsKMZH8FE/TXHQJ/IM5Iuiu2eozEwwVUomF+7cfqn+9OsVsqCONQ1M
g0oRlangiqasJDhhMfnlGGqwAwmgWRGQA6dmhTuua1s8zdvIv540zY6p5au8cAKVhqyyKK7wbxEE
SGuFqX+NYoyRV+rfWCcWM+hJEmnWS8LNAKkd13YE2+17sPYzUdZ23DmTxXK6KlAxKFW27CBySUfg
qdNXp2DSs2KAQYih27pBNMuHfGbM/ATFPWFvxg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
lYoEi/e8HsDTz6N11EDe/B/iitERmeYndlCklmCluwgb0N4W80JUGVlkd7NlRZHRNhxaNBJPkcjC
n61nO0tb17NwsMwjbY5TF8JWRYTNw1JXCFacvQYrdKv4/7QNQEtwVGiCLxFhOA8aHlWMZIrc2fri
VRMVWaEBcPwCGorlVIM=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QEw9fEsWFbdX0OQLvYs/gl+zyEOW3ak9TdQVaq+0AXXOT3LIqF7wDxJ6ZBnlf9mNbdsUVH5tAz1o
H8u7ihJl1L3THEvugW+TS8hkvVbEA9rKO2vV15KAj4Lla7UdFT/xDfe79RFarlLI7yGrubjgdoRi
QWy//UKsffG7IWNwmoSuppWiWB4ZHJtkunNyIkm70JPGyZF62VxJg1MTT+5LUbZG5vZjjuHZud9w
xJaKv1tFP/x8RVqLU5gPOqGqTW7/nKO2S+450Vo4D9vAmBVVcXpaL1EbSmCvQ+qJmcQKtf9qYFRV
Zko08hbpHjPxstqvTDro01jRzB8592m4xU2TWA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TC7q853CWBPPJgbRfgDV1lmjUwSAtliljShAyNFg8sfRfwDzchthzoSPH1UCHV++E2JXacEKq1lB
UWsNP92U4Xh0/Gu+6esOI0pJb8I+TRTxyBN1I4cRQEfQHcwfhbSdeH3yX9OV3opLEqYmT37hWU+J
zCawYnxVESI0FtRzEXve9gdEWlrKKckrT/hp4mvxxOjvOkOSQBvy0elgUOqh6mEOZl+JnUbsR+Wm
CoZLE1eefMZy3FnVmyDNPv3JPXi88aLXMyimal0MYFkTiS4XJiGT3eAIMIbksehXY+eYi/KFpZWQ
GHpX+lG3UmiWWLwyPakFwKEHbrBc70AlJ2eV9g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
j9nmCKgjPWNChPbpSW6EWLrMA6oCG2JGPoum8px09v0PEAh0DRXZi0J8HPzXUsZgOEMcKpA7X54u
YFcDDCLAQ+urha/eSPbQYHQh4yGCursxAQ1C6LEyNQ2wJ0eLlO2bJeAl/gof06zqsYVM2lLJVNv5
wao1k2bmgPdfpfY3c9vPD0fSMuZPS41EoRS0cQhO5GTZnKdjxm6tEUL3GnTjB8ynSCIbCJUsMtAX
4FRHNa52gudx5B5fagR+lXgFhE7e++rWTJELr7SYB+r5Es8qZLTpCH8TrQxEkV0rY/+e4sAjNE2D
gHw8GD7VcUtc15B8y1BbVmh29qc8Nd3V2i/miA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UkCD6I/Vye4qNoNoa3hIexBXG3xyKUJPAHAjIo7UcNVCDXpMQiYEtPDqExZMfiPlJn2nswCYIfIJ
FYWqMCloKSQyyI/7yZ2EtbyWEklb/P5IyZyvGi6hhFUo/JFTb12b4bK0gZPr+bCDdlVQKTx5GVHz
wptdUJO2omSj8axVMPbLRRtVzlJIZ29dTJ2ATXVXAcBxPnFfHRAMnYYKLeeLExX61vQvpqrkLQHm
XG7hpVzJi56gYKAzxa2BLq072OCVpVS70bfWlhlSTVcSlCrUf+EcarEk4FD8+Ih2NCvrqremG6yn
TtcBn8Xr8M/6zhOYvLi6AD6eArDMKA8n+Ccv8A==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
A5y5QVZU8yjPexRVPioSiAGohCHD5DX5FVobuMyhcgQRExLUhPvnnS8HOtxTj/2IapEcz68gFMGG
Hpi+m725u85/om/Vze9pGIW9Mn328Kz2FIg3W5EvGstfGwY+48LiAGAmTR269JS4lJGVYWYOz7Xk
S8cEsFd2m7j8iyKtARJzD90+UdXq/cIIh725jC9i8nbgxB364zddvm1Z/DF3JRw1qFp6GGcuRai1
KNcJ1j8c9wtIgktpsteU3e5+bxHEw8NT3gWXUFYjm00NDq97Jals8Jjktmum2nQxoF7ivPacfEey
gnSF6jRMkTsZObzc30hAhs0CEtc33hZLhPLHSn8pQ0WyvKJLHdd5s2yckgTZtqxC1Sbwe7WEgNXe
ZMX3pIkz+aoXsAL7GBLyVBMVQcyMoF0w8QGAaTe8sqatABwPqXidYRqNROTf62IYcMpV89XYgaTv
EwIn/oni9KOFd2BFVxRZbFGGC4IjvigsTBUijI+Dk6kVnDh240clGcc4

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Omtp+lCaqUx7Z4qdFj2zrN8LpCkit2eX4hlMtig+ielGm/x4FSZkpjoFmiqdKFPi2eg0pg09MSai
XyGH68UzAR7Xrj8f1jlIoUmMKp4GcxfdqfTeuu7kWGOJEP6cvgTjSJFj2gawDv7f4yZcltnK2x0L
e4GW/rBTmGvZtKWb2ahjINLxPuh3dDaSaWdb+zVgbtyrI5FrjxBkq+aOxSjyNsqnCx1L0uWbxnkl
88NbXN3dTaECXHNm/fsleayM5hKis7kTv9BFajJMGy+BhQlmIYpE+F5zchnTTFUFJZCz1sX9Fc8e
HcY7irB8mR3ajdzjUZLBQEMktp096Nheq3U75A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hpeBLwN9x2ZFDwroYLlUe5GjjDepHik2l0c2s3/6S7JPCRkzQSyt2V1Ad/JewAs/QNp5SXSbYYB4
rQl0My1LDMF3xw43r0g2IbcyHVpPhGp0W5msuQdF67afnsRv90iJYWLMI3QkYGCTWAzl4HrLxFSg
3z8XZRK670IcxznOrlvgHmIKsvubZrBkuc1EynrVb9Nw16QnIx2rc4WgcEXeFf+4i1RoYLDd3gXK
NFCNMdtaRYUThunFP6Z4ViZ5UnDmKq+IMhd31jTaqIlWOBDxPI1+v5RJYxIyTbn4rxlKR2fNbl5/
z4OUjBTd+1GH3I2OXlqmAOvIhpe2Z2HH7nZu/A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Mt2RhTSUwEIEWeNARbyL+EdfS1UF6nPaL/fKl/7oO2gina93egwCWDLl1fbBtkfaPco0cu4MJ9K3
OraAsyHRlY+MNShmJ1LzAIA1LjZx4y55lu9dlQqSUXR7AW7wVbkg1864mK+hM/1XygU0jvebKNW9
B7xSER+asLO6pxi0mt7uC2PHxLPAYEszFhmnap82TtbDGdQ2qtyekY+ngs+N2fAdsblxVwJruiMl
e6XJ127M8N1mYwhWU2HtRpBOSnnKoHgD9fG51XK/rhk8DxT66QnX9uLPB+H25eDupBJGi1Y5o6x8
hOwZiSUVlBLh7brfzevh7+eRn+7es6wBas0+3w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 299984)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
