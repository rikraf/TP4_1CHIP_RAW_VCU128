import sys
from PyQt5.QtWidgets import QApplication, QWidget, QPushButton, QLineEdit, QLabel, QGridLayout, QCheckBox
sys.path.insert(1,'./common')
import matplotlib.pyplot as plt
import numpy as np
import math
import time
import api as api
import dacs as dacs
import struct
import matrix as mat
import random
from mpl_toolkits.axes_grid1 import make_axes_locatable
import matplotlib.colors as colors
from matplotlib.ticker import MultipleLocator
import matplotlib.colors as colors
import matplotlib
matplotlib.use('Qt5Agg')
#import stream
import queue
from scipy import optimize
import conf_timepix4 as conf_tpix4
import vcu128
import os
import csv

use_100GB = True

#Set to 0 for 5.12 Gb/s, 1 for 2.56, 2 for 1.28
SPEED_DIV_LOG2 = 0

debug_print = 0
tpx4Service = 0
ARRAY_SIZE_X=448
ARRAY_SIZE_Y=512
NO_OF_PIXELS = 512 * 448
HK_RATE = 8  #*0.25 sec
# output directory
fbase='./results/'
#These parameters control firmware settings.  GRAY_COUNTER also controls an ASIC setting (TP4 des funny things
#  with Gray = False, and also draws more power, so leave it at True except maybe to debug)
DECODE_PIXADDR = True
GRAY_COUNTER=True
DECODE_TOTTOA = False
DIG_PIX_PW = 16
ROLLOVER_ON = True

USE_GAIN_OS = True
LOAD_LUTS_FROM_FILES = False
GAIN_LUT_FILE = 'Gain_LUT.csv'
OFFSET_LUT_FILE = 'Offset_LUT.csv'

USE_CENTROID = True
CENT_TIME_WIN = 5000    #in 195ps steps
CENT_EPS = 10           #max spatial distance in a cluster
CENT_MIN_PIXELS = 1     #min # pixels allowed in a cluster
CENT_MAX_PIXELS = 65535   #max # pixels allowed in a cluster

PIX_MASK_DEFAULT = 'centroid_mask1.tif'
TP_MASK_DEFAULT = 'centroid_mask1.tif'


##################################################################
# global settings that control the setup and running of the chip
##################################################################
TOT_TOA_MODE=0x0
PC24b_MODE=0x3
OP_MODE=TOT_TOA_MODE
THR_EQUALIZED=False
BYPASS_CENTER=False
MASKED=True
NOISE_MASK1=False
DETECT_NOISY_PIXELS=False
HEARTBEAT_ENABLE=True
THRESHOLD_NOISY_PIXEL=5
SHIFT_EQCODE_NOISY_PIXELS=False
EQCODE_MASK1=False
TP_ON=True
POLARITY=False
LOW_GAIN=False
LOG_GAIN=False

NUM_TP=1
Gain_TP=20.
FBK_V=0.7
# THR_FBK_V=0.02
THR_e=800

SHUTTER_TIME_ON=2
SHUTTER_TIME_OFF=0.001
CLUSTER_SIZE_ACCEPTANCE_MIN=1
CLUSTER_SIZE_ACCEPTANCE_MAX=100
CLUSTER_SIZE=20
MAX_keV=75
SORT_BY_MAX_TOT=False

if BYPASS_CENTER:
    RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
    RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
    T_CLK_DLL=16*1000/640
else:
    RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
    T_CLK_DLL=(16*1000/840)*2.

CONNECTED=False

pixelConfig = np.zeros(shape=(2,224,16,32), dtype=np.uint8)


dict = {0x9000:8,
        0xA01A:8,
        0xA020:8,
        0xA034:8,
        0x4202:8,
        0x4207:8,
        0x4208:8,
        0x4209:8,
        0x4300:8,
        0x4B02:8,
        0x4C07:8,
        0x4D21:8,
        0x4B00:8,
        0x4B01:8,
        0x4B03:8,
        0x4B04:8,
        0x4B05:8,
        0x4B06:8,
        0x4B07:8,
        0x4B08:8,
        0xC202:8,
        0xC207:8,
        0xC208:8,
        0xC209:8,
        0xC300:8,
        0xCB02:8,
        0xCC07:8,
        0xCD21:8,
        0xCB00:8,
        0xCB01:8,
        0xCB03:8,
        0xCB04:8,
        0xCB05:8,
        0xCB06:8,
        0xCB07:8,
        0xCB08:8,
        0xAFFF:32,
        0x4203:32,
        tuple(range(0x6100,0x6eff)):32,
        tuple(range(0xE100,0xEeff)):32,
        0xAFFE:48,
        tuple(range(0x7000,0x70DF)):48,
        tuple(range(0xF000,0xF0DF)):48,
        tuple(range(0x6000,0x60df)):512,
        tuple(range(0xE000,0xE0df)):512
}

# setup the vcu128 board interface including starting the UDP packet listener
def setup_vcu128():
    
    # Prepare the queue, and start the thread
    # This only needs to be done once.
    global CONNECTED
    if CONNECTED==False:
        vcu128.opensocket()
        #Disable the output of science packets
        vcu128.disable_software_polling()

        q = queue.Queue()
        vcu128.stop_thread(0)
        vcu128.packet_read_thread(q)
        CONNECTED=True
        return q


# start up the timepix chip according to the settings above
def setup_tpx4():

    #Reset and release the ASIC
    vcu128.reset()

    if BYPASS_CENTER:
        RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
        RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
        T_CLK_DLL=16*1000/640
    else:
        RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
        T_CLK_DLL=(16*1000/840)*2.

    # Set shutter as test output so we can watch it
    vcu128.SimpleWriteRequest(addr=0xCC06,val=0x4) 
    

    print('entering conf_tpix4.conf_timepix4')
    DAC_I, DAC_VB, DAC_VT, AEOC, OSR = conf_tpix4.conf_timepix4(fbase=fbase,
                                                            GRAY_COUNTER=GRAY_COUNTER,
                                                            BYPASS_CENTER=BYPASS_CENTER,
                                                            POLARITY=POLARITY,
                                                            LOW_GAIN=LOW_GAIN,
                                                            LOG_GAIN=LOG_GAIN,
                                                            NUM_TP=NUM_TP,
                                                            READ_OUT_SLOW_CONTROL = False,
                                                            TP_ON=TP_ON,
                                                            POWER_MODE=0,
                                                            #We are using TOP pair 0
                                                            CHANNELS=0b1,
                                                            #And Bottom pair 4, can use 6 as well
                                                            BOT_CHANNELS=0b10000,
                                                            PRBS_ON=False,
                                                            PRBS_MODE=0x5,
                                                            HEARTBEAT_ENABLE=HEARTBEAT_ENABLE,
                                                            SPEED_DIV_LOG2=SPEED_DIV_LOG2,
                                                            OP_MODE=OP_MODE,
                                                            TP_DIGITAL=True,
                                                            SHUTTER_TIME_ON=SHUTTER_TIME_ON,
                                                            SHUTTER_TIME_OFF=SHUTTER_TIME_OFF,
                                                            service=0,
                                                            peripheral=0,
                                                            control=0)
    
    #Enable the packet processors (is this the right time to do it?)
    vcu128.SimpleWriteRequest(addr=0xCC03,val=0x8000) 
    vcu128.SimpleWriteRequest(addr=0x4C03,val=0x8000) 

    vcu128.SimpleWriteRequest(addr=0xa00d,val=0xff) 

    
    #Reset the GTY receivers
    vcu128.reset_GTYs()

    return (DAC_I, DAC_VB, DAC_VT, AEOC, OSR)


# load a mask from a file
def load_mask(fname=PIX_MASK_DEFAULT):

    mask = plt.imread(fbase + fname)[:,:,0]
    # optional modifications
    # mask[100][100] = 0
    # mask[200][200] = 0
    # mask[300][300] = 0
    # mask[400][400] = 0
    # for x in range(220, 230):
    #   for y in range(240,270):
    #     mask[x][y]=0
    return mask


