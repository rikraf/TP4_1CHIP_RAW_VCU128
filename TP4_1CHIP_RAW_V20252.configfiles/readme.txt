My file naming scheme is that the number goes with the gateware (Vivado) compile while the a, b, c is the software (Vitis, Microblaze) variant.  So ...03.bit is the 03 gateware compile with just the bootloop software, 03a has the TP4_service software, version a, etc.

03b: added Ethernet Transmit FIFO reset at startup to fix first-start-fail problem, I hope
04a: that didn't fix it; added some debug cores
05a: The debug cores broke it (1GbE didn't work at all).  Took these out, fixed the HB ordering problem (line 277 of tp4_HS...v).  And I discovered that the problem with the debug cores was in fact caused by the MB software: a debug statement that I put in clobbered the sending of HK packets.  Fixed this.
05b: Added the fixes suggested by Claude for the startup and unreliable 1GbE problems
06a: Added more fixes suggested by Claude, and expanded BRAM to 1024kB
07a: Fixed the startup problem.  In the hardware, added a GPIO port (for LEDs).  One bit of the port is used as a flag to indicate a first power-on boot.  The software reads the bit to do a software reset the first time through, thus starting up the 1GbE successfully.
07b: Increased LWIP buffer sizes:mem_size from 32k to 128k, pbuf_pool_size from 32 to 256; increased first boot wait from 15 to 30 seconds
07c: Fixed BUG in open shutter command which messed up subsequent ASIC responses


