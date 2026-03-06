import time
import string
import socket
import sys
import os

UDP_SCI_PORT = 5001

try :
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM) # UDP
    print ("Socket Created")
except socket.error as msg :
    print ('Failed to create socket. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
    sys.exit()    
sock.settimeout(10)
#Need to "bind" socket to the 100G port 
try:
    sock.bind(("", UDP_SCI_PORT))
except socket.error as msg:
    print ('Bind failed. Error Code : ' + str(msg[0]) + ' Message ' + msg[1])
    sys.exit()
     
print ('Socket bind complete')

last = 0
while(1):
    reply = sock.recvfrom(24)
    bytesback = reply[0]
    pktno = bytesback[3]*256 +bytesback[2]
    if (pktno != last+1): print(pktno)
    last = pktno
