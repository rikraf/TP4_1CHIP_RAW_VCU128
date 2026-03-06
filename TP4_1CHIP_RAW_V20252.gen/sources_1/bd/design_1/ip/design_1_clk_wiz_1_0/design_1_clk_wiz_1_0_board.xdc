#--------------------Physical Constraints-----------------

set_property BOARD_PART_PIN {default_100mhz_clk_p} [get_ports clk_in1_p]
set_property BOARD_PART_PIN {default_100mhz_clk_n} [get_ports clk_in1_n]
set_property BOARD_PART_PIN {CPU_RESET} [get_ports reset]
