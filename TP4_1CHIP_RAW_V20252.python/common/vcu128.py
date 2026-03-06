import os
import sys
import socket
import time
import string
#import _thread
import threading
import math
import numpy as np

enable_resend = 1

get_science = 0
verbose=False
#We'll put cmd_pkt_ser_no in every register write, and check that they're sequential in the MB
cmd_pkt_serno = 0
#dictionary to record reg values
reg_vals = {}
#file to write actual reg values to
reg_dump_file = 'reg_dump.txt'

#Send to hard-coded VCU128 address
UDP_SRC_IP = "192.168.1.100"

UDP_DEST_IP = "192.168.1.10"

#VCU128 expects commands on this port
UDP_CMD_PORT= 5001
#UDP_CMD_PORT= 60001

# global semaphore that tells us whether we got the expected command response from TPX
cmd_response = 0
thread_stop = 0

#increment this for every command packet sent, so we know if we miss one
cmd_ser_no = 0
#data = ''       # storage for incoming packets

# empty readback dictionary to hold register readbacks
# It will have the register number as the key and 3 elements, the readback bytes,
# the number of nibbles expected, and a new item value
readback = {}

num_resend = 0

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

def sendit(payload,numbytes):
#    cmd = payload[4] << 8 | payload[5]
#    print('Sending %x' % cmd)
#    print('Sending %d\n' % payload[4:10])
    if (numbytes > 1500):
        for x in range(math.ceil(numbytes/1500 + 1)):
            if ((x+1)*1500) > numbytes:
                end = numbytes
            else:
                end = (x+1)*1500
            sock.sendto(bytes(payload[x*1500:end]), (UDP_DEST_IP, UDP_CMD_PORT))
            time.sleep(.005)
    else:
        sock.sendto(bytes(payload[:numbytes]), (UDP_DEST_IP, UDP_CMD_PORT))

        #print(payload[:numbytes])
    #time.sleep(.04)
#    if debug_print: print (payload)

def check_regs():
    global reg_vals
    print("Checking Register Values")
    #first sort the addresses
    addresses = list(reg_vals.keys())
    addresses.sort()
    sorted_reg_vals = {i: reg_vals[i] for i in addresses}
    fhand = open(reg_dump_file, 'w')
    for add, val in sorted_reg_vals.items():
        actual = ReadRegRequest(add)
        print(hex(add), hex(val), hex(actual), end='')
        fhand.write(hex(add) + "," + hex(val) + "," + hex(actual) + "\n\r")
        if (val != actual): print("***************** ERROR *************")
        else: print("")
    print("Done with register check")
    fhand.close()
        

# identical to sendit except transmit socket is specified
def writeTPX4(sock,payload,numbytes):
    if (verbose == True):
        print('Sending %d bytes\n' % numbytes)
    if (numbytes > 1500):
        for x in range(math.ceil(numbytes/1500 + 1)):
            if ((x+1)*1500) > numbytes:
                end = numbytes
            else:
                end = (x+1)*1500
            sock.sendto(bytes(payload[x*1500:end]), (UDP_DEST_IP, UDP_CMD_PORT))
            time.sleep(.015)
    else:
        sock.sendto(bytes(payload[:numbytes]), (UDP_DEST_IP, UDP_CMD_PORT))
    time.sleep(.005)
#    if debug_print: print (payload)

def reset_start():
    # First reset
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x05
    sendit(cmd_payload, 8)
    # Then remove reset
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x03
    sendit(cmd_payload, 8)

def reset():
    # First reset
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x05
    sendit(cmd_payload, 8)

def reset_GTYs():
    # First reset
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x06
    sendit(cmd_payload, 8)

def ResetSciFIFO():
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x09
    sendit(cmd_payload, 8)
    
