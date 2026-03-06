#TP3X4 Housekeeping Data Logger
#v01 Aug 16, 2021
#v02: Oct 25, 2021  Added file write of ASIC values
# Nov 3, 2023: Added support for four values read from the ASIC


import time
import string
import socket
import sys
import os

#Value of the OSR register, 0xa031
OSR = 32768

hk_interval = 1

#run this under Python 3.x
if (sys.version_info < (3,0)):
	print("Must run under python 3.x")
	quit()

logfilename = "..\\TP4_hklog.csv"
UDP_HK_PORT= 5002
BYTES_IN_HK_PKT = 64
reply = bytearray(512)

def flush_rx_buf():
    dumpcount = 0    
    #How big is the UDP buffer?  This is just guesswork
    while (dumpcount<32):
        try:
            #print (dumpcount)
            dumpbytes = sock.recvfrom(2048)
            dumpcount +=1
        except:
            break    

def sendit(payload):
    sock.sendto(bytes(payload), (TARGET_IP_ADD, UDP_CMD_PORT))
    time.sleep(.001)

def ADC_to_volts(val):
    #We've truncated the bottom 16b of the value
    #So the value is a 16b signed integer
    if (val > 32767) : val = val -65536
    return 0.6 + (1.2 * val * 65536)/((OSR+1)*OSR)

print ("Quadrant Board Data Logger")

try :
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM) # UDP
    print ("Socket Created")
except socket.error as msg :
    print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
    sys.exit()    

sock.settimeout(30)
#sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF,16384)   #AST

#Should not need to bind to the port, since we're not sending a reply.  But we do.
try:
#AST    sock.bind(("", UDP_HK_PORT))
    sock.bind(("192.168.1.100", UDP_HK_PORT))
except socket.error as msg:
    print ('Bind failed. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
    sys.exit()
     
print ('Socket bind complete')

try:
    fhand = open(logfilename, 'w')
except Exception as e:
    print (e)
    #continue



print("time\t\ttemp1\ttemp2\ttemp3\ttemp4\tVbg\tVbgTemp\tVDDA\tVDDD\tASIC_temp")
while (1):
    reply = sock.recvfrom(BYTES_IN_HK_PKT)
#    reply = sock.recvfrom(8192)    #AST
    udp_length = len(reply)
    if udp_length >0:
        now =time.ctime().split(" ")[3]
        fhand.write(now + ',')
        print(now + "\t", end = "")
        #print ("Bytes Received =" + str(len(reply[0])))
        bytesback = reply[0]
        #print(bytesback)
        #for n in range(8):
            #print (int(bytesback[n]))
        val_array=[]
        #there are 4 temperature values.  We'll display these as degC values
        for n in range(4):
            val_array.append((int(bytesback[2*n]) + ((int(bytesback[2*n+1]))/256)))
        #And four values read from the ASIC. We'll display these as voltages
        for n in range(4,8):
            val_16b = (256*int(bytesback[2*n])) + (int(bytesback[2*n+1]))
            #print(val_16b, ADC_to_volts(val_16b))
            val_array.append(ADC_to_volts((256*int(bytesback[2*n]) + (int(bytesback[2*n+1])))))
        #Append the calculated temperature
        val_array.append((val_array[5] - val_array[4])*(-529.6) + 330.7)
        #Write the values to file
        for n in range(9):
            fhand.write('{:2.5f},'.format(val_array[n]))
            print ('{:2.3f}\t'.format(val_array[n]), end='')
        print ("")

        fhand.write('\n')
    
    


