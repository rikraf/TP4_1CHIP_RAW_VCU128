My file naming scheme is that the number goes with the gateware (Vivado) compile while the a, b, c is the software (Vitis, Microblaze) variant.  So ...03.bit is the 03 gateware compile with just the bootloop software, 03a has the TP4_service software, version a, etc.

03b: added Ethernet Transmit FIFO reset at startup to fix first-start-fail problem, I hope
04a: that didn't fix it; added some debug cores
05a: The debug cores broke it (1GbE didn't work at all).  Took these out, fixed the HB ordering problem (line 277 of tp4_HS...v).  And I discovered that the problem with the debug cores was in fact caused by the MB software: a debug statement that I put in clobbered the sending of HK packets.  Fixed this.
05b: Added the fixes suggested by Claude for the startup and unreliable 1GbE problems
06a: Added more fixes suggested by Claude, and expanded BRAM to 1024kB
07a: Fixed the startup problem.  In the hardware, added a GPIO port (for LEDs).  One bit of the port is used as a flag to indicate a first power-on boot.  The software reads the bit to do a software reset the first time through, thus starting up the 1GbE successfully.
07b: Increased LWIP buffer sizes:mem_size from 32k to 128k, pbuf_pool_size from 32 to 256; increased first boot wait from 15 to 30 seconds
07c: Fixed BUG in open shutter command which messed up subsequent ASIC responses
07d: Sped up the ACK response after an ASIC read or write; added some flashing LEDs during power up to tell us that something is going on.
07e: Restored the command removed in 7c, but added a empty_fifo() after:
	    case 0x30:       // open shutter
	    	//Pulse the T0_Sync high then low
	        Xil_Out32(T0_SYNC_ADDR, 1);
	        Xil_Out32(T0_SYNC_ADDR, 0);
	        //Try the T0Sync Start Command
	      WriteASICReg32(0x8051, 0x9);
	      Xil_Out32(SHUTTER_ADDR, 1);
		  //Clear out the ASIC response to the WriteASIC command
		  empty_fifo(); 
	      xil_printf("Opening Shutter\n\r");
	      break;
08a: I brought out the 312.5MHz clock on VCU128 J13 (trying to figure out the 1GbE flakiness).
	Fixed the pinout of the ASIC test_out buffer: this now comes out on VCU128 J12 (previous compiles were non-functional, I think)
	Changed the MB software to read from the SC packet FIFO, rather than the command FIFO, for 0x4203, 0xC203 (the packet registers)  
09a: Eliminated writing to the packet fifo in tpx4_sc_in.vhd, and made SW changes to treat all reads the same (no special treatment for 0x4203, 0xc203)
10a: Added ILAs to look at data coming out of the SimpleRx modules
	Removed the hardware and software T0Sync assertion from the 0x30 "Shutter Open" command
11a: Implemented drive for the DIgital Pixels.  Input is on J13 of the VCU128; drive with a 0 to 1.8v step.  Enable one or more of the DP outputs by writing a 4-bit pattern with the VCU128.py command sendit(payload), where payload contains [0x41, pattern].  
		Pattern[0] = 1 to enable DP_B[0]		
		Pattern[1] 	"	 DP_B[1]		
		Pattern[2]  	"	DP_T[0]		
		Pattern[3]  	"	DP_T[1]
	(312.5MHz clock no longer output on J13)
11b: Fixed first boot thing (had forgot to undefine SKIP_REBOOT)
11c: Implemented bulk slow control read function
11d: Fixed that function: added 113th packet and EOC packet
12a: I removed the debug cores and added some timing constraints to resolve the methodology errors.
12b: Added support for setting te temp sensor limits, etc
		