def SimpleWriteRequest(addr, val):
    global cmd_response
    global reg_vals
    global cmd_pkt_serno
    global num_resend
    if addr in dict:
        bites = dict[addr]//2
    elif 0x6100 <= addr <= 0x6eff or 0xE100 <= addr <= 0xEEFF:
        bites = 32
    elif 0x7000 <= addr <= 0x70DF or 0xF000 <= addr <= 0xF0DF:
        bites = 48
    elif 0x6000 <= addr <= 0x60DF or 0xE000 <= addr <= 0xE0DF:
        bites = 512
    else:
        bites = 2
    #print(bites)
    cmd_payload = bytearray(bites+10)
    cmd_payload[0] = 0x16
    cmd_payload[1] = 0xAA
    cmd_payload[2] = cmd_pkt_serno & 0xff
    cmd_payload[3] = (cmd_pkt_serno >> 8) & 0xff
    cmd_pkt_serno = cmd_pkt_serno + 1
    cmd_reg=addr.to_bytes(2,byteorder='big')
    cmd_payload[4] = cmd_reg[0]
    cmd_payload[5] = cmd_reg[1]
    #print("**" + hex(addr) + " " + hex(val))
    if type(val) == int:
        reg_vals[addr] = val
        cmd_reg=val.to_bytes(bites,byteorder='big')
        if (verbose == True):
            print('Write %x:%x' % (addr,val))
    #elif type(val) == np.int32:
    elif type(val) == bytes:
        if len(val) <= 4:
            reg_vals[addr] = val.to_bytes(4,byteorder='big')
        cmd_reg=val
        if (verbose == True):
            print('Write %x:%s' % (addr,val.hex()))
    else:
        cmd_reg=val.tobytes()
        np.set_printoptions(formatter={'int':hex})
        if (verbose == True):
            print('Write numpy value %x:' % addr)
            print(val)

#            if (len(val) > 80):
#                print(val[0:79])
#            else:
#                print(val)

    for i,n in enumerate(cmd_reg):
        cmd_payload[6+i]=n
    #cmd_payload[6+i+1] = cmd_pkt_serno & 0xff
    #cmd_payload[6+i+2] = cmd_pkt_serno>>8
    #cmd_pkt_serno = cmd_pkt_serno + 1
    #print(cmd_payload)
    # set semaphore cmd_response to 0 before sending command to TPX
    # Stay here and wait until cmd_response goes to 1
    # If it takes too long, try sending the command again
    #RXR
    #A write of 1 to 0xa033 triggers the ADC, and it takes 56ms at nominal settings to respond.
    #Else the response should be fast
    time_lim = .0002
    if addr == 0xa033: time_lim = .01
    if (enable_resend == 0):
        sendit(cmd_payload, bites+8)
    else:
        cmd_response = 0
        while (cmd_response == 0):
            i=0
            sendit(cmd_payload, bites+8)
            while (cmd_response == 0):
                time.sleep(time_lim)
                i += 1
                if (i == 10):
                    print('******************************resending to addr '+ hex(addr)+ '****************************')
                    num_resend += 1
                    break


def DebugSimpleWriteRequest(addr, val):
    if (addr == 0xa00c): print(hex(addr) + " " + hex(val))
    global cmd_response
    if addr in dict:
        bites = dict[addr]//2
    elif 0x6100 <= addr <= 0x6eff or 0xE100 <= addr <= 0xEEFF:
        bites = 32
    elif 0x7000 <= addr <= 0x70DF or 0xF000 <= addr <= 0xF0DF:
        bites = 48
    elif 0x6000 <= addr <= 0x60DF or 0xE000 <= addr <= 0xE0DF:
        bites = 512
    else:
        bites = 2
    #print(bites)
    print("Addr %x bytes %d" % (addr, bites))
    cmd_payload = bytearray(bites+10)
    cmd_payload[0] = 0x16
    cmd_payload[1] = 0xAA
    cmd_reg=addr.to_bytes(2,byteorder='big')
    cmd_payload[4] = cmd_reg[0]
    cmd_payload[5] = cmd_reg[1]
    if type(val) == int:
        cmd_reg=val.to_bytes(bites,byteorder='big')
        print("Integer %d" % val)
    elif type(val) == np.int32:
        cmd_reg=val.tobytes()
        print("numpy type")
    else:
        print(type(val))
    for i,n in enumerate(cmd_reg):
        cmd_payload[6+i]=n
    
    print('Write %x' % addr)
    #print(cmd_payload)
    # set semaphore cmd_response to 0 before sending command to TPX
    # Stay here and wait until cmd_response goes to 1
    # If it takes too long, try sending the command again
    cmd_response = 0
    while (cmd_response == 0):
        sendit(cmd_payload, bites+8)
        while (cmd_response == 0):
            time.sleep(0.001)
            i += 1
            if (i == 1000):
                print('resending')
                break


    
