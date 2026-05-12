
cmake_minimum_required(VERSION 3.15)
project(bsp)

# Use CMAKE_LIBRARY_PATH in link_directories
link_directories(${CMAKE_LIBRARY_PATH})
        
set(DRIVER_TARGETS axiethernet;llfifo;gpio;iic;tmrctr;uartlite;intc;bram)
set(DRIVER_LOCATIONS /opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/axiethernet_v5_18;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/llfifo_v6_0;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/gpio_v4_12;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/iic_v3_14;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/tmrctr_v4_14;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/uartlite_v3_12;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/intc_v3_21;/opt/2025.2/Vitis/data/embeddedsw/XilinxProcessorIPLib/drivers/bram_v4_13)

list(LENGTH DRIVER_TARGETS no_of_drivers)
set(index 0)

while(${index} LESS ${no_of_drivers})
    list(GET DRIVER_TARGETS ${index} drv)
    list(GET DRIVER_LOCATIONS ${index} drv_dir)
    set(exp_dir "${drv_dir}/examples")
    add_custom_target(
        ${drv}_example ALL
        COMMAND lopper -f -O /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.software/platform_01/microblaze_riscv_0/standalone_microblaze_riscv_0/bsp/libsrc/${drv} /home/richardraffanti/xilproj/TP4_1CHIP_RAW_V20252/TP4_1CHIP_RAW_V20252.software/platform_01/microblaze_riscv_0/standalone_microblaze_riscv_0/bsp/hw_artifacts/microblaze_riscv_0_baremetal.dts -- bmcmake_metadata_xlnx microblaze_riscv_0 ${exp_dir} drvcmake_metadata
        BYPRODUCTS x${drv}_exlist.yaml)
    MATH(EXPR index "${index}+1")
endwhile()
