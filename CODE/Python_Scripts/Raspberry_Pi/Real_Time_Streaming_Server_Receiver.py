# -*- coding: utf-8 -*-
"""
Created on Thu Oct 27 11:32:27 2022

@author: SOAS RG
"""

# -*- coding: utf-8 -*-
"""
Created on Thu Oct 27 11:28:10 2022

@author: SOAS RG
"""

import socket
import sys
import struct
from struct import unpack
import ast
import pandas as pd
import numpy as np
import joblib
import warnings
warnings.filterwarnings('ignore')

# Create a UDP socket
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

# Bind the socket to the port
host, port = '0.0.0.0', 65000
server_address = (host, port)

print(f'Starting UDP server on {host} port {port}')
sock.bind(server_address)

while True:
    # Wait for message
    message, address = sock.recvfrom(4096)

    print(f'Received {len(message)} bytes:')
    #x, y, z = unpack('3f', message)
    #print(f'X: {x}, Y: {y}, Z: {z}')
    #print(f'Message:',message)
    
    #Decode/Unpack the message
    data = ast.literal_eval(message.decode('utf-8'))
    X_Test = []
    for i in data:
        X_Test = [i]
        X_Test = pd.DataFrame(X_Test)
        print('Message:',X_Test)
        
        
        #Load the pretrained model
        anomaly_detector_model = joblib.load('/home/sdas5/Desktop/UWASN/PreTrained_Anomaly_Detection_Model.joblib')
        y_pred_ocsvm = anomaly_detector_model.predict(X_Test)
        y_pred_ocsvm1 = np.where(y_pred_ocsvm == -1, 1, 0)
        print('Prediction Result: ',y_pred_ocsvm1)
        print('-----------------------------------------------------------------------')