def ReadRegRequest(addr):
    # put together read request
    # Look up number of words (4 bytes) for the size of the command register value
    if addr in dict:
        words = dict[addr]//8
    elif 0x6100 <= addr <= 0x6eff or 0xE100 <= addr <= 0xEEFF:
        words = 4
    elif 0x7000 <= addr <= 0x70DF or 0xF000 <= addr <= 0xF0DF:
        words = 6
    elif 0x6000 <= addr <= 0x60DF or 0xE000 <= addr <= 0xE0DF:
        words = 64
    else:
        words = 1
    if (verbose == True):
        print(words)

    if (verbose == True):
        print('Reading back %x\n' % addr)
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x17
    cmd_payload[1] = words
    cmd_payload[2] = 0xAA
    cmd_payload[4] = 0x1      # read bit
    cmd_reg=addr.to_bytes(2,byteorder='big')
    for i,n in enumerate(cmd_reg):
        cmd_payload[5+i]=n
    #RXR
    ack = 0
    while (ack == 0):
        sendit(cmd_payload, 16)     # send the request
        for i in range(100):
            if addr not in readback:
                time.sleep(0.001)
            elif (readback[addr][2] == 1):
                readback[addr][2] = 0
                ack = 1
    #            return int.from_bytes(readback[addr][0],byteorder='big')
                return int(readback[addr][0],16)
            time.sleep(0.001)
        print('**********************************************NOTHING read from addr '+ hex(addr)+ ' retrying *******************************')
    return 0


def enable_packets():
    global get_science
    #RXR Send command to start science packets
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x7
    cmd_payload[1] = 0x1
    sendit(cmd_payload, 16)     # send the request
    get_science = 1
    
    # tell system to start polling for packet data in software
    # cmd_payload = bytearray(8)
    # cmd_payload[0] = 0x1b
    # cmd_payload[1] = 1
    # cmd_payload[2] = 1
    # cmd_payload[3] = 1
    # sendit(cmd_payload, 16)     # send the request

def enable_software_polling():
    global get_science
    #RXR Send command to start science packets
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x7
    cmd_payload[1] = 0x1
    sendit(cmd_payload, 16)     # send the request
    get_science = 1

def disable_packets():
    global get_science
    #RXR Send command to stop science packets
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x7
    cmd_payload[1] = 0x0
    sendit(cmd_payload, 16)     # send the request
    get_science = 0
    # tell system to stop polling for packet data
    # cmd_payload = bytearray(8)
    # cmd_payload[0] = 0x1c
    # cmd_payload[1] = 0
    # cmd_payload[2] = 0
    # cmd_payload[3] = 0
    # sendit(cmd_payload, 16)     # send the request

def disable_software_polling():
    global get_science
    #RXR Send command to stop science packets
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x7
    cmd_payload[1] = 0x0
    sendit(cmd_payload, 16)     # send the request
    get_science = 0

def enable_hardware_polling(delay):
    # tell system to start polling for packet data in hardware
    cmd_val=delay.to_bytes(4,byteorder='big')
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x1e
    cmd_payload[1] = cmd_val[0] 
    cmd_payload[2] = cmd_val[1]
    cmd_payload[3] = cmd_val[2]
    cmd_payload[4] = cmd_val[3] | 1 # force LSB to 1
    sendit(cmd_payload, 16)     # send the request

