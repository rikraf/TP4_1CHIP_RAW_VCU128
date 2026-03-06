from PyQt5.QtCore import QThread, pyqtSignal
from PyQt5.QtCore import Qt
from PyQt5.QtWidgets import *
import numpy as np
import pyqtgraph as pg
import time
import socket

from timepix_utils import *

import sys
sys.path.insert(1,'./common')
import os
import api as api
#import dacs as dacs
#import queue
import matrix as mat

print_resp = 0
num2get = 10000
NUM_RESP_IN_PKT = 1111

TOT_TOA_MODE=0x0
OP_MODE=TOT_TOA_MODE
GRAY_COUNTER=True
RATIO_VCO_CKDLL=16  #Should be 16 if VCO was ok
T_CLK_DLL=16*1000/640

SHUTTER_TIME_ON=5
CLUSTER_SIZE_ACCEPTANCE_MIN=1
CLUSTER_SIZE_ACCEPTANCE_MAX=100
CLUSTER_SIZE=20

logfilename = ".\\TP4_100GbE_log.csv"
PC_IP = "192.168.4.100"
LOCALHOST = "127.0.0.1"
UDP_SCI_PORT= 5003
UDP_DISPLAY_PORT = 7686
BYTES_IN_SCI_PKT = 8918


RANGE_THR=1
START=500
STOP=10500
THR_STEP=int((STOP-START)/RANGE_THR)

ARRAY_SIZE_X=448
ARRAY_SIZE_Y=512
NO_OF_PIXELS = 512 * 448

# container for all the packet data while it's coming in
UDP_PACKETS_MAX = 10000
packet_buffer = bytearray(9000*UDP_PACKETS_MAX)

# Fetches the images from the network
class TimePixImageFetcher(QThread):
    imageUpdated = pyqtSignal(np.ndarray)

    def __init__(self, imgViewer : pg.ImageView, fps=60):
        super().__init__()
        self.imgViewer = imgViewer

        self.img = np.zeros(448*512, dtype=int)

        # Connect to 100 Gbit network
        try :
            self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM) # UDP
            print ("Socket Created")
        except socket.error as msg :
            print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
            sys.exit()    
        self.sock.settimeout(100)
        self.sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, BYTES_IN_SCI_PKT*1000)   #AST

        #Should not need to bind to the port, since we're not sending a reply.  But we do.
        try:
            self.sock.bind((PC_IP, UDP_SCI_PORT))
        except socket.error as msg:
            print ('Bind failed. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
            sys.exit()

        self.counter = 0
        self.integrate_mode = 0
        self.fps = fps
    
    def run(self):
        old_pkt_num = 0
        tot_missed = 0
        packet_buf_idx = 0
        while True:
            t1=0
            tot_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
            toa_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
#            toa_ref0=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='float')
            pc_m=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='uint16')
            tot_map=np.zeros(shape=(30,30), dtype='float')
            toa_map=np.zeros(shape=(30,30), dtype='float')
            pc_map=np.zeros(shape=(30,30), dtype='int')
            toa_neg_map=np.zeros(shape=(ARRAY_SIZE_X,ARRAY_SIZE_Y), dtype='int')

#            for X in range(0,ARRAY_SIZE_X,1):
#                for Y in range(0,ARRAY_SIZE_Y,1):
#                    toa_ref0[X][Y]=-1
#            ftoa_fall_hist=[]
#            ftoa_rise_hist=[]
#            uftoa_start_hist=[]
#            uftoa_stop_hist=[]

#            tot_hist_clusters={}
#            for i in range(CLUSTER_SIZE_ACCEPTANCE_MIN,CLUSTER_SIZE_ACCEPTANCE_MAX):
#                tot_hist_clusters[i]=[]
#            tot_hist_clusters_size=[]

            c_pack=0
            shutter_time=0
            last_top_HB = 0
            last_bot_HB = 0

            # Reads bottom Periphery
            enable_exit=[0,0]
            t1=[0,0]
            th=[0,0]
            heartbit_num=[0,0]
            tot_hd=[]
