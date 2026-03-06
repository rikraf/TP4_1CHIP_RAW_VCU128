-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- -------------------------------------------------------------------------------
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
--
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
--
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
--
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
--
-- DO NOT MODIFY THIS FILE.

-- MODULE VLNV: amd.com:blockdesign:design_1:1.0

-- The following code must appear in the VHDL architecture header.

-- COMP_TAG     ------ Begin cut for COMPONENT Declaration ------
COMPONENT design_1
  PORT (
    CLK_IN1_D_0_clk_n : IN STD_LOGIC;
    CLK_IN1_D_0_clk_p : IN STD_LOGIC;
    sgmii_phyclk_clk_n : IN STD_LOGIC;
    sgmii_phyclk_clk_p : IN STD_LOGIC;
    mdio_mdc_mdc : OUT STD_LOGIC;
    mdio_mdc_mdio_i : IN STD_LOGIC;
    mdio_mdc_mdio_o : OUT STD_LOGIC;
    mdio_mdc_mdio_t : OUT STD_LOGIC;
    sgmii_lvds_rxn : IN STD_LOGIC;
    sgmii_lvds_rxp : IN STD_LOGIC;
    sgmii_lvds_txn : OUT STD_LOGIC;
    sgmii_lvds_txp : OUT STD_LOGIC;
    gt_ref_clk_0_clk_n : IN STD_LOGIC;
    gt_ref_clk_0_clk_p : IN STD_LOGIC;
    gt_serial_port_0_grx_n : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gt_serial_port_0_grx_p : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    gt_serial_port_0_gtx_n : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    gt_serial_port_0_gtx_p : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    IIC_0_scl_i : IN STD_LOGIC;
    IIC_0_scl_o : OUT STD_LOGIC;
    IIC_0_scl_t : OUT STD_LOGIC;
    IIC_0_sda_i : IN STD_LOGIC;
    IIC_0_sda_o : OUT STD_LOGIC;
    IIC_0_sda_t : OUT STD_LOGIC;
    reset_0 : IN STD_LOGIC;
    dummy_port_in : IN STD_LOGIC;
    qsfp3_resetl : OUT STD_LOGIC;
    qsfp3_lpmode : OUT STD_LOGIC;
    refclk_40_P : OUT STD_LOGIC;
    SC_clk_in_P : OUT STD_LOGIC;
    SC_clk_in_N : OUT STD_LOGIC;
    SC_data_in_P : OUT STD_LOGIC;
    SC_data_in_N : OUT STD_LOGIC;
    refclk_40_N : OUT STD_LOGIC;
    digitalpixel : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    reset_P : OUT STD_LOGIC;
    shutter_P : OUT STD_LOGIC;
    pwr_en : OUT STD_LOGIC;
    T0_sync_N : OUT STD_LOGIC;
    T0_sync_P : OUT STD_LOGIC;
    reset_N : OUT STD_LOGIC;
    shutter_N : OUT STD_LOGIC;
    SC_DATA_OUT_P : IN STD_LOGIC;
    SC_CLK_OUT_N : IN STD_LOGIC;
    SC_DATA_OUT_N : IN STD_LOGIC;
    SC_CLK_OUT_P : IN STD_LOGIC;
    pwr_good : IN STD_LOGIC;
    GT_REFCLK_P : IN STD_LOGIC;
    rx_p_1 : IN STD_LOGIC;
    rx_n_1 : IN STD_LOGIC;
    rx_p_0 : IN STD_LOGIC;
    rx_n_0 : IN STD_LOGIC;
    GT_REFCLK_N : IN STD_LOGIC;
    TP4_testpoint_p : IN STD_LOGIC;
    TP4_testpoint_n : IN STD_LOGIC;
    TP4_testpoint_buf : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    rs232_uart_0_rxd : IN STD_LOGIC;
    rs232_uart_0_txd : OUT STD_LOGIC
  );
END COMPONENT;
-- COMP_TAG_END ------  End cut for COMPONENT Declaration  ------