def disable_hardware_polling():
    # turn off hardware polling
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x1f
    cmd_payload[1] = 0
    cmd_payload[2] = 0
    cmd_payload[3] = 0
    sendit(cmd_payload, 16)     # send the request


def open_shutter():
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x30
    sendit(cmd_payload, 8)

def close_shutter():
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x31
    sendit(cmd_payload, 8)

#set run status of thread
def stop_thread(stat):
    print('Thread should stop')
    global thread_stop
    thread_stop=stat

def send_params(pixaddr_decode = 1,
                gray_decode = 1, 
                tottoa_decode = 1,
                digpix_pw = 0x10,
                rollover_on = 1,
                use_gain_os = 1,
                use_centroid = 0):
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x11
    cmd_payload[1] = pixaddr_decode
    cmd_payload[2] = gray_decode
    cmd_payload[3] = tottoa_decode
    cmd_payload[4] = digpix_pw
    cmd_payload[5] = rollover_on
    cmd_payload[6] = use_gain_os
    cmd_payload[7] = use_centroid
    sendit(cmd_payload, 8)

#Load up the Gain (whichone = 0) or offset (1) LUT.  
#Offset =  True for offset, False for gain
#val_list is a 2D list of floating-point signed values of range -128.000 to +127.992
def LoadLUT(whichone, val_list):
    #Need to convert the signed floats into the needed format
    cols = len(val_list)
    rows = len(val_list[0])
    for col in range(cols):
        cmd_payload = bytearray(1028)
        cmd_payload[0] = 0x32 + whichone
        cmd_payload[2] = col & 0xff
        cmd_payload[3] = col >> 8
        for row in range(rows):
            val = float_to_LUT_val_16b(val_list[col][row])
            cmd_payload[4 + 2*row] = val & 0xff
            cmd_payload[5 + 2*row] = val >> 8
        sendit(cmd_payload, 1028)         
        time.sleep(.01)

def float_to_LUT_val_16b(val):
    #convert an input signed float into a signed 16b value 
    fractional_width = 8
    integer_width = 8
    max_pos_val = 2**(fractional_width + integer_width - 1) - 1
    max_neg_val = 2**(fractional_width + integer_width) - 1
    #make an integer
    val = int(val*(2**fractional_width))
    #convert to signed
    if (val < 0): 
        val = 2**(integer_width + fractional_width) + val
        if val < 0 : val = max_neg_val
    else:
        if (val > max_pos_val) : val = max_pos_val
    return val
    
def set_centroid_params(time_window, EPS, min_pixels, max_pixels):
    cmd_payload = bytearray(16)
    cmd_payload[0] = 0x40
    cmd_payload[2] = time_window & 0xff
    cmd_payload[3] = time_window >> 8
    cmd_payload[4] = EPS & 0xff
    cmd_payload[5] = EPS >> 8
    cmd_payload[6] = min_pixels & 0xff
    cmd_payload[7] = min_pixels >> 8
    cmd_payload[8] = max_pixels & 0xff
    cmd_payload[9] = max_pixels >> 8   
    sendit(cmd_payload, 16)

# Start and stop a listener thread that listens to the UDP socket for data from the VCU128 board
#def packet_read_thread(q,start):
def packet_read_thread(q):
    try:
        print('Opening socket')
        processThread = threading.Thread(target=packet_listener_thread, args=(q,))
#            processThread = threading.Thread(target=packet_listener_thread, args=(q,lambda: thread_stop))
        processThread.start()
    except:
        print("Error starting listening thread")
        quit()

    


