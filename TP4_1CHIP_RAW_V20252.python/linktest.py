#linktest.py
import os
import sys
import socket
import time
#Send to hard-coded VCU128 address
UDP_DEST_IP = "192.168.1.10"
#VCU128 expects commands on this port
UDP_CMD_PORT= 5001
sleep_time = .01


#payload is a bytearray of the desired length
def sendit(payload):
    sock.sendto(bytes(payload), (UDP_DEST_IP, UDP_CMD_PORT))
    time.sleep(sleep_time)
    

try :
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM) # UDP
    sock.bind(("", UDP_CMD_PORT))
    print ("Socket Created")
except socket.error as msg :
    print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
    sys.exit()    
sock.settimeout(0.5)
serno = 0
pkt_length = 128

while(True):
    byte_list = bytearray(pkt_length)
    for n in range(pkt_length): byte_list[n] = 0
    byte_list[0] = serno
    serno = (serno + 1) & 0xff
    sendit(byte_list)
