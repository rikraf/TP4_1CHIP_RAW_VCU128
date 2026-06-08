set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property CONFIG_MODE SPIx4 [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR YES [current_design]

create_clock -period 6.250 -name GT_REFCLK_P -waveform {0.000 3.125} [get_ports GT_REFCLK_P]
create_clock -period 25.000 -name SC_CLK_OUT_P -waveform {0.000 12.500} [get_ports SC_CLK_OUT_P]

#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]]

#set_false_path -from [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz/inst/mmcme4_adv_inst/CLKOUT3]]

#set_false_path -from [get_pins {design_1_i/tp4_2pair_HS_readout_0/inst/BIG_FIFO/U0/inst_fifo_gen/gconvfifo.rf/gbi.bi/v8_fifo.fblk/rst_val_sym.gextw_sym[6].inst_extd/gonep.inst_prim/gf36e2_inst.sngfifo36e2/WRCLK}] -to [get_pins {design_1_i/tp4_2pair_HS_readout_0/inst/FIFO_AF/sreg_reg[0]/D}]
#create_pblock pblock_1
#add_cells_to_pblock [get_pblocks pblock_1] [get_cells -quiet [list design_1_i/tp4_2pair_HS_readout_0/inst/BIG_FIFO]]
#resize_pblock [get_pblocks pblock_1] -add {SLICE_X0Y600:SLICE_X30Y659}
#resize_pblock [get_pblocks pblock_1] -add {DSP48E2_X0Y234:DSP48E2_X3Y257}
#resize_pblock [get_pblocks pblock_1] -add {RAMB18_X0Y240:RAMB18_X1Y263}
#resize_pblock [get_pblocks pblQuick Accessock_1] -add {RAMB36_X0Y120:RAMB36_X1Y131}

#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz/inst/mmcme4_adv_inst/CLKOUT3]] -to [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]]

















set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins {design_1_i/mod0/inst/RX_BOT/aurora_64b66b_0_multi_gt_i/GTY_BOT.aurora_64b66b_0_gt_i/inst/gen_gtwizard_gtye4_top.aurora_64b66b_0_gt_bot_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[1].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/RXOUTCLK}]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins {design_1_i/mod0/inst/RX_TOP/aurora_64b66b_0_multi_gt_i/GTY_BLOCK_TOP.aurora_64b66b_0_gt_i/inst/gen_gtwizard_gtye4_top.aurora_64b66b_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[0].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/RXOUTCLK}]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme4_adv_inst/CLKOUT3]] -to [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]]

set_false_path -from [get_clocks -of_objects [get_pins {design_1_i/cmac_usplus_0/inst/design_1_cmac_usplus_0_0_gt_i/inst/gen_gtwizard_gtye4_top.design_1_cmac_usplus_0_0_gt_gtwizard_gtye4_inst/gen_gtwizard_gtye4.gen_channel_container[8].gen_enabled_channel.gtye4_channel_wrapper_inst/channel_inst/gtye4_channel_gen.gen_gtye4_channel_inst[0].GTYE4_CHANNEL_PRIM_INST/TXOUTCLK}]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme4_adv_inst/CLKOUT3]]


set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[3]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[0]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[15]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[16]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[13]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[14]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[11]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[12]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[1]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[2]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[31]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[29]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[30]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[27]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[28]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[25]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[26]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[23]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[24]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[21]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[22]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[19]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[20]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[17]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[18]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[4]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[5]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[6]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[7]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[8]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[9]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TDATA[10]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TKEEP[0]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TKEEP[1]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TKEEP[2]]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TKEEP[3]]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[18]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[14]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[13]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[15]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[16]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[29]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[30]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[31]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[17]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[23]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[24]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[19]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[20]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[21]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[27]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[28]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[25]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[26]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[22]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[4]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[0]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[1]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[2]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[3]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[5]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[6]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[7]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[8]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[11]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[12]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[9]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TDATA[10]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TKEEP[0]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TKEEP[1]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TKEEP[2]}]
set_property MARK_DEBUG false [get_nets {design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TKEEP[3]}]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TLAST]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TREADY]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXC_TVALID]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TLAST]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TREADY]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_AXI_STR_TXD_TVALID]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_interrupt]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_mm2s_cntrl_reset_out_n]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_mm2s_prmry_reset_out_n]
set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0_fifo_s2mm_prmry_reset_out_n]

set_property DIFF_TERM_ADV TERM_NONE [get_ports sgmii_phyclk_clk_p]
set_property DIFF_TERM_ADV TERM_NONE [get_ports sgmii_phyclk_clk_n]


set_property MARK_DEBUG false [get_nets design_1_i/axi_ethernet_0/inst/pcs_pma/inst/clock_reset_i/ClockIn_se_out]
