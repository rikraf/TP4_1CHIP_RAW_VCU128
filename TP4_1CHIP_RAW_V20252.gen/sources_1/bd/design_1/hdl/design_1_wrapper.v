//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
//Date        : Mon Mar  2 16:52:31 2026
//Host        : richardraffanti running 64-bit Ubuntu 24.04.3 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (CLK_IN1_D_0_clk_n,
    CLK_IN1_D_0_clk_p,
    GT_REFCLK_N,
    GT_REFCLK_P,
    IIC_0_scl_io,
    IIC_0_sda_io,
    SC_CLK_OUT_N,
    SC_CLK_OUT_P,
    SC_DATA_OUT_N,
    SC_DATA_OUT_P,
    SC_clk_in_N,
    SC_clk_in_P,
    SC_data_in_N,
    SC_data_in_P,
    T0_sync_N,
    T0_sync_P,
    TP4_testpoint_buf,
    TP4_testpoint_n,
    TP4_testpoint_p,
    digitalpixel,
    dummy_port_in,
    gt_ref_clk_0_clk_n,
    gt_ref_clk_0_clk_p,
    gt_serial_port_0_grx_n,
    gt_serial_port_0_grx_p,
    gt_serial_port_0_gtx_n,
    gt_serial_port_0_gtx_p,
    mdio_mdc_mdc,
    mdio_mdc_mdio_io,
    pwr_en,
    pwr_good,
    qsfp3_lpmode,
    qsfp3_resetl,
    refclk_40_N,
    refclk_40_P,
    reset_0,
    reset_N,
    reset_P,
    rs232_uart_0_rxd,
    rs232_uart_0_txd,
    rx_n_0,
    rx_n_1,
    rx_p_0,
    rx_p_1,
    sgmii_lvds_rxn,
    sgmii_lvds_rxp,
    sgmii_lvds_txn,
    sgmii_lvds_txp,
    sgmii_phyclk_clk_n,
    sgmii_phyclk_clk_p,
    shutter_N,
    shutter_P);
  input CLK_IN1_D_0_clk_n;
  input CLK_IN1_D_0_clk_p;
  input GT_REFCLK_N;
  input GT_REFCLK_P;
  inout IIC_0_scl_io;
  inout IIC_0_sda_io;
  input SC_CLK_OUT_N;
  input SC_CLK_OUT_P;
  input SC_DATA_OUT_N;
  input SC_DATA_OUT_P;
  output SC_clk_in_N;
  output SC_clk_in_P;
  output SC_data_in_N;
  output SC_data_in_P;
  output T0_sync_N;
  output T0_sync_P;
  output [0:0]TP4_testpoint_buf;
  input TP4_testpoint_n;
  input TP4_testpoint_p;
  output [1:0]digitalpixel;
  input dummy_port_in;
  input gt_ref_clk_0_clk_n;
  input gt_ref_clk_0_clk_p;
  input [3:0]gt_serial_port_0_grx_n;
  input [3:0]gt_serial_port_0_grx_p;
  output [3:0]gt_serial_port_0_gtx_n;
  output [3:0]gt_serial_port_0_gtx_p;
  output mdio_mdc_mdc;
  inout mdio_mdc_mdio_io;
  output pwr_en;
  input pwr_good;
  output qsfp3_lpmode;
  output qsfp3_resetl;
  output refclk_40_N;
  output refclk_40_P;
  input reset_0;
  output reset_N;
  output reset_P;
  input rs232_uart_0_rxd;
  output rs232_uart_0_txd;
  input rx_n_0;
  input rx_n_1;
  input rx_p_0;
  input rx_p_1;
  input sgmii_lvds_rxn;
  input sgmii_lvds_rxp;
  output sgmii_lvds_txn;
  output sgmii_lvds_txp;
  input sgmii_phyclk_clk_n;
  input sgmii_phyclk_clk_p;
  output shutter_N;
  output shutter_P;

  wire CLK_IN1_D_0_clk_n;
  wire CLK_IN1_D_0_clk_p;
  wire GT_REFCLK_N;
  wire GT_REFCLK_P;
  wire IIC_0_scl_i;
  wire IIC_0_scl_io;
  wire IIC_0_scl_o;
  wire IIC_0_scl_t;
  wire IIC_0_sda_i;
  wire IIC_0_sda_io;
  wire IIC_0_sda_o;
  wire IIC_0_sda_t;
  wire SC_CLK_OUT_N;
  wire SC_CLK_OUT_P;
  wire SC_DATA_OUT_N;
  wire SC_DATA_OUT_P;
  wire SC_clk_in_N;
  wire SC_clk_in_P;
  wire SC_data_in_N;
  wire SC_data_in_P;
  wire T0_sync_N;
  wire T0_sync_P;
  wire [0:0]TP4_testpoint_buf;
  wire TP4_testpoint_n;
  wire TP4_testpoint_p;
  wire [1:0]digitalpixel;
  wire dummy_port_in;
  wire gt_ref_clk_0_clk_n;
  wire gt_ref_clk_0_clk_p;
  wire [3:0]gt_serial_port_0_grx_n;
  wire [3:0]gt_serial_port_0_grx_p;
  wire [3:0]gt_serial_port_0_gtx_n;
  wire [3:0]gt_serial_port_0_gtx_p;
  wire mdio_mdc_mdc;
  wire mdio_mdc_mdio_i;
  wire mdio_mdc_mdio_io;
  wire mdio_mdc_mdio_o;
  wire mdio_mdc_mdio_t;
  wire pwr_en;
  wire pwr_good;
  wire qsfp3_lpmode;
  wire qsfp3_resetl;
  wire refclk_40_N;
  wire refclk_40_P;
  wire reset_0;
  wire reset_N;
  wire reset_P;
  wire rs232_uart_0_rxd;
  wire rs232_uart_0_txd;
  wire rx_n_0;
  wire rx_n_1;
  wire rx_p_0;
  wire rx_p_1;
  wire sgmii_lvds_rxn;
  wire sgmii_lvds_rxp;
  wire sgmii_lvds_txn;
  wire sgmii_lvds_txp;
  wire sgmii_phyclk_clk_n;
  wire sgmii_phyclk_clk_p;
  wire shutter_N;
  wire shutter_P;

  IOBUF IIC_0_scl_iobuf
       (.I(IIC_0_scl_o),
        .IO(IIC_0_scl_io),
        .O(IIC_0_scl_i),
        .T(IIC_0_scl_t));
  IOBUF IIC_0_sda_iobuf
       (.I(IIC_0_sda_o),
        .IO(IIC_0_sda_io),
        .O(IIC_0_sda_i),
        .T(IIC_0_sda_t));
  design_1 design_1_i
       (.CLK_IN1_D_0_clk_n(CLK_IN1_D_0_clk_n),
        .CLK_IN1_D_0_clk_p(CLK_IN1_D_0_clk_p),
        .GT_REFCLK_N(GT_REFCLK_N),
        .GT_REFCLK_P(GT_REFCLK_P),
        .IIC_0_scl_i(IIC_0_scl_i),
        .IIC_0_scl_o(IIC_0_scl_o),
        .IIC_0_scl_t(IIC_0_scl_t),
        .IIC_0_sda_i(IIC_0_sda_i),
        .IIC_0_sda_o(IIC_0_sda_o),
        .IIC_0_sda_t(IIC_0_sda_t),
        .SC_CLK_OUT_N(SC_CLK_OUT_N),
        .SC_CLK_OUT_P(SC_CLK_OUT_P),
        .SC_DATA_OUT_N(SC_DATA_OUT_N),
        .SC_DATA_OUT_P(SC_DATA_OUT_P),
        .SC_clk_in_N(SC_clk_in_N),
        .SC_clk_in_P(SC_clk_in_P),
        .SC_data_in_N(SC_data_in_N),
        .SC_data_in_P(SC_data_in_P),
        .T0_sync_N(T0_sync_N),
        .T0_sync_P(T0_sync_P),
        .TP4_testpoint_buf(TP4_testpoint_buf),
        .TP4_testpoint_n(TP4_testpoint_n),
        .TP4_testpoint_p(TP4_testpoint_p),
        .digitalpixel(digitalpixel),
        .dummy_port_in(dummy_port_in),
        .gt_ref_clk_0_clk_n(gt_ref_clk_0_clk_n),
        .gt_ref_clk_0_clk_p(gt_ref_clk_0_clk_p),
        .gt_serial_port_0_grx_n(gt_serial_port_0_grx_n),
        .gt_serial_port_0_grx_p(gt_serial_port_0_grx_p),
        .gt_serial_port_0_gtx_n(gt_serial_port_0_gtx_n),
        .gt_serial_port_0_gtx_p(gt_serial_port_0_gtx_p),
        .mdio_mdc_mdc(mdio_mdc_mdc),
        .mdio_mdc_mdio_i(mdio_mdc_mdio_i),
        .mdio_mdc_mdio_o(mdio_mdc_mdio_o),
        .mdio_mdc_mdio_t(mdio_mdc_mdio_t),
        .pwr_en(pwr_en),
        .pwr_good(pwr_good),
        .qsfp3_lpmode(qsfp3_lpmode),
        .qsfp3_resetl(qsfp3_resetl),
        .refclk_40_N(refclk_40_N),
        .refclk_40_P(refclk_40_P),
        .reset_0(reset_0),
        .reset_N(reset_N),
        .reset_P(reset_P),
        .rs232_uart_0_rxd(rs232_uart_0_rxd),
        .rs232_uart_0_txd(rs232_uart_0_txd),
        .rx_n_0(rx_n_0),
        .rx_n_1(rx_n_1),
        .rx_p_0(rx_p_0),
        .rx_p_1(rx_p_1),
        .sgmii_lvds_rxn(sgmii_lvds_rxn),
        .sgmii_lvds_rxp(sgmii_lvds_rxp),
        .sgmii_lvds_txn(sgmii_lvds_txn),
        .sgmii_lvds_txp(sgmii_lvds_txp),
        .sgmii_phyclk_clk_n(sgmii_phyclk_clk_n),
        .sgmii_phyclk_clk_p(sgmii_phyclk_clk_p),
        .shutter_N(shutter_N),
        .shutter_P(shutter_P));
  IOBUF mdio_mdc_mdio_iobuf
       (.I(mdio_mdc_mdio_o),
        .IO(mdio_mdc_mdio_io),
        .O(mdio_mdc_mdio_i),
        .T(mdio_mdc_mdio_t));
endmodule