#            cluster=[]

            num_resp = 0
            #while (num_resp<num2get):
            start_time = time.time()
            gotPixel=False      # have we seen any valid pixels yet?
            collecting=True

            # We're collecting as long as we are either waiting for pixels to come in or
            # we've received valid pixels and we're waiting for them to end with 0xFFFFFFFF
            # When we start seeing real pixels, move those packets to a temporary buffer to
            # be processed after the valid data ends. Stop collecting when we see 0xFFFFFFFFFFFFFFFF
            # at the beginning of a packet
            #print('About to start collecting packets')
            while collecting:
            #while ((time.time() - start_time) < SHUTTER_TIME_ON):
                try:
                    reply = self.sock.recvfrom(BYTES_IN_SCI_PKT)
                except socket.error as socketerror:
                    print("Failed to capture data: ", socketerror)
                    continue
                #print ("Bytes Received =" + str(len(reply[0])))
                rcvd_bytes = reply[0]
                #There are 1112 8B response values in the packet
                #The first 20 of the payload are unused, then there's a 2B packet serial number
                # and at byte 22 the actual responses start
                pkt_num = rcvd_bytes[21]*256+rcvd_bytes[20]

                # buffer_size = len(rcvd_bytes) # this should be 8960
                if old_pkt_num != pkt_num-1:
                    if pkt_num != 0:
                        missed = pkt_num - old_pkt_num
                        tot_missed += missed
                        #print(f'Old:new packet num {old_pkt_num}:{pkt_num}')
                    else:
                        tot_missed = 0
                old_pkt_num = pkt_num

                idx = 22
                resp = int.from_bytes(rcvd_bytes[idx:idx+8], 'little')
                if (resp == 0xffffffffffffffff):
                        if gotPixel:
                            collecting=False
                            #print(f'Finished an exposure, total missed packets {tot_missed}')
                else:
                    # Check to see if this is the first valid pixel we've received
                    # If so, mark the status and reset the buffer pointer
                    if gotPixel == False:
                        #print('Got our first pixel data')
                        gotPixel = True
                        packet_buf_idx = 0
                    # The whole packet is 8960 bytes long, but we don't see the first 42 bytes
                    # Then the first 22 bytes of the packet are blank to align the data 8960-42-22=8896
                    if (packet_buf_idx+8896 < UDP_PACKETS_MAX*8896):
                        packet_buffer[packet_buf_idx:packet_buf_idx+8896] = rcvd_bytes[22:]
                        packet_buf_idx += 8896


                # print ("Packet payload = " + str(len(rcvd_bytes)) + " bytes, pkt number = " + hex(pkt_num))
            
            # Now that we've collected an exposure, it's time to process the packets and display the image
            pixels = packet_buf_idx//8
            print(f'Collection done, processing {pixels} pixels now')
            idx = 0
            for n in range(pixels):
        #AST        if (num_resp/100.0 == int(num_resp/100.0)): print ("Num responses = ", num_resp)
                resp = int.from_bytes(packet_buffer[idx:idx+8], 'little')
                idx += 8
