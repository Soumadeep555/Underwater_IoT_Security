# -*- coding: utf-8 -*-
"""
Created on Thu Oct 27 15:38:33 2022

@author: SOAS RG
"""

import socket
import sys
from time import sleep
import random
from struct import pack

import socket
import tqdm
import os
import argparse
import openpyxl

# Create a UDP socket
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

host, port = '143.167.99.226', 65000
server_address = (host, port)

# Generate some random start values
#x, y, z = random.random(), random.random(), random.random()

# load excel with its path
wrkbk = openpyxl.load_workbook('C:/Users/SOAS RG/Documents/NetSim/Workspaces/UWASN/Code/Python_Scripts/Raspberry_Pi/UWASN_DATA.xlsx')
  
sh = wrkbk.active

first_row = [] # The row where we stock the name of the column
for col in range(1, sh.max_column+1):
    first_row.append(sh.cell(row=1, column=col).value)

for row in range(2, sh.max_row+1):
    data =[]
    elm = {}
    for col in range(1, sh.max_column+1):
        elm[first_row[col-1]]=sh.cell(row=row,column=col).value
    data.append(elm)
    #print(data)
    message = bytes(str(data), 'utf-8')
    #message = str(data).encode()
    print(message)
    sock.sendto(message, server_address)
    sleep(1)    
    
    
# iterate through excel and display data
#for row in sh.iter_rows(min_row=1, min_col=1, max_row=sh.max_row, max_col=sh.max_column):
#    for cell in row:
#        for i in range(sh.max_row):
#            Packet_Status_Cat = sh.cell(i,1).value
            #print(Packet_Status_Cat)
            # Send a few messages
            #for i in range(10):
            
                # Pack three 32-bit floats into message and send
                #message = pack('3f', x, y, z)
            #print(filename, end=" ") 
#            message = bytes(str(Packet_Status_Cat), 'utf-8')
#            sock.sendto(message, server_address)
#    sleep(1)
            #x += 1
            #y += 1
            #z += 1
    #print()