# Separate thread that looks for data coming back from the VCU128 over UDP
# If stop is True, it should exit
# Data all comes in through one socket, but there is an identifier as the first
# character that tells us whether that data is a command response, or data that comes through
# the slow control (SC) interface. Use a dictionary to determine how many bytes to expect
# from each command response
def packet_listener_thread(q):
    global get_science
    print('Listening to socket')
    global udp_data
    global cmd_response
    global thread_stop
    while True:
        if (thread_stop == 1):
            print('Exiting listener thread')
            break
        try:
            udp_data, addr = sock.recvfrom(1024)
        except socket.error as e:
            print('Nothing here')
            break
        udp_length = len(udp_data) - 1
        if (get_science & (udp_data[0]==0x77)):         # packet data indicator
            i = 1
            #print("UDP length: ", udp_length)
            while (i < udp_length):
                #RXR
                word = 0
                for j in range(8):
                    word = word<<8
                    word = word | udp_data[i + 7 - j]
                #if ((word>>60) == 0xf): print("HB " +hex(word))
                #word=int(udp_data[i:i+16],16)
                #if (i == 1):print(hex(word))
                if (word != 0xFFFFFFFF00000000):
                    #print('>packet{0}'.format(udp_data[i:i+16]))
                    #if ((word >> 55) >= 0xE0):
                        #print('>packet %x ' % (word << 1))
                    q.put(word)
                #print('>word %x q-length %d ' % (word,q.qsize()))
                #RXR
                i = i + 8
                #i = i+16
        elif (udp_data[0] == 0x55):
            #print(hex(udp_data[3]*256 +udp_data[2]) + " " , end = "")
            cmd_response = 1
        else:                           # standard readback, write or read response
            start = 0                   # point to the beginning of read values
            if (verbose == True):
                print('>raw{0}'.format(udp_data))
            while(start < udp_length):  # as long as there is more data to process
                sync = udp_data.decode('unicode_escape').find('AA',start)       # find sync byte from TPX
                if (sync == -1):
                    break
                rw = int(udp_data[sync+2:sync+6].decode('unicode_escape'),16)   # read or write
                reg = int(udp_data[sync+8:sync+12].decode('unicode_escape'),16) # register
                #print('reg %x\n' % reg)
                stat = udp_data[sync+12:sync+14]                # register status
                #print('stat %s\n' % stat)
                # figure out how many nibbles are expected for this register
                if reg in dict:
                    nibbles = dict[reg]
                elif 0x6100 <= reg <= 0x6eff or 0xE100 <= reg <= 0xEEFF:
                    nibbles = 64
                elif 0x7000 <= reg <= 0x70DF or 0xF000 <= reg <= 0xF0DF:
                    nibbles = 96
                elif 0x6000 <= reg <= 0x60DF or 0xE000 <= reg <= 0xE0DF:
                    nibbles = 1024
                else:
                    nibbles = 4
                #print('Expecting %d nibbles\n' % nibbles)
                # If this is the result of a read, we need to store the value into
                # a dictionary for use by whoever asked for the register
                if (rw == 1):
                    payload = udp_data[sync+14:sync+14+nibbles]
                    readback[reg] = [payload,nibbles,1]     # add 1 as unread status
                    start = sync+14+nibbles
                    if (verbose == True):
                        print('>Reg %x:%s %s\n' % (reg, payload, stat))
                else:
                    start = sync+14
                    if (verbose == True):
                        print('>Reg %x %s\n' % (reg, stat))
    

# Produce a single value from the queue created in the listener thread.
# A way to communicate with the listener thread, and a way to loop over the queue
def queue_generator(q, timeout):
    try:
        next_item = q.get(True, timeout)
        if next_item is not None:
            yield next_item
    except:
        pass


# Read out a file of commands, from early tests
def execute_file(fname):
    if (fname!=""):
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
                    i += 2
                    k += 1
                flen += (len(line[1:])>>1) + 13 
            elif line[0]=='W' or line[0]=='w':
                cmd_payload[flen+2] = 0
                while(i<len(line)):
                    cmd_payload[flen+k] = int(line[i:i+2],16)
                    i += 2
                    k += 1
                flen += (len(line[1:])>>1) + 13
        cmd_payload[flen+k] = 0;      # fill packet with extra 0s to ensure command fills 32 bits
        cmd_payload[flen+k+1] = 0;
        cmd_payload[flen+k+2] = 0;
        sendit(cmd_payload,flen)
    