-- The following code must appear in the VHDL architecture
-- body. Substitute your own instance name and net names.

-- INST_TAG     ------ Begin cut for INSTANTIATION Template ------
your_instance_name : design_1
  PORT MAP (
    CLK_IN1_D_0_clk_n => CLK_IN1_D_0_clk_n,
    CLK_IN1_D_0_clk_p => CLK_IN1_D_0_clk_p,
    sgmii_phyclk_clk_n => sgmii_phyclk_clk_n,
    sgmii_phyclk_clk_p => sgmii_phyclk_clk_p,
    mdio_mdc_mdc => mdio_mdc_mdc,
    mdio_mdc_mdio_i => mdio_mdc_mdio_i,
    mdio_mdc_mdio_o => mdio_mdc_mdio_o,
    mdio_mdc_mdio_t => mdio_mdc_mdio_t,
    sgmii_lvds_rxn => sgmii_lvds_rxn,
    sgmii_lvds_rxp => sgmii_lvds_rxp,
    sgmii_lvds_txn => sgmii_lvds_txn,
    sgmii_lvds_txp => sgmii_lvds_txp,
    gt_ref_clk_0_clk_n => gt_ref_clk_0_clk_n,
    gt_ref_clk_0_clk_p => gt_ref_clk_0_clk_p,
    gt_serial_port_0_grx_n => gt_serial_port_0_grx_n,
    gt_serial_port_0_grx_p => gt_serial_port_0_grx_p,
    gt_serial_port_0_gtx_n => gt_serial_port_0_gtx_n,
    gt_serial_port_0_gtx_p => gt_serial_port_0_gtx_p,
    IIC_0_scl_i => IIC_0_scl_i,
    IIC_0_scl_o => IIC_0_scl_o,
    IIC_0_scl_t => IIC_0_scl_t,
    IIC_0_sda_i => IIC_0_sda_i,
    IIC_0_sda_o => IIC_0_sda_o,
    IIC_0_sda_t => IIC_0_sda_t,
    reset_0 => reset_0,
    dummy_port_in => dummy_port_in,
    qsfp3_resetl => qsfp3_resetl,
    qsfp3_lpmode => qsfp3_lpmode,
    refclk_40_P => refclk_40_P,
    SC_clk_in_P => SC_clk_in_P,
    SC_clk_in_N => SC_clk_in_N,
    SC_data_in_P => SC_data_in_P,
    SC_data_in_N => SC_data_in_N,
    refclk_40_N => refclk_40_N,
    digitalpixel => digitalpixel,
    reset_P => reset_P,
    shutter_P => shutter_P,
    pwr_en => pwr_en,
    T0_sync_N => T0_sync_N,
    T0_sync_P => T0_sync_P,
    reset_N => reset_N,
    shutter_N => shutter_N,
    SC_DATA_OUT_P => SC_DATA_OUT_P,
    SC_CLK_OUT_N => SC_CLK_OUT_N,
    SC_DATA_OUT_N => SC_DATA_OUT_N,
    SC_CLK_OUT_P => SC_CLK_OUT_P,
    pwr_good => pwr_good,
    GT_REFCLK_P => GT_REFCLK_P,
    rx_p_1 => rx_p_1,
    rx_n_1 => rx_n_1,
    rx_p_0 => rx_p_0,
    rx_n_0 => rx_n_0,
    GT_REFCLK_N => GT_REFCLK_N,
    TP4_testpoint_p => TP4_testpoint_p,
    TP4_testpoint_n => TP4_testpoint_n,
    TP4_testpoint_buf => TP4_testpoint_buf,
    rs232_uart_0_rxd => rs232_uart_0_rxd,
    rs232_uart_0_txd => rs232_uart_0_txd
  );
-- INST_TAG_END ------  End cut for INSTANTIATION Template  ------

-- You must compile the wrapper file design_1.vhd when simulating
-- the module, design_1. When compiling the wrapper file, be sure to
-- reference the VHDL simulation library.