#                    if (print_resp == 1): print(hex(resp))
                # If the data is all F, then there should be no more pixles in this packet
                # If some pixels have already been captured, consider that the exposure is done
                # if the first value in the packet is all F. Otherwise, check to see if more data
                # is coming in on the next packet
                # Otherwise, just keep accepting packets
                if (resp == 0xffffffffffffffff):
                    continue   

                # if we get this far, we're looking at pixels
                #  num_resp += 1
                pack=api.decode_packet(resp, OP_MODE, GRAY_COUNTER, RATIO_VCO_CKDLL)
                Top=pack[1]
                addr=mat.addr_EoCSpPix_to_ColRow(addr=pack[2])
                X=addr[0]
                Y=addr[1]
                if pack[0] == 'DATA TOA-TOT': # and pack[11]<2047 and pack[11]>0: #TOT=2047 remove noise packets
                    # print (c_pack,X,Y,pack[16],pack[14],th[Top]-t1[Top], th[Top], t1[Top], heartbit_num)
                  #  ftoa_rise=pack[9]
                  #  ftoa_fall=pack[10]
                    tot_hd=pack[14]*T_CLK_DLL
                  #  pack_time=(th[Top]-t1[Top])*T_CLK_DLL*10**-9
                  #  packet_info=[X,Y, pack[16], tot_hd, pack_time ,c_pack, pack[6], pack[7], pack[8], ftoa_rise, ftoa_fall, pack[11], pack[17], pack[12]]
#                        found, cluster_num = mat.find_packet(packet_info, cluster, CLUSTER_SIZE)
#                        if not found:
#                            cluster.append([])
#                            cluster_num=len(cluster)-1
#                        if pack[11] > 0:
#                            cluster[cluster_num].append(packet_info)
                    tot_m[X][Y]=tot_hd
                    toa_m[X][Y]=pack[16]*25.
                    pc_m[X][Y]+=1

                    c_pack+=1

                #time.sleep(0.0001)
                #threshold = threshold + 0x100
                if pack[0] == 'CONTROL':
                    if pack[2] == 224:  #Heartbit
                        #print (c_pack,pack)
                        HB_time = (pack[3] & 0xffff_ffff_ffff) 
                        if  pack[1] == 1:
                            print(c_pack, pack[2], pack[1], HB_time, HB_time - last_top_HB, HB_time - last_bot_HB)
                            last_top_HB = HB_time
                        else:
                            print(c_pack, pack[2], pack[1], HB_time, HB_time - last_bot_HB, HB_time - last_top_HB)
                            last_bot_HB = HB_time
                        
                        th[Top]=pack[3]
                        heartbit_num[Top] += 1
                        # if Top and t1[1]>0:
                        #     print ('Time: %.6fs'%((pack[3]-t1[1])*25*8*10**-9))
                        # if not Top and t1[0]>0:
                        #     print ('Time: %.6fs'%((pack[3]-t1[0])*25*8*10**-9))
                    if pack[2] == 225:  #Shutter rise
                        #print (c_pack,pack)
                        print(c_pack, pack[2], pack[1], (pack[3] & 0xffff_ffff_ffff))
                        t1[Top] = pack[3]

                    #if pack[2] == 226 and (t1[0]>0 or t1[1]>0):
                    if pack[2] == 226:
                        enable_exit[Top]=1   #Shutter fall
                        shutter_time=(pack[3]-t1[Top])*0.025*8  #Should be 16 if VCO was ok*8
                        #print (c_pack,pack)
                        print(c_pack, pack[2], pack[1], (pack[3] & 0xffff_ffff_ffff))



         #   img = np.reshape(self.img, (448,512))
            print('Sending the image to be displayed')
            self.imageUpdated.emit(pc_m)
             #   if not self.integrate_mode:
             #       self.img = np.zeros(448*512)
             #   self.counter = 0
             #   time.sleep(1/self.fps)

