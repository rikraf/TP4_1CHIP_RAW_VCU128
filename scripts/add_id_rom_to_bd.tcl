#------------------------------------------------------------------------------
# add_id_rom_to_bd.tcl  --  one-time: add the id_rom_AXI module to design_1
#
# Run once in the Vivado Tcl console with the project open:
#   source scripts/add_id_rom_to_bd.tcl
#
# Adds sources_1/new/id_rom_AXI.v to the project, places it in the block
# design as id_rom_AXI_0 on a new port of the MicroBlaze peripheral
# SmartConnect, on the same clock and reset as timepix_gpio_AXI_0, at
# 0x0010_2000 (4 KB).  Vitis then sees it as XPAR_ID_ROM_AXI_0_BASEADDR.
# After this: regenerate the BD, synthesise, implement, export the XSA.
#------------------------------------------------------------------------------

set cell_name  id_rom_AXI_0
set intercon   microblaze_riscv_0_axi_periph
set base_addr  0x00102000

set proj_dir  [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]
set src [file join $proj_dir $proj_name.srcs sources_1 new id_rom_AXI.v]
if {![file exists $src]} { error "add_id_rom_to_bd: $src not found" }
if {[llength [get_files -quiet $src]] == 0} {
    add_files -norecurse -fileset sources_1 $src
}
update_compile_order -fileset sources_1

open_bd_design [get_files design_1.bd]
if {[llength [get_bd_cells -quiet $cell_name]]} {
    puts "add_id_rom_to_bd: $cell_name is already in the block design, nothing to do"
    return
}

create_bd_cell -type module -reference id_rom_AXI $cell_name

# New SmartConnect master port
set ic  [get_bd_cells $intercon]
set n   [get_property CONFIG.NUM_MI $ic]
set_property CONFIG.NUM_MI [expr {$n + 1}] $ic
connect_bd_intf_net [get_bd_intf_pins $intercon/[format M%02d_AXI $n]] \
                    [get_bd_intf_pins $cell_name/S_AXI]

# Same clock and reset as the existing timepix_gpio_AXI_0 peripheral
connect_bd_net [get_bd_nets -of_objects [get_bd_pins timepix_gpio_AXI_0/S_AXI_ACLK]] \
               [get_bd_pins $cell_name/S_AXI_ACLK]
connect_bd_net [get_bd_nets -of_objects [get_bd_pins timepix_gpio_AXI_0/S_AXI_ARESETN]] \
               [get_bd_pins $cell_name/S_AXI_ARESETN]

# Address
assign_bd_address -offset $base_addr -range 4K \
    -target_address_space [get_bd_addr_spaces microblaze_riscv_0/Data] \
    [get_bd_addr_segs $cell_name/S_AXI/*]

validate_bd_design
save_bd_design
puts "add_id_rom_to_bd: added $cell_name at $base_addr"