# load testpulse pattern, which can be different from the enable mask
def load_tpmask(fname= TP_MASK_DEFAULT):
    #mask = plt.imread(fbase + 'tpx_testpulse_mask.tif')[:,:,0]
    mask = plt.imread(fbase + fname)[:,:,0]

    # optional modifications
    # mask[100][100] = 0
    # mask[200][200] = 0
    # mask[300][300] = 0
    # mask[400][400] = 0
    # for x in range(220, 230):
    #   for y in range(240,270):
    #     mask[x][y]=0
    return mask


def config_thresh(self):
    #conf_tpix4.conf_threshold(LOW_GAIN=LOW_GAIN,
    #                          THR_e=THR_e,
    #                          LINEARIZE=True,
    #                          FBK_V=FBK_V,
    #                          OSR=self.OSR,
    #                          DAC_VB=self.DAC_VB,
    #                          service=0)


    # Set the Vthresh_top DAC output on the testpoint
    vcu128.SimpleWriteRequest(addr=0xa01a,val=0x26800000) 

    if self.thresh_override.isChecked():
        # Override the Vthreshold
        override_str = self.thresh_val.text()
        override_val = int(override_str , 0)
        vcu128.SimpleWriteRequest(addr=0xA00c,val=override_val)
        print('THRESHOLD_MEASURED: THR %d' % vcu128.ReadRegRequest(addr=0xA00C) )  #AST


def program_pixels(ena_mask, tp_mask, eq_mask):
    print('Setting PixelConfig')

    for X in range(0,ARRAY_SIZE_X,1):
        for Y in range(0,ARRAY_SIZE_Y,1):
            addr=mat.addr_ColRow_to_EoCSpPix(Col=X, Row=Y)
            # if Y<9 or Y>(511-9) or (Y>(255-7) and Y<(256+6)) or (X>=221 and X<=227) or X==0 or X==447: # or X==0:
            #     pixelConfig[addr[0]][addr[1]][addr[2]][addr[3]]=api.pixel_conf(dac_bits=equal[X][Y], power_enable=not(mask[X][Y]), tp_enable=0, mask_bit=1)
            # else:
            #pixelConfig[addr[0]][addr[1]][addr[2]][addr[3]]=api.pixel_conf(dac_bits=equal[X][Y], power_enable=not(mask[X][Y]), tp_enable=0, mask_bit=mask[X][Y])
            #### Enable the test pulser for all enabled bits
            pixelConfig[addr[0]][addr[1]][addr[2]][addr[3]]=api.pixel_conf(dac_bits=eq_mask[X][Y], power_enable=not(ena_mask[X][Y]), tp_enable=not(tp_mask[X][Y]), mask_bit=ena_mask[X][Y])
#            pixelConfig[addr[0]][addr[1]][addr[2]][addr[3]]=api.pixel_conf(dac_bits=equal[X][Y], power_enable=not(mask[X][Y]), tp_enable=not(testp[X][Y]), mask_bit=mask[X][Y])

#        tpx4Service.ConfigPixels(rpc.Tpx4PixelConfig(idx = 0, config=pixelConfig.tobytes()))
    print("writing to ASIC")
    vcu128.ConfigPixels(pixelConfig.tobytes())
    print("Done with PixelConfig")


 

def SP_config():
    mask_sp=0x03FF_FFFF_FFFF_FFFF
    mask_sp=0x0200_0000_0000_0000
    mask_sp=0x0000_0000_0000_0000
    SPColConfig = np.zeros(3*16, dtype=np.uint8)

    for n in range(0,len(SPColConfig),3):
        if mask_sp >> int(n*(4/3)) + 0 & 0x1:
            SPColConfig[n+2] = 0x1
        if mask_sp >> int(n*(4/3)) + 1 & 0x1:
            SPColConfig[n+2] |= 0x40
        if mask_sp >> int(n*(4/3)) + 2 & 0x1:
            SPColConfig[n+1] = 0x10
        if mask_sp >> int(n*(4/3)) + 3 & 0x1:
            SPColConfig[n] |= 0x4

    # for i in range(0,len(SPColConfig)):
    #     print('%d %x'%(i,SPColConfig[i]))
    # print(SPColConfig.tobytes())
    # api.write_spgroup(top=True, dcol=0,val=SPColConfig.tobytes(), service=tpx4Service)
    # tpx4Service.WriteReg(rpc.WriteRegRequest(idx=0, addr=0xf000+20, data=SPColConfig.tobytes(), count=1))

    # orignally tpx4Service.WriteReg(rpc.WriteRegRequest(idx=0, addr=0x7000+int(343/2), data=SPColConfig.tobytes(), count=1))
    vcu128.SimpleWriteRequest(addr=0x7000+int(343/2), val=SPColConfig.tobytes())
    api.T0_sync(service=0)


#    # Read DLL registers
#    for i in range(0xE0):
#        vcu128.ReadRegRequest(0x8100 + i)

def setup_tp(tpcnt=9, digital_tp=True, link_shutter=True):
    #print(f'tpcnt:{tpcnt}  digital:{digital_tp}  shutter:{link_shutter}')
    #######
    #
    # Set up test pulser
    #
    #######
    # select_digital_tp, link_shutter_and_tp, tp_enable. Up to this point 0x4FF
    if digital_tp:
        tp_regiser = 0x6FF    # bit 8 deterines link to the shutter, bit 7 analog/digital tp
    else:
        tp_regiser = 0x67F    # bit 8 deterines link to the shutter, bit 7 analog/digital tp
    if link_shutter:
        tp_regiser |= 0x100   # bit 8 deterines link to the shutter, bit 7 analog/digital tp
    vcu128.SimpleWriteRequest(addr=0x8050,val=tp_regiser) 
    
    # select_digital_tp, link_shutter_and_tp, tp_enable. Up to this point 0x4FF
#    #vcu128.SimpleWriteRequest(addr=0x8050,val=0x7FF)  # link shutter to test pulse
#    vcu128.SimpleWriteRequest(addr=0x8050,val=0x6FF) # don't link shutter
    
    # AST  --- setting the number of test pulses here
    vcu128.SimpleWriteRequest(addr=0x8057,val=tpcnt)
    # change the period_on and period_off from above (190, 320) to (65535, 65535)
    vcu128.SimpleWriteRequest(addr=0x8058,val=2048)
    vcu128.SimpleWriteRequest(addr=0x8059,val=2048)
    api.CTPR_enable(enable_top=0xFFFF, enable_bot=0xFFFF, service=0)
#   vcu128.SimpleWriteRequest(addr=0x8051,val=0x5)


    
    # RATIO_VCO_CKDLL=float(thr_val/1000.)