# CursorDetails mangaes the values of the cursor over the a specific images displayed.
# Inherits QLabel and displays stat information regarding the image and pixel image the 
# Cursor is hovering over.
class CursorDetails(QLabel):
    textFormat = """[X,Y]:\t\t[{x_val},{y_val}]
Matrix:\t\t({matrixInfo})
(TOP,EOC,SPGroup,SPixel,Pixel)
Count:\t\t{count}
Min:\t\t{min}
Max:\t\t{max}
Total:\t\t{total}
Mean:\t\t{mean}
Std. dev.:\t{std}\n\n"""
    def __init__(self, x_val : int = 0, y_val=0, count=0, min=0, max=0, total=0, mean=0, std=0):
        super(QLabel, self).__init__()
        self.x_val = x_val
        self.y_val = y_val
        self.count = count
        self.min = min
        self.max = max
        self.total = total
        self.mean = mean
        self.std = std
        self.updateText()
        
    def updateText(self):
        self.setText(self.textFormat.format(x_val=self.x_val, 
                                            y_val=self.y_val,
                                            matrixInfo=image_to_matrix_coordinates(self.x_val, self.y_val),
                                            count=self.count, 
                                            min=self.min, 
                                            max=self.max, 
                                            total=self.total, 
                                            mean=self.mean, 
                                            std=self.std))

    def setCursorHover(self, x_val, y_val, count):
        self.x_val = x_val
        self.y_val = y_val
        self.count = count
        self.updateText()

    def setImageStats(self, min, max, total, mean, std, count=None):
        self.min = min
        self.max = max
        self.total = total
        self.mean = mean
        self.std = std
        if count != None:
            self.count = count
        self.updateText()

class ImageViewConfig():
    def __init__(self, frameNumber : int = 0, minLevel : int = 0, maxLevel : int = 0, 
    autoRange : bool = True, countRate : bool = False, histogram : bool = False, 
    colormap : str = "gray", colormapSource : str = "matplotlib", filterChain : str = "none") -> None:

        self.frameNumber : int = frameNumber
        self.minLevel : int = minLevel
        self.maxLevel : int = maxLevel
        self.autoRange : bool = autoRange
        self.countRate : bool = countRate
        self.histogram : bool = histogram
        self.colormap : str = colormap
        self.colormapSource : str = colormapSource
        self.filterChain :str = filterChain

