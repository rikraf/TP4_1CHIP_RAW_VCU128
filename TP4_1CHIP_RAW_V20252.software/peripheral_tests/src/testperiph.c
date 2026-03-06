
#include <stdio.h>
#include "xparameters.h"
#include "xil_printf.h"

#include "xintc.h"
#include "intc_header.h"

#include "xbram.h"
#include "bram_header.h"

#include "xgpio.h"
#include "gpio_header.h"

#include "xiic.h"
#include "iic_header.h"

#include "xtmrctr.h"
#include "tmrctr_header.h"

#include "xuartlite.h"
#include "uartlite_header.h"
int main ()
{

    static XGpio axi_gpio_1;
    static XGpio axi_gpio_cmac;
    static XTmrCtr axi_timer_0;

    print("---Entering main---\n\r");

    {
        int status;
        print("\r\nRunning IntcSelfTestExample for microblaze_riscv_0_axi_intc ... \r\n");
        status = IntcSelfTestExample(XPAR_MICROBLAZE_RISCV_0_AXI_INTC_BASEADDR);
        if (status == 0) {
            print("IntcSelfTestExample PASSED \r\n");
        } else {
            print("IntcSelfTestExample FAILED \r\n");
        }
    }

    {
        int status;
        print("\r\nRunning GpioOutputExample for axi_gpio_1 ... \r\n");
        status = GpioOutputExample(&axi_gpio_1, XPAR_AXI_GPIO_1_BASEADDR);
        if (status == 0) {
            print("GpioOutputExample PASSED \r\n");
        } else {
            print("GpioOutputExample FAILED \r\n");
        }
    }

    {
        int status;
        print("\r\nRunning GpioOutputExample for axi_gpio_cmac ... \r\n");
        status = GpioOutputExample(&axi_gpio_cmac, XPAR_AXI_GPIO_CMAC_BASEADDR);
        if (status == 0) {
            print("GpioOutputExample PASSED \r\n");
        } else {
            print("GpioOutputExample FAILED \r\n");
        }
    }

    {
        int status;
        print("\r\nRunning IicSelfTestExample for axi_iic_0 ... \r\n");
        status = IicSelfTestExample(XPAR_AXI_IIC_0_BASEADDR);
        if (status == 0) {
            print("IicSelfTestExample PASSED \r\n");
        } else {
            print("IicSelfTestExample FAILED \r\n");
        }
    }

    {
        int status;
        print("\r\nRunning TmrCtrSelfTestExample for axi_timer_0 ... \r\n");
        status = TmrCtrSelfTestExample(XPAR_AXI_TIMER_0_BASEADDR);
        if (status == 0) {
            print("TmrCtrSelfTestExample PASSED \r\n");
        } else {
            print("TmrCtrSelfTestExample FAILED \r\n");
        }
    }

    {
        int status;
        print("\r\nRunning TmrCtrIntrExample for axi_timer_0 ... \r\n");
        status = TmrCtrIntrExample(&axi_timer_0, XPAR_AXI_TIMER_0_BASEADDR);
        if (status == 0) {
            print("TmrCtrIntrExample PASSED \r\n");
        } else {
            print("TmrCtrIntrExample FAILED \r\n");
        }
    }

    print("---Exiting main---");
    return 0;
}