def opensocket():
    try :
        global sock
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM) # UDP
        #sock.bind(('192.168.1.10',UDP_CMD_PORT))
        sock.bind(("",UDP_CMD_PORT))
        #sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 8192*10000)  #AST - increase UDP buffer    
        return sock
    except socket.error as msg :
        print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
        sys.exit()    

def closesocket():
    try :
        sock.shutdown(socket.SHUT_RDWR)
        sock.close()
    except socket.error as msg :
        print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
        sys.exit()    



#   sock.sendto(bytes(payload),(UDP_DEST_IP,UDP_CMD_PORT))
#    dataAddr = sock.recvfrom(2000)
#    address = dataAddr[1]
#    msg = "Message from :{}".format(address)
#    print(msg)
    time.sleep(1)

# An earlier version that isn't used anymore
def parseudp(udp_data):
    start = 0
    print('>raw{0}'.format(udp_data))
    while(start < len(udp_data)):
        sync = udp_data.decode().find('AA',start)
        if (sync == -1):
            break
        #print('sync %d\n' % sync)
        reg = int(udp_data[sync+8:sync+12].decode(),16)
        #print('reg %x\n' % reg)
        stat = udp_data[sync+12:sync+13]
        #print('stat %s\n' % stat)
        if reg in dict:
            nibbles = dict[reg]
        elif 0x6100 <= reg <= 0x6eff or 0xE100 <= reg <= 0xEEFF:
            nibbles = 64
        elif 0x7000 <= reg <= 0x70DF or 0xF000 <= reg <= 0xF0DF:
            nibbles = 96
        elif 0x6000 <= reg <= 0x60DF or 0xE000 <= reg <= 0xE0DF:
            nibbles = 1024
        else:
            nibbles = 4
        #print('Expecting %d nibbles\n' % nibbles)
        payload = udp_data[sync+14:sync+14+nibbles]
        start = sync+15+nibbles
        print('>Register %x: Status %s: Payload %s\n' % (reg, stat, payload))


# SSL version of pixel configuration

def ConfigPixels(pixelConfigBytes : bytes):
    step = 512
    EoC_counter = 0x0
    for i in range(0, len(pixelConfigBytes)//2, step):
        PixelConfig(Top=True, EoC=EoC_counter, data=np.frombuffer(pixelConfigBytes[i:i+step], dtype=np.uint8))
        EoC_counter += 1
    
    EoC_counter = 0x0
    for i in range(len(pixelConfigBytes)//2, len(pixelConfigBytes), step):
        PixelConfig(Top=False, EoC=EoC_counter, data=np.frombuffer(pixelConfigBytes[i:i+step], dtype=np.uint8))
        EoC_counter += 1


def PixelConfig(Top=True, EoC=0x0, SpGroup=0, data=np.zeros(shape=(32*16,1), dtype=np.uint8), service=0):
    if Top:
        SimpleWriteRequest(addr=0xe000 + EoC, val=data)
        #service.SimpleWrite(rpc.SimpleWriteRequest(addr=0xe000 + EoC, data=data, count=1))
    else:
        SimpleWriteRequest(addr=0x6000 + EoC, val=data)
        #service.SimpleWrite(rpc.SimpleWriteRequest(addr=0x6000 + EoC, data=data, count=1))

def Set_HK_rate(rate):
    global num_resend
    if (rate==0): 
        rate_text = "OFF"
        num_resend = 0
    else: 
        rate_text = ascii(int(rate/4))
        print("Number of resend errors ", num_resend)
    print("setting HK interval (in seconds) to " + rate_text)
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x20
    cmd_payload[1] = rate
    sendit(cmd_payload, 8)

def Set_fake_rate(rate):
    if (rate==0): rate_text = "OFF"
    else: rate_text = ascii(rate)
    print("setting fake data rate to " + rate_text)
    cmd_payload = bytearray(8)
    cmd_payload[0] = 0x10
    cmd_payload[1] = rate
    sendit(cmd_payload, 8)