class TimepixImageControl(QWidget):
    set_img = pyqtSignal(int)
    histogram_img = pyqtSignal(int)
    update_image = pyqtSignal(np.ndarray)
    update_image_config = pyqtSignal()
    update_image_viewer = pyqtSignal(ImageViewConfig)

    color_maps = ["Gray", "Jet", "Hot", "Cool"]
    auto_range_modes = ["Min - Max", "0.01 - 0.99 fractile", "0.05 - 0.95 fractile"]

    def __init__(self, autoLevel=True):
        super(TimepixImageControl, self).__init__()
        self.setFixedWidth(350)

        self.imgViewConfig = ImageViewConfig()

        toolbarLayout = QVBoxLayout()

        frameToolLayout = QHBoxLayout()
        frameToolLayout.addWidget(QLabel("Frame"))
        self.frameCounterTool = QSpinBox()
        self.frameCounterTool.valueChanged.connect(self.setImgFrame)
        frameToolLayout.addWidget(self.frameCounterTool)

        self.updateFrame = QPushButton("Start")
        self.updateFrame.setCheckable(True)
        self.updateFrame.setChecked(True)
        frameToolLayout.addWidget(self.updateFrame)

        self.frameDecrement = QPushButton("<")
        self.frameDecrement.setFixedWidth(30)
        self.frameDecrement.pressed.connect(self.decrementFrame)
        self.frameIncrement = QPushButton(">")
        self.frameIncrement.setFixedWidth(30)
        self.frameIncrement.pressed.connect(self.incrementFrame)
        frameToolLayout.addWidget(self.frameDecrement)
        frameToolLayout.addWidget(self.frameIncrement)
        toolbarLayout.addLayout(frameToolLayout)
        
        toolbarLayout.addWidget(QHLine())
        
        minLevelLayout = QGridLayout()
        minLevelLayout.addWidget(QLabel("Min Level:"), 0, 0)
        self.minLevelLock = QCheckBox("Lock")
        self.minLevelLock.stateChanged.connect(self.minLockStateChanged)
        minLevelLayout.addWidget(self.minLevelLock, 1, 0)
        self.minLevel = QLineEdit()
        self.minLevel.setFixedHeight(28)
        self.minLevel.textChanged.connect(self.updateMinSlider)
        minLevelLayout.addWidget(self.minLevel, 0, 1)
        self.minLevelSlider = QSlider(Qt.Horizontal)
        self.minLevelSlider.sliderMoved.connect(self.updateMinText)
        minLevelLayout.addWidget(self.minLevelSlider, 1, 1)
        minLevelLayout.addWidget(QPushButton("Under\n Warning"), 0, 2)
        toolbarLayout.addLayout(minLevelLayout)

        toolbarLayout.addWidget(QHLine())

        maxLevelLayout = QGridLayout()
        maxLevelLayout.addWidget(QLabel("Max Level:"), 0, 0)
        self.maxLevelLock = QCheckBox("Lock")
        self.maxLevelLock.stateChanged.connect(self.maxLockStateChanged)
        maxLevelLayout.addWidget(self.maxLevelLock, 1, 0)
        self.maxLevel = QLineEdit()
        self.maxLevel.setFixedHeight(28)
        self.maxLevel.textChanged.connect(self.updateMaxSlider)
        maxLevelLayout.addWidget(self.maxLevel, 0, 1)
        self.maxLevelSlider = QSlider(Qt.Horizontal)
        self.maxLevelSlider.sliderMoved.connect(self.updateMaxText)
        maxLevelLayout.addWidget(self.maxLevelSlider, 1, 1)
        maxLevelLayout.addWidget(QPushButton("Over\n Warning"), 0, 2)
        toolbarLayout.addLayout(maxLevelLayout)

        toolbarLayout.addWidget(QHLine())

        graphControlLayout = QGridLayout()
        self.autoLevel = QCheckBox("Auto Range:")
        self.autoLevel.setChecked(autoLevel)
        self.autoLevelStateChanged(True)
        self.autoLevel.stateChanged.connect(self.autoLevelStateChanged)
        graphControlLayout.addWidget(self.autoLevel, 0, 0)
        self.autoRangeMode = QComboBox()
        for a in self.auto_range_modes:
            self.autoRangeMode.addItem(a)
        graphControlLayout.addWidget(self.autoRangeMode, 0, 1)
        graphControlLayout.addWidget(QCheckBox("Count Rate"), 1, 0)
        graphControlLayout.addWidget(QLabel("Time:"), 1, 1)
        self.histogram = QCheckBox("Histogram: ")
        #self.histogram.stateChanged.connect(self.histogram_img)
        graphControlLayout.addWidget(self.histogram, 2, 0)
        self.autoRefine = QPushButton("Auto refine")
        graphControlLayout.addWidget(self.autoRefine, 2, 1)
        toolbarLayout.addLayout(graphControlLayout)

        toolbarLayout.addWidget(QHLine())
        
        graphButtonLayout = QHBoxLayout()
        graphButtonLayout.addWidget(QPushButton("<-"))
        graphButtonLayout.addWidget(QPushButton("->"))
        graphButtonLayout.addWidget(QPushButton("^"))
        graphButtonLayout.addWidget(QPushButton("V"))
        graphButtonLayout.addWidget(QPushButton("+<->"))
        graphButtonLayout.addWidget(QPushButton("-<->"))
        graphButtonLayout.addWidget(QPushButton("+^"))
        graphButtonLayout.addWidget(QPushButton("-^"))
        toolbarLayout.addLayout(graphButtonLayout)

        toolbarLayout.addWidget(QTextEdit())
        self.cursorDetails = CursorDetails()
        toolbarLayout.addWidget(self.cursorDetails)
        
        graphSettingsLayout = QGridLayout()
        graphSettingsLayout.addWidget(QLabel("Color map:"), 0, 0)
        self.colormap = QComboBox()
        for c in self.color_maps:
            self.colormap.addItem(c)
        self.colormap.currentTextChanged.connect(self.onColorMapChanged)
        graphSettingsLayout.addWidget(self.colormap, 0, 1)
        graphSettingsLayout.addWidget(QLabel("Filter chain:"), 1, 0)
        self.filterChain = QComboBox()
        self.filterChain.addItem("None")
        graphSettingsLayout.addWidget(self.filterChain, 1, 1)
        toolbarLayout.addLayout(graphSettingsLayout)
        
        self.autoUpdatePreview = QCheckBox("Auto Update Preview")
        self.autoUpdatePreview.setChecked(True)
        toolbarLayout.addWidget(self.autoUpdatePreview)
        self.setLayout(toolbarLayout)

    def incrementFrame(self):
        if self.updateFrame.isChecked():
            return
        self.frameCounterTool.setValue(self.frameCounterTool.value()+1)
        self.set_img.emit(self.frameCounterTool.value())

    def decrementFrame(self):
        if self.updateFrame.isChecked():
            return
        self.frameCounterTool.setValue(self.frameCounterTool.value()-1)
        self.set_img.emit(self.frameCounterTool.value())

    def setImgFrame(self, index):
        if self.updateFrame.isChecked():
            return
        self.set_img.emit(index)
    
    def updateLevelRange(self, minLevel, maxLevel):
        self.minLevelSlider.setMinimum(minLevel)
        self.minLevelSlider.setMaximum(maxLevel)
        self.maxLevelSlider.setMinimum(minLevel)
        self.maxLevelSlider.setMaximum(maxLevel)
        self.update_image_config.emit()
    
    def updateMinText(self):
        self.minLevel.setText(str(self.minLevelSlider.value()))

    def updateMinSlider(self):
        try:
            self.minLevelSlider.setValue(int(float(self.minLevel.text())))
        except ValueError:
            print("Value Error Min Level")

    def updateMaxText(self):
        self.maxLevel.setText(str(self.maxLevelSlider.value()))

    def updateMaxSlider(self):
        try:
            self.maxLevelSlider.setValue(int(float(self.maxLevel.text())))
        except ValueError:
            print("Value Error Min Level")

    def autoLevelStateChanged(self, state):
        self.minLevelLock.setDisabled(state)
        self.minLevelLock.setChecked(state)
        self.minLockStateChanged(state)
        
        self.maxLevelLock.setDisabled(state)
        self.maxLevelLock.setChecked(state)
        self.maxLockStateChanged(state)
        self.update_image_config.emit()

    def minLockStateChanged(self, state):
        self.minLevel.setDisabled(state)
        self.minLevelSlider.setDisabled(state)

    def maxLockStateChanged(self, state):
        self.maxLevel.setDisabled(state)
        self.maxLevelSlider.setDisabled(state)


    def onColorMapChanged(self, value):
        self.imgViewConfig.colormap = value
        self.update_image_viewer.emit(self.imgViewConfig)

class TimepixImageView(pg.ImageView):
    def __init__(self, parent=None, name="ImageView", view=None, imageItem=None, levelMode='mono', *args):
        pg.setConfigOption('background', 'w')
        if view == None:
            view = pg.PlotItem()
            view.setLabel(axis='left', text='Y-axis')
            view.setLabel(axis='bottom', text='X-axis')
        
        super().__init__(parent=parent, name=name, view=view, imageItem=imageItem, levelMode=levelMode, *args)

        self.setImage(np.zeros((448, 512)))
        self.getView().invertY(False)
        self.ui.histogram.hide()
        self.ui.roiBtn.hide()
        self.ui.menuBtn.hide()


def main():
    app = QApplication([])
    window = QWidget()
    layout = QHBoxLayout()
    layout.addWidget(TimepixImageView())
    layout.addWidget(TimepixImageControl())
    window.setLayout(layout)
    window.resize(1200,800)
    window.show()
    app.exec_()
    



if __name__ == "__main__":
    main()