#####################
#####################
#
# Acquire: Open the shutter and issue testpulse commands
#
#####################
#####################
def acquire(q, mask, self, shutter_open_time = SHUTTER_TIME_ON, tprepeat=1):

    #f=open(fbase +  'clustersP_%de_%3.2fs.txt'%(THR_e,SHUTTER_TIME_ON),'w')
    # Read the scrambler register
    #scramblerB = vcu128.ReadRegRequest(addr=0x4c00)
    #scramblerT = vcu128.ReadRegRequest(addr=0xcc00)
    #print('Scramblers %x %x' % (scramblerT, scramblerB))

    #  enable Shutter to be seen on the SMA  J12 of FPGA board
    #vcu128.SimpleWriteRequest(addr=0x8064,val=0x04)  #select shutter out on the SMA monitor

    #print("Clearing ASIC FIFO")
    # vcu128.SimpleWriteRequest(addr=0xc209,val=0x7f420)
    # vcu128.SimpleWriteRequest(addr=0xc209,val=0xff420)
    #api.reset_gwt_fifo(top=True, channels=0x01, bot_channels=0x10, service=0)
    #time.sleep(0.5)
    #api.reset_gwt_fifo(top=False, channels=0x01, bot_channels=0x10, service=0)
    #time.sleep(0.5)
    #print("Setup Done")

    # Set shutter open time for sequencer
    # The shutter time is programmed in terms of 40 MHz clock ticks (25ns)
    # To program, we set a value and how many bits it is shifted left
    # We'll use 21 bits shifted left or about 0.052s per bit
    api.T0_sync()
    api.shutter_on(21,  int(shutter_open_time/0.05243)+1)
    api.shutter_off(21, int(shutter_open_time/0.05243)+1)
    print("Reset Science FIFO")
    vcu128.ResetSciFIFO()
    time.sleep(.5)
    #vcu128.ResetSciFIFO()
    print("Enable Science Packets")
    vcu128.enable_packets()

    if use_100GB:
        #api.reset_gwt_fifo(top=True, channels=0x01, bot_channels=0x10, service=0)
        #api.reset_gwt_fifo(top=False, channels=0x01, bot_channels=0x10, service=0)



     #   #vcu128.enable_software_polling()

        print("Open Shutter")
        if self.shutter_sc.isChecked():
            api.configure_matrix(polarity=POLARITY, low_gain_mode_bit=LOW_GAIN, log_gain_enable=LOG_GAIN, shutter_mode=0, periodic_shutter=0,
                         shutter_select=1, enable_tdc=True, op_mode=OP_MODE, service=0)
            vcu128.SimpleWriteRequest(addr=0x8051,val=1)
        else:
            api.configure_matrix(polarity=POLARITY, low_gain_mode_bit=LOW_GAIN, log_gain_enable=LOG_GAIN, shutter_mode=0, periodic_shutter=0,
                         shutter_select=0, enable_tdc=True, op_mode=OP_MODE, service=0)  
            vcu128.open_shutter()
        #self.reademall("AllRegsOpen.txt")
     #   vcu128.SimpleWriteRequest(addr=0x8051,val=1)
        start_time = time.time()
        if (tprepeat > 0):
            print ("Sending test pulses")
            for n in range(tprepeat):
                #start the TP generator
                vcu128.SimpleWriteRequest(addr=0x8051,val=5)
                if (n/50.0 == int(n/50.0)) : print (n)
                time.sleep(0.1)
                print("Sent testpulse")
        while ((time.time() - start_time) < shutter_open_time):
                time.sleep(0.1)
        
        print("Close Shutter")
        if self.shutter_sc.isChecked():
            vcu128.SimpleWriteRequest(addr=0x8051,val=2) # close
            #vcu128.SimpleWriteRequest(addr=0x8051,val=8) # stop, presumably for periodic shutter
        else:
            vcu128.open_shutter()
        vcu128.close_shutter()
        #self.reademall("AllRegsClosed.txt")
     #   vcu128.SimpleWriteRequest(addr=0x8051,val=2)

        # We sholdn't need to quit here
        #vcu128.closesocket()
        #exit()

    ##################################################################
    # Stop here if the images come through the 100Gbit interface and are being displayed elsewhere
    # If data is coming over the 1 Gbit network, capture the pixels here and display them
    ##################################################################
    else:
        RANGE_THR=1
        # START=500
        # STOP=10500
        # THR_STEP=int((STOP-START)/RANGE_THR)

        thr_out= np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype=float)
        noise_out = np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype=float)
        t1=0
        max_ftoa_rise=0
        max_ftoa_fall=0
        pc=np.zeros(shape=(RANGE_THR,ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        tot_ok=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        noise_done=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        tot_mean=np.zeros(shape=(RANGE_THR,ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
        tot_stdev=np.zeros(shape=(RANGE_THR,ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
        thr_cnoise=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        pileup=np.zeros(shape=(RANGE_THR,ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        tot_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
        toa_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
        toa_ref0=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
        pc_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')
        tot_map=np.zeros(shape=(30,30), dtype='float')
        toa_map=np.zeros(shape=(30,30), dtype='float')
        pc_map=np.zeros(shape=(30,30), dtype='int')
        toa_neg_map=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')

        for X in range(0,ARRAY_SIZE_X,1):
            for Y in range(0,ARRAY_SIZE_Y,1):
                toa_ref0[X][Y]=-1
        ftoa_fall_hist=[]
        ftoa_rise_hist=[]
        uftoa_start_hist=[]

        uftoa_stop_hist=[]
        toa_hist=[]
        tot_hist=[]
        tot_hist_clusters={}
        for i in range(CLUSTER_SIZE_ACCEPTANCE_MIN,CLUSTER_SIZE_ACCEPTANCE_MAX):
            tot_hist_clusters[i]=[]
        tot_hist_clusters_size=[]
        thr_val_a=[]

        ctpr_eoc= np.zeros(shape=(2,224), dtype=int)

        c_pack=0
        pix_counter=0
        pileup_c=0
        shutter_time=0

        # Reads bottom Periphery
        enable_exit=[0,0]
        empty_data=0
        t1=[0,0]
        th=[0,0]
        heartbit_num=[0,0]
        tot_hd=[]
        cluster=[]

        t0=0
        dac_s=0
        tot_short_c=0
        print("Clearing ASIC FIFO")
        # vcu128.SimpleWriteRequest(addr=0xc209,val=0x7f420)
        # vcu128.SimpleWriteRequest(addr=0xc209,val=0xff420)
        api.reset_gwt_fifo(top=True, channels=0x01, bot_channels=0x10, service=0)
        api.reset_gwt_fifo(top=False, channels=0x01, bot_channels=0x10, service=0)

        print("Open Shutter")
        vcu128.open_shutter()

        for n in range(tprepeat):
            #start the TP generator
            vcu128.SimpleWriteRequest(addr=0x8051,val=5)
            if (n/50.0 == int(n/50.0)) : print (n)
            time.sleep(0.1)

##########
# This code was in the old version, but the TP is poked elsewhere
#    for n in range(1):
#        #start the TP generator
#        vcu128.SimpleWriteRequest(addr=0x8051,val=0x5)
#        time.sleep(0.1)
    
        vcu128.SimpleWriteRequest(addr=0x8051,val=0x5)
        # replace with SSL version
        start_time = time.time()
    #    while enable_exit[0]==0 or enable_exit[1]==0:
        #vcu128.SimpleWriteRequest(addr=0xA00c, val = 0x1234) #val=(2**12) + threshold)
        while ((time.time() - start_time) < 2):
            for data in vcu128.queue_generator(q, 0.01):
                # print (c_pack, data, api.decode_packet(data, OP_MODE, GRAY_COUNTER, RATIO_VCO_CKDLL))
                #print(hex(data))
                pack=api.decode_packet(data, OP_MODE, GRAY_COUNTER, RATIO_VCO_CKDLL)

                Top=pack[1]
                # print (c_pack,pack)
                addr=mat.addr_EoCSpPix_to_ColRow(addr=pack[2])
                X=addr[0]
                Y=addr[1]
                if pack[0] == 'DATA TOA-TOT': # and pack[11]<2047 and pack[11]>0: #TOT=2047 remove noise packets
                    # print (c_pack,X,Y,pack[16],pack[14],th[Top]-t1[Top], th[Top], t1[Top], heartbit_num)
                    ftoa_rise=pack[9]
                    ftoa_fall=pack[10]
                    tot_hd=pack[14]*T_CLK_DLL
                    pack_time=(th[Top]-t1[Top])*T_CLK_DLL*10**-9
                    packet_info=[X,Y, pack[16], tot_hd, pack_time ,c_pack, pack[6], pack[7], pack[8], ftoa_rise, ftoa_fall, pack[11], pack[17], pack[12]]
                    #f.write("%2d\t%3d\t%3d\t%6.4f\t%6.6f\t"%(c_pack,X,Y,pack_time,tot_hd))
                    #f.write("%6d\t%3d\t%3d\t%3d\t%3d\t%3d\t%3d\t"%(packet_info[6],packet_info[7],packet_info[8],packet_info[9],packet_info[10],packet_info[11],packet_info[12]))
                    #f.write("(%1d)\n"%(packet_info[13]))
                    #f.flush()
                    found, cluster_num = mat.find_packet(packet_info, cluster, CLUSTER_SIZE)
                    if not found:
                        cluster.append([])
                        cluster_num=len(cluster)-1
                        # print (found,cluster_num,len(cluster[cluster_num]),X,Y,pack[16],pack[14],th[Top]-t1[Top], th[Top], t1[Top], heartbit_num)
                        # print (found, cluster_num)
                    if pack[11] > 0:
                        cluster[cluster_num].append(packet_info)
                    tot_m[X][Y]=tot_hd
                    toa_m[X][Y]=pack[16]*25.
                    pc_m[X][Y]+=1

                    c_pack+=1

                #time.sleep(0.0001)
                #vcu128.SimpleWriteRequest(addr=0xA00c,val=2**12 + threshold)
                #threshold = threshold + 0x100
                if pack[0] == 'CONTROL':
                    # print (c_pack,addr,pack, pack[2])
                    if pack[2] == 224:  #Heartbit
                        # print (c_pack,addr,pack, pack[2])
                        th[Top]=pack[3]
                        heartbit_num[Top] += 1
                        # if Top and t1[1]>0:
                        #     print ('Time: %.6fs'%((pack[3]-t1[1])*25*8*10**-9))
                        # if not Top and t1[0]>0:
                        #     print ('Time: %.6fs'%((pack[3]-t1[0])*25*8*10**-9))
                    if pack[2] == 225:  #Shutter rise
                        print (c_pack,addr,pack, pack[2])
                        t1[Top] = pack[3]

                    if pack[2] == 226 and (t1[0]>0 or t1[1]>0):
                        enable_exit[Top]=1   #Shutter fall
                        shutter_time=(pack[3]-t1[Top])*0.025*8  #Should be 16 if VCO was ok*8
                        print (addr,pack, pack[2],enable_exit)
        print("Close Shutter")
        vcu128.close_shutter()
        #print("Stop Thread")
        #vcu128.stop_thread(1)
    #    vcu128.disable_polling()
        print("Disable Science Packets")
        vcu128.disable_packets()
        print("Finished!")
        #vcu128.reset()

        alphas=0
        alphas_pos_timing=0
        #f=open(fbase +  'clusters_%de_%3.2fs.txt'%(THR_e,SHUTTER_TIME_ON),'w')

        def sortTOT(val):
            return val[3]
        def sort2(val):
            return val[2]

        data_TOT_TOA=[]
        data_TOT_TOA.append([1,-20])
        data_TOT_TOA.append([1,30])

        ftoa_fall_hist=[]
        ftoa_rise_hist=[]
        uftoa_start_hist=[]
        uftoa_stop_hist=[]

        for i in range(len(cluster)):
            max_tot=0
            toa_at_max_tot=2**16
            X=0
            Y=0
            tot_cluster=0
            for j in range(len(cluster[i])):
                # print(i,cluster[i][j]) #,max(cluster[i][0]),max(cluster[i][1]),max(cluster[i][3]))
                tot_cluster+=cluster[i][j][3]
                #Sort by max TOT
                if cluster[i][j][3]>=max_tot and SORT_BY_MAX_TOT:
                    max_tot=cluster[i][j][3]
                    toa_at_max_tot=cluster[i][j][2]
                    X=cluster[i][j][0]
                    Y=cluster[i][j][1]
                #Sort by min TOA
                if cluster[i][j][2]<=toa_at_max_tot and not SORT_BY_MAX_TOT:
                    max_tot=cluster[i][j][3]
                    toa_at_max_tot=cluster[i][j][2]
                    X=cluster[i][j][0]
                    Y=cluster[i][j][1]

            # print (max_tot, X, Y)
            # tot_hist_clusters.append(tot_cluster)
            tot_hist_clusters_size.append(len(cluster[i]))

            cluster_size=len(cluster[i])

            if cluster_size >= CLUSTER_SIZE_ACCEPTANCE_MIN and cluster_size < CLUSTER_SIZE_ACCEPTANCE_MAX : #and max_tot<2000:
                alphas+=1
                tot_hist_clusters[cluster_size].append(tot_cluster)
                #f.write('Cluster# %d (%d)\t%3d\t%3d\t%.6f\t%.2f\t%.2f\n'%(i, cluster_size, X, Y,toa_at_max_tot,max_tot,tot_cluster))
                cluster[i].sort(key=sortTOT)
                cluster_sorted=cluster[i]
                # print (cluster[i])
                neg_timing=False
                for j in range(len(cluster_sorted)):
                    # print(cluster_sorted[j][0],cluster_sorted[j][1] )
                    x=cluster_sorted[j][0]
                    y=cluster_sorted[j][1]
                    sp_num=int(x/2)*128 + int(y/4)
                    toa_seed=(cluster_sorted[j][2]-toa_at_max_tot)*25
                    #f.write("%2d\t%3d\t%3d\t%6.4f\t%6.6f\t%6.2f\t%4.3f\t"%(j,x,y,cluster_sorted[j][4],cluster_sorted[j][2],cluster_sorted[j][3],toa_seed))
                    #f.write("%6d\t%3d\t%3d\t%3d\t%3d\t%3d\t%3d\t"%(cluster_sorted[j][6],cluster_sorted[j][7],cluster_sorted[j][8],cluster_sorted[j][9],cluster_sorted[j][10],cluster_sorted[j][11],cluster_sorted[j][12]))
                    #f.write("(%1d)\n"%(cluster_sorted[j][13]))

                    uftoa_start_hist.append(cluster_sorted[j][7])
                    uftoa_stop_hist.append(cluster_sorted[j][8])
                    ftoa_rise_hist.append(cluster_sorted[j][9])
                    ftoa_fall_hist.append(cluster_sorted[j][10])

                    toa_ref0[x][y]=toa_seed

                    xx=cluster_sorted[j][0]-X+15
                    yy=cluster_sorted[j][1]-Y+15
                    if xx>0 and xx<30 and yy>0 and yy<30:
                        tot_map[xx][yy] += cluster_sorted[j][3]
                        toa_map[xx][yy] += (cluster_sorted[j][2]-toa_at_max_tot)*25
                        pc_map[xx][yy] += 1
                    else:
                        print (i,cluster_sorted[j], max_tot,toa_at_max_tot, xx,yy)

                    if cluster_sorted[j][3] > 0.5 and toa_seed < 150 and toa_seed > -150:
                        data_TOT_TOA.append([cluster_sorted[j][3],(cluster_sorted[j][2]-toa_at_max_tot)*25])

                    if toa_seed < -1:
                        neg_timing=True

                if not neg_timing:
                    alphas_pos_timing += 1
                else:
                    for j in range(len(cluster_sorted)):
                        x=cluster_sorted[j][0]
                        y=cluster_sorted[j][1]
                        # toa_seed=(cluster_sorted[j][2]-toa_at_max_tot)*25
                        # toa_neg_map[x][y]+=1
                        # print(toa_neg_map[x][y])
        #f.close()

        fig, axs = plt.subplots(1, 1, figsize = (10,10))
        bc = axs.imshow(np.flip(np.rot90(toa_neg_map),0), cmap=plt.cm.bone_r, origin='lower',vmin=0,vmax=5)
        divider3 = make_axes_locatable(axs)
        cax3 = divider3.append_axes("right", size="5%", pad=0.05)
        cbar3 = plt.colorbar(bc, cax=cax3, format="%d")
        axs.set_title("TOA_neg")
        axs.set_ylabel("Rows")
        axs.set_xlabel("Columns")

        fig, axs = plt.subplots(2, 2, figsize = (10,10))
        counts, bins = np.histogram(uftoa_start_hist,bins=np.arange(0,8,1),density=True)
        axs[0][0].hist(bins[:-1], bins, weights=counts, facecolor='g', alpha=0.75,)
        axs[0][0].set_title("Histogram UFTOA-START")
        axs[0][0].set_ylabel("counts")
        axs[0][0].set_xlabel("bin")
        axs[0][0].grid(True)

        counts, bins = np.histogram(uftoa_stop_hist,bins=np.arange(0,8,1),density=True)
        axs[0][1].hist(bins[:-1], bins, weights=counts, facecolor='g', alpha=0.75,)
        axs[0][1].set_title("Histogram UFTOA-STOP")
        axs[0][1].set_ylabel("counts")
        axs[0][1].set_xlabel("bin")
        axs[0][1].grid(True)

        counts, bins = np.histogram(ftoa_rise_hist,bins=np.arange(0,31,1),density=True)
        axs[1][0].hist(bins[:-1], bins, weights=counts, facecolor='g', alpha=0.75,)
        axs[1][0].set_title("Histogram FTOA-RISE")
        axs[1][0].set_ylabel("counts")
        axs[1][0].set_xlabel("bin")
        axs[1][0].grid(True)

        counts, bins = np.histogram(ftoa_fall_hist,bins=np.arange(0,31,1),density=True)
        axs[1][1].hist(bins[:-1], bins, weights=counts, facecolor='g', alpha=0.75,)
        axs[1][1].set_title("Histogram FTOA-FALL")
        axs[1][1].set_ylabel("counts")
        axs[1][1].set_xlabel("bin")
        axs[1][1].grid(True)

        data_TOT_TOA=np.asarray(data_TOT_TOA, dtype=np.float64)
        print(data_TOT_TOA[:,0])
        # for x in range(0,30):
        #     for y in range(0,30):
        #         tot_map[x][y]=tot_map[x][y]/pc_map[x][y]
        #         toa_map[x][y]=toa_map[x][y]/pc_map[x][y]

        if DETECT_NOISY_PIXELS:
            pc_list=[]
            for X in range(0,ARRAY_SIZE_X):
                for Y in range(0,ARRAY_SIZE_Y):
                    if pc_m[X][Y] > 0:
                        pc_list.append([X,Y,pc_m[X][Y],equal[X][Y]])

            pc_list.sort(key=sort2)

            for i in range(0,len(pc_list)):
                if pc_list[i][2]>THRESHOLD_NOISY_PIXEL:
                    mask[pc_list[i][0]][pc_list[i][1]]=1
                print(pc_list[i])

            np.savetxt(fbase+"mask_equal_1.dat",mask,fmt="%d")

            fig, axs = plt.subplots(1, 1, figsize = (10,10))

            bc = axs.imshow(np.flip(np.rot90(mask),0), origin='lower', vmin=0, vmax=1)
            divider3 = make_axes_locatable(axs)
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bc, cax=cax3, format="%d")
            axs.set_title("MASK bit")
            axs.set_ylabel("Rows")
            axs.set_xlabel("Columns")

        print("Num of Masked pixels : %d (%.2f)"%( len(np.argwhere(mask>0)), len(np.argwhere(mask>0))*100./(ARRAY_SIZE_X*ARRAY_SIZE_Y) ))

        if SHIFT_EQCODE_NOISY_PIXELS:
            pc_list=[]
            for X in range(0,ARRAY_SIZE_X):
                for Y in range(0,ARRAY_SIZE_Y):
                    if pc_m[X][Y] > 0:
                        pc_list.append([X,Y,pc_m[X][Y],equal[X][Y]])
            pc_list.sort(key=sort2)
            for i in range(0,len(pc_list)):
                if pc_list[i][3]>0:
                    equal[pc_list[i][0]][pc_list[i][1]]-=1
                print(pc_list[i])
            np.savetxt(fbase+"equal_equal_1.dat",equal,fmt="%d")

        print("Num alphas:", alphas)
        if (alphas > 0):
            print("Num alphas pos timing: %d (%.1f)"%(alphas_pos_timing,alphas_pos_timing*100./alphas ))
            if (c_pack > 0):
                print("Short TOT: %d/%d (%.2f)"%(tot_short_c,c_pack,tot_short_c*100./c_pack))
            # api.set_dll_clk(lock_threshold=1, toa_clk_edge=0, enable_toa=False, toa_bin_or_gray=True, bypass_center_pll=True, enable_cols=False, service=tpx4Service)
            # api.readout_control(Top=True, readout_enable=0, service=tpx4Service)
            # api.readout_control(Top=False, readout_enable=0, service=tpx4Service)

            fig, axs = plt.subplots(2, 4, figsize = (20,10))

            bc = axs[0][0].imshow(np.flip(np.rot90(tot_m),0), origin='lower', vmin=0, vmax=200)
            divider3 = make_axes_locatable(axs[0][0])
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bc, cax=cax3, format="%d")
            axs[0][0].set_title("TOT")
            axs[0][0].set_ylabel("Rows")
            axs[0][0].set_xlabel("Columns")
            np.savetxt(fbase +  'TOT_DD_%de_%3.2fs.txt'%(THR_e,SHUTTER_TIME_ON) , np.flip(np.rot90(tot_m),0) , fmt="%.3f")
            # fig, axs = plt.subplots(1, 1, figsize = (10,10))

            print("Second plot")
            bt = axs[0][1].imshow(np.flip(np.rot90(toa_m),0), origin='lower') #, vmin=target-5, vmax=target+5)
            divider3 = make_axes_locatable(axs[0][1])
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bt, cax=cax3, format="%d")
            axs[0][1].set_title("TOA")
            axs[0][1].set_ylabel("Rows")
            axs[0][1].set_xlabel("Columns")
            np.savetxt(fbase +  'TOA_DD_%de_%3.2fs.txt'%(THR_e,SHUTTER_TIME_ON) , np.flip(np.rot90(toa_m),0) , fmt="%.3f")
            np.savetxt(fbase +  'TOA_REF0_DD_%de_%3.2fs.txt'%(THR_e,SHUTTER_TIME_ON) , np.flip(np.rot90(toa_ref0),0) , fmt="%.3f")

            # fig, axs = plt.subplots(1, 1, figsize = (10,10))

            print("Third plot")
            bt = axs[1][0].imshow(np.flip(np.rot90(pc_m),0), origin='lower', vmin=0, vmax=5)
            divider3 = make_axes_locatable(axs[1][0])
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bt, cax=cax3, format="%d")
            axs[1][0].set_title("PC")
            axs[1][0].set_ylabel("Rows")
            axs[1][0].set_xlabel("Columns")

            tot_hist_clusters_all=[]
            for i in range (CLUSTER_SIZE_ACCEPTANCE_MIN, CLUSTER_SIZE_ACCEPTANCE_MAX):
                tot_hist_clusters_all += tot_hist_clusters[i]
                counts, bins = np.histogram(tot_hist_clusters[i],bins=np.arange(0,MAX_keV,MAX_keV/200),density=False)
                if i==CLUSTER_SIZE_ACCEPTANCE_MIN :
                    hists=np.column_stack((bins[0:-1],counts*100))
                else:
                    hists=np.column_stack((hists,counts*100))
            np.savetxt(fbase+'hist.txt', hists , delimiter='\t', fmt='%.2f')

            counts, bins = np.histogram(tot_hist_clusters_all,bins=np.arange(0,MAX_keV,MAX_keV/200),density=False)
            axs[0][2].hist(bins[:-1], bins, weights=counts,label='TOT (%d)'%len(tot_hist_clusters_all),histtype='bar')
            # axs[1][1].set_title("Histogram TOT %.2f"%(thr_val/1000.))
            axs[0][2].set_ylabel("counts")
            axs[0][2].set_xlabel("[ns]")
            axs[0][2].legend(loc='upper left')
            axs[0][2].grid(True)

            counts, bins = np.histogram(tot_hist_clusters_size,bins=np.arange(0,CLUSTER_SIZE_ACCEPTANCE_MAX,1),density=False)

            axs[0][3].hist(bins[:-1], bins, weights=counts,label='Cluster size (%d)'%len(tot_hist_clusters_size),histtype='bar')
            # axs[1][1].set_title("Histogram TOT %.2f"%(thr_val/1000.))
            axs[0][3].set_ylabel("counts")
            axs[0][3].set_xlabel("size")
            axs[0][3].legend(loc='upper left')
            axs[0][3].grid(True)

            bc = axs[1][3].imshow(np.flip(np.rot90(pc_map[0:30,0:30]),0), origin='lower', norm=colors.LogNorm(vmin=1))
            divider3 = make_axes_locatable(axs[1][3])
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bc, cax=cax3, format="%d")
            axs[1][3].set_title("PC (%d)"%alphas)
            axs[1][3].set_ylabel("Rows")
            axs[1][3].set_xlabel("Columns")

            fig, axs2 = plt.subplots(1, 1, figsize = (10,10))

            counts, xedges, yedges, im  = axs2.hist2d(data_TOT_TOA[:,0],data_TOT_TOA[:,1], bins=200,range=[[0,MAX_keV],[-30,60]],
                                                      cmin=0, cmap=plt.cm.jet, norm=colors.LogNorm(vmin=1, vmax=alphas/10))
            axs2.set_title("Hist2D TOA-TOT")
            axs2.set_ylabel("TOA [ns]")
            axs2.set_xlabel("TOT [25ns]")
            print(im)
            fig.colorbar(im)
            # axs2.set_ylim([-10,50])

            fig, axs = plt.subplots(1, 1, figsize = (10,10))

            bc = axs.imshow(np.flip(np.rot90(pc_m),0), origin='lower', vmin=0, vmax=10)
            divider3 = make_axes_locatable(axs)
            cax3 = divider3.append_axes("right", size="5%", pad=0.05)
            cbar3 = plt.colorbar(bc, cax=cax3, format="%d")
            axs.set_title("PC")
            axs.set_ylabel("Rows")
            axs.set_xlabel("Columns")
            # plt.savefig(fbase + "PC_THR_DD_%d.png"%THR_e)
            np.savetxt(fbase +  'PC_THR_DD_%d.txt'%(THR_e) , np.flip(np.rot90(pc_m),0) , fmt="%d")


        plt.tight_layout()
        plt.show()

#
# Draw the GUI screen and produce callback functions for each GUI item
#
class App(QWidget):

    def __init__(self):
        super().__init__()
        self.title = 'Timepix4 Control'
        self.left = 100
        self.top = 100
        self.width = 320
        self.height = 200
        self.q = setup_vcu128()
        self.OSR = 32768
        self.ena_mask = load_mask(PIX_MASK_DEFAULT)
        self.tp_mask = load_tpmask(TP_MASK_DEFAULT)
        self.eq_mask = np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype=np.uint8)
        self.initUI()

    def initUI(self):
        self.setWindowTitle(self.title)
        #self.setGeometry(self.left, self.top, self.width, self.height)

        grid = QGridLayout()
        self.setLayout(grid)

        i=0
        button = QPushButton('Execute all', self)
        button.clicked.connect(self.execute_all)
        grid.addWidget(button, i, 0)

#        i +=1
#        button = QPushButton('Initialize VCU128', self)
#        button.clicked.connect(self.init_vcu)
#        grid.addWidget(button, i, 0)

        i +=1
        button = QPushButton('Initialize Timepix', self)
        button.clicked.connect(self.init_tpx)
        grid.addWidget(button, i, 0)

        i +=1
        button = QPushButton('Load pixel mask', self)
        button.clicked.connect(self.load_pixel_mask)
        self.pm_box = QLineEdit(self)
        self.pm_box.setFixedWidth(80)
        self.pm_box.setText(PIX_MASK_DEFAULT)
        grid.addWidget(button, i, 0)
        grid.addWidget(self.pm_box, i, 1)

        i +=1
        button = QPushButton('Load testpulse mask', self)
        button.clicked.connect(self.load_tp_mask)
        self.tpm_box = QLineEdit(self)
        self.tpm_box.setFixedWidth(80)
        self.tpm_box.setText(TP_MASK_DEFAULT)
        grid.addWidget(button, i, 0)
        grid.addWidget(self.tpm_box, i, 1)

        i +=1
        button = QPushButton('Configure thresholds', self)
        button.clicked.connect(self.config_thresh)
        self.thresh_override = QCheckBox('Override',self)
        self.thresh_override.setChecked(True)
        self.thresh_override.stateChanged.connect(self.config_thresh)
        self.thresh_val = QLineEdit(self)
        self.thresh_val.setFixedWidth(80)
        self.thresh_val.setText('2700')
        grid.addWidget(button, i, 0)
        grid.addWidget(self.thresh_override, i, 1)
        grid.addWidget(self.thresh_val, i, 2)

        i +=1
        button = QPushButton('Write pixel matrix', self)
        button.clicked.connect(self.write_pixels)
        grid.addWidget(button, i, 0)

        i +=1
        button = QPushButton('Setup testpulse', self)
        button.clicked.connect(self.set_tp)
        label1 = QLabel("TP counts", self)
        grid.addWidget(label1, i, 1)
        self.tp_box = QLineEdit(self)
        self.tp_box.setFixedWidth(80)
        self.tp_box.setText('9')
        grid.addWidget(self.tp_box, i, 2)
        grid.addWidget(button, i, 0)

        i +=1
        self.tp_ana_dig = QCheckBox('Digital',self)
        self.tp_ana_dig.setChecked(False)
        self.tp_ana_dig.stateChanged.connect(self.set_tp)
        self.tp_link_shutter = QCheckBox('Link Shutter',self)
        self.tp_link_shutter.setChecked(True)
        self.tp_link_shutter.stateChanged.connect(self.set_tp)
        grid.addWidget(self.tp_ana_dig, i, 1)
        grid.addWidget(self.tp_link_shutter, i, 2)

        i +=1
        self.HB_button = QPushButton('Toggle heartbeat on/off', self)
        self.HB_button.clicked.connect(self.toggle_hb)
        self.HB_button.setCheckable(True)
        #self.HB_button.setChecked(HEARTBEAT_ENABLE)
        grid.addWidget(self.HB_button, i, 0)

        i +=1
        button = QPushButton('Acquire image', self)
        button.clicked.connect(self.acq)
        label2 = QLabel("# TP Repeats", self)
        grid.addWidget(label2, i, 1)
        self.tp_repeat = QLineEdit(self)
        self.tp_repeat.setFixedWidth(80)
        self.tp_repeat.setText('1')
        grid.addWidget(self.tp_repeat, i, 2)
        grid.addWidget(button, i, 0)

        i +=1
        self.shutter_sc = QCheckBox('SC Shutter',self)
        self.shutter_sc.setChecked(False)
        grid.addWidget(self.shutter_sc, i, 0)
        label3 = QLabel("Shutter time (s)", self)
        grid.addWidget(label3, i, 1)
        self.shut_time = QLineEdit(self)
        self.shut_time.setFixedWidth(80)
        grid.addWidget(self.shut_time, i, 2)
        self.shut_time.setText('2')

        i +=1
        button = QPushButton('Reset Timepix', self)
        button.clicked.connect(self.reset)
        grid.addWidget(button, i, 0)

        i += 1
        button = QPushButton('Execute script', self)
        #button.clicked.connect(self.exec_script)
        button.clicked.connect(self.debug_call)
        grid.addWidget(button, i, 0)
        self.script_box = QLineEdit(self)
        self.script_box.setFixedWidth(80)
        grid.addWidget(self.script_box, i, 1)

        i +=1
        # Create input boxes and buttons
        #label = QLabel("Write register", self)
        #grid.addWidget(label, i, 0)
        self.reg_wr_box = QLineEdit(self)
        self.reg_wr_box.setFixedWidth(80)
        grid.addWidget(self.reg_wr_box, i, 1)
        self.reg_wval_box = QLineEdit(self)
        self.reg_wval_box.setFixedWidth(80)
        grid.addWidget(self.reg_wval_box, i, 2)
        button = QPushButton('Write register', self)
        button.clicked.connect(self.write_register)
        grid.addWidget(button, i, 0)

        i +=1
        self.reg_rd_box = QLineEdit(self)
        self.reg_rd_box.setFixedWidth(80)
        grid.addWidget(self.reg_rd_box, i, 1)
        self.reg_rval_box = QLineEdit(self)
        self.reg_rval_box.setFixedWidth(80)
        grid.addWidget(self.reg_rval_box, i, 2)
        button = QPushButton('Read register', self)
        button.clicked.connect(self.read_register)
        grid.addWidget(button, i, 0)
        
        i +=1
        self.set_fake_box = QLineEdit(self)
        self.set_fake_box.setFixedWidth(80)
        grid.addWidget(self.set_fake_box, i, 1)
        button = QPushButton('Set Fake Rate', self)
        button.clicked.connect(self.set_fake_rate)
        grid.addWidget(button, i, 0)


        i +=1
        button = QPushButton('Quit', self)
        button.clicked.connect(self.quitgui)
        grid.addWidget(button, i, 0)

        self.show()
    # Turn off/on the heartbeat
    def heartbeat(self, on):
        heartbeat_shift = 20
        if not on:
            print("HB OFF")
            #vcu128.SimpleWriteRequest(addr=0x4c02,val=0x287)
            vcu128.SimpleWriteRequest(addr=0x4c02,val=(heartbeat_shift<<5) | 0x7)
            vcu128.SimpleWriteRequest(addr=0xCc02,val=(heartbeat_shift<<5) | 0x7)
        else:
            print("HB ON")
            #vcu128.SimpleWriteRequest(addr=0x4c02,val=0x297)
            vcu128.SimpleWriteRequest(addr=0x4c02,val=(heartbeat_shift<<5) | 0x17)
            #time.sleep(0.1)
            vcu128.SimpleWriteRequest(addr=0xCc02,val=(heartbeat_shift<<5) | 0x17)
        self.HB_button.setChecked(on)

    def execute_all(self):
        #Turn off housekeeping during setup
        print("\n\n")
        vcu128.Set_HK_rate(0)
        vcu128.send_params(DECODE_PIXADDR, GRAY_COUNTER, DECODE_TOTTOA, DIG_PIX_PW, ROLLOVER_ON, USE_GAIN_OS, USE_CENTROID)
        print("================ Setting Up TP4 Board ======================")
        #self.q = setup_vcu128()
        self.DAC_I, self.DAC_VB, self.DAC_VT, self.AEOC, self.OSR = setup_tpx4()
        #print(f'OSR: {self.OSR}')
        #print(f'DAC_VB: {self.DAC_VB}')
        #print(f'DAC_VT: {self.DAC_VT}')
        self.ena_mask = load_mask(self.pm_box.text())
        self.tp_mask = load_tpmask(self.tpm_box.text())
        self.eq_mask = np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype=np.uint8)
        config_thresh(self)
        program_pixels(self.ena_mask, self.tp_mask, self.eq_mask)
        SP_config()
        tpcnt = int(self.tp_box.text())
        setup_tp(tpcnt, self.tp_ana_dig.isChecked(), self.tp_link_shutter.isChecked())
        tprepeat = int(self.tp_repeat.text())
        shutter_open_time = float(self.shut_time.text())
        #Turn on housekeeping after setup
        
        api.reset_gwt_fifo(top=True, channels=0x01, bot_channels=0x10, service=0)
        api.reset_gwt_fifo(top=False, channels=0x01, bot_channels=0x10, service=0)
        if (USE_CENTROID):
            vcu128.set_centroid_params(time_window = CENT_TIME_WIN, \
            EPS = CENT_EPS, \
            min_pixels = CENT_MIN_PIXELS, \
            max_pixels = CENT_MAX_PIXELS)
        if (LOAD_LUTS_FROM_FILES):
            print("Writing Gain LUT from " + fbase + GAIN_LUT_FILE + "...", end="")
            val_list = []
            with open(fbase + GAIN_LUT_FILE, newline ='\n') as f:
                csvrdr = csv.reader(f, delimiter=',', quotechar= '|', quoting= csv.QUOTE_NONNUMERIC)
                for row in csvrdr:
                    val_list.append(row)
            vcu128.LoadLUT(0, val_list)
            print("done")
            print("Writing Offset LUT from " + fbase + OFFSET_LUT_FILE + "...", end="")
            val_list = []
            with open(fbase + OFFSET_LUT_FILE, newline ='\n') as f:
                csvrdr = csv.reader(f, delimiter=',', quotechar= '|', quoting= csv.QUOTE_NONNUMERIC)
                for row in csvrdr:
                    val_list.append(row)
            vcu128.LoadLUT(1, val_list)
            print("done")
        vcu128.Set_HK_rate(HK_RATE)
        self.heartbeat(HEARTBEAT_ENABLE)

    def init_vcu(self):
        self.q = setup_vcu128()

    def init_tpx(self):
        self.DAC_I, self.DAC_VB, self.DAC_VT, self.AEOC, self.OSR = setup_tpx4()

    def load_pixel_mask(self):
        self.ena_mask = load_mask(self.pm_box.text())

    def load_tp_mask(self):
        self.tp_mask = load_tpmask(self.tpm_box.text())
        self.eq_mask = np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype=np.uint8)

    def config_thresh(self):
        config_thresh(self)

    def write_pixels(self):
        program_pixels(self.ena_mask, self.tp_mask, self.eq_mask)
        SP_config()

    def set_tp(self):
        tpcnt = int(self.tp_box.text())
        setup_tp(tpcnt, self.tp_ana_dig.isChecked(), self.tp_link_shutter.isChecked())

    def toggle_hb(self):
        global HEARTBEAT_ENABLE
        if HEARTBEAT_ENABLE:
            HEARTBEAT_ENABLE = False
        else:
            HEARTBEAT_ENABLE = True
        self.heartbeat(HEARTBEAT_ENABLE)

    def acq(self):
        tprepeat = int(self.tp_repeat.text())
        shutter_open_time = float(self.shut_time.text())

        acquire(self.q, self.ena_mask, self, shutter_open_time, tprepeat)

    def reset(self):
        vcu128.reset()

    def quitgui(self):
        print('Telling thread to stop')
        vcu128.stop_thread(1)
        vcu128.closesocket()
        quit()

    #def exec_script(self):
        #self.reademall("readAllTpxRegs.txt")
        
    def exec_script(self):
        fname = self.script_box.text()
        f = open(fname,"r")
        cmd_payload = bytearray(10000)
        cmd_payload[0] = 0x19
        flen = 1
        while(True):
            line=f.readline().strip().replace(" ","")
            print(line)
            if not line:
                break
            i=1
            k=3
            cmd_payload[flen] = 0xAA
            cmd_payload[flen+1] = 0
            if line[0]=='R' or line[0]=='r':
                cmd_payload[flen+2] = 1
                while(i<len(line)):
                    cmd_payload[flen+k] = int(line[i:i+2],16)
                    #print("%s:%2x" % (line[i:i+2], int(line[i:i+2],16)))
                    i += 2
                    k += 1
                flen += (len(line[1:])>>1) + 13 
                #flen += (len(line[1:])>>1) + 43
            elif line[0]=='W' or line[0]=='w':
                cmd_payload[flen+2] = 0
                while(i<len(line)):
                    cmd_payload[flen+k] = int(line[i:i+2],16)
                    #print("%s:%2x" % (line[i:i+2], int(line[i:i+2],16)))
                    i += 2
                    k += 1
                flen += (len(line[1:])>>1) + 13
                #flen += (len(line[1:])>>1) + 43
            #print ('flen %d' % flen)
        cmd_payload[flen+k] = 0;      # fill packet with extra 0s to ensure command fills 32 bits
        cmd_payload[flen+k+1] = 0;
        cmd_payload[flen+k+2] = 0;
        #for n in range(24):
        #   print(hex(cmd_payload[n]))
        #print(cmd_payload)
        sendit(cmd_payload,flen)

    def write_register(self):
        try:
            regstr = self.reg_wr_box.text()
            valstr = self.reg_wval_box.text()
            reg = int(regstr, 0)
            val = int(valstr, 0)
            print(f'Write register {hex(reg)} value {val}')
            vcu128.SimpleWriteRequest(addr=reg,val=val) 
        except ValueError:
            print('No values to write')

    def read_register(self):
        try:
            reg = int(self.reg_rd_box.text(), 0)
            readval = vcu128.ReadRegRequest(addr=reg)
            print(f'Reading register {hex(reg)}')
            self.reg_rval_box.setText(hex(readval))
        except ValueError:
            print('No register to read')

    def set_fake_rate(self):
        try:
            reg = int(self.set_fake_box.text(), 0)
            if (reg > 255): reg = 255
            if (reg < 0): reg = 0
            vcu128.Set_fake_rate(reg)
            self.set_fake_box.setText(ascii(reg))
        except ValueError:
            print('No rate set')

    def debug_call(self):
        #De-assert the USE_CENTROID bit to flush old events, then re-assert
        vcu128.send_params(DECODE_PIXADDR, GRAY_COUNTER, DECODE_TOTTOA, DIG_PIX_PW, ROLLOVER_ON, USE_GAIN_OS, 0)
        vcu128.send_params(DECODE_PIXADDR, GRAY_COUNTER, DECODE_TOTTOA, DIG_PIX_PW, ROLLOVER_ON, USE_GAIN_OS, USE_CENTROID)
        vcu128.set_centroid_params(time_window = CENT_TIME_WIN, \
        EPS = CENT_EPS, \
        min_pixels = CENT_MIN_PIXELS, \
        max_pixels = CENT_MAX_PIXELS)

        
    def closeEvent(self, event):
        global CONNECTED
        if CONNECTED==True:
            vcu128.closesocket()
    
    def reademall(self, fname):
        regsTpx = [0xC202, 0xC203, 0xC204, 0xC205, 0xC206, 0xC207, 0xC208, 0xC209, 0xC300, 0xCB02, 0xCB09, 0xCC00, 0xCC01, 0xCC02, 0xCC03, 0xCC04, 0xCC05, 0xCC06, 0xCC07, 0xCC08, 0xCD20, 0xCD21, 0xCD22, 0xC000, 0xC001, 0xC002, 0xC003, 0xCB00, 0xCB01, 0xCB03, 0xCB04, 0xCB05, 0xCB06, 0xCB07, 0xCB08, 0xCD00, 0xCD01, 0xCD02, 0xCD03, 0xCD04, 0xCD05, 0xCD06, 0xCD07, 0xCD08, 0xCD09, 0xCD0A, 0xCD0B, 0xCD0C, 0xCD0D, 0x8000, 0x8001, 0x8002, 0x8003, 0x8010, 0x8011, 0x8012, 0x8013, 0x8014, 0x8015, 0x8016, 0x8017, 0x8018, 0x8019, 0x801A, 0x801B, 0x801C, 0x801D, 0x8020, 0x8021, 0x8022, 0x8023, 0x8024, 0x8025, 0x8026, 0x8027, 0x8028, 0x8029, 0x802A, 0x802B, 0x802C, 0x802D, 0x8030, 0x8031, 0x8032, 0x8033, 0x8034, 0x8035, 0x8036, 0x8037, 0x8038, 0x8039, 0x803A, 0x803B, 0x803C, 0x803D, 0x8040, 0x8041, 0x8042, 0x8043, 0x8044, 0x8045, 0x8046, 0x8047, 0x8048, 0x8049, 0x804A, 0x804B, 0x804C, 0x804D, 0x8050, 0x8051, 0x8052, 0x8053, 0x8054, 0x8055, 0x8056, 0x8057, 0x8058, 0x8059, 0x8060, 0x8061, 0x8062, 0x8064, 0x8070, 0x8071, 0x8072, 0x8073, 0x8074, 0x8075, 0x8076, 0x8077, 0x8078, 0x8079, 0x807A, 0x807B, 0x807C, 0x807D, 0x8080, 0x8081, 0x8082, 0x8083, 0x8084, 0x8085, 0x8086, 0x8087, 0x8088, 0x8089, 0x808A, 0x808B, 0x808C, 0x808D, 0x8100, 0x8200, 0x9000, 0xA01A, 0xA01B, 0xA020, 0xA033, 0xA034, 0xAC04, 0xAC05, 0xA000, 0xA001, 0xA002, 0xA003, 0xA004, 0xA005, 0xA006, 0xA007, 0xA008, 0xA009, 0xA00A, 0xA00B, 0xA00C, 0xA00D, 0xA00E, 0xA010, 0xA011, 0xA012, 0xA013, 0xA014, 0xA015, 0xA016, 0xA030, 0xA031, 0xA032, 0x4000, 0x4001, 0x4002, 0x4003, 0x4202, 0x4203, 0x4204, 0x4205, 0x4206, 0x4207, 0x4208, 0x4209, 0x4300, 0x4B02, 0x4B09, 0x4C00, 0x4C01, 0x4C02, 0x4C03, 0x4C04, 0x4C05, 0x4C06, 0x4C07, 0x4C08, 0x4D20, 0x4D21, 0x4D22, 0x4B00, 0x4B01, 0x4B03, 0x4B04, 0x4B05, 0x4B06, 0x4B07, 0x4B08, 0x4D00, 0x4D01, 0x4D02, 0x4D03, 0x4D04, 0x4D05, 0x4D06, 0x4D07, 0x4D08, 0x4D09, 0x4D0A, 0x4D0B, 0x4D0C, 0x4D0D, 0x6000, 0x7000, 0x7001, 0xe000, 0xf0de, 0xf0df, 0xf000, 0xf001, 0xe10f, 0xeeff, 0x610f, 0x6eff]
        testFile = open(fname, "w")
        
        for el in regsTpx:
            try:
                testFile.write(str(hex(el)) + " ")
                if((el != 0x7000) and (el != 0x7001) and (el != 0xf0de) and (el != 0xf0df) and (el != 0xf000) and (el != 0xf001) and (el != 0xc203)and (el != 0x4203)):
                #if((el != 0xc203)and (el != 0x4203)):
                    #testFile.write(bin(tpx4Service.SimpleRead(rpc.SimpleReadRequest(idx=0, addr = el)).val)) #SimpleRead is the function that reads the value of the register at the specified address "el"
                    readval = vcu128.ReadRegRequest(addr=el)
                    #print("***** " + hex(readval))
                    testFile.write(hex(readval))
                else:
                    if((el != 0xc203) and (el != 0x4203)):
                        #testFile.write(rpc.decode_u256(tpx4Service.ReadReg(rpc.ReadRegRequest(idx=0, addr=el, count = 1)).data))
                        readval = vcu128.ReadRegRequest(addr=el)
                        testFile.write(readval.decode('ascii'))
                    #else:
                        #testFile.write(bin(rpc.decode_u384(tpx4Service.ReadReg(rpc.ReadRegRequest(idx=0, addr=el, count = 1)).data)))
                testFile.write('\n')
            except Exception:
                continue
        testFile.close()

if __name__ == '__main__':
    app = QApplication(sys.argv)
    ex = App()
    ex.show()
    sys.exit(app.exec_())

