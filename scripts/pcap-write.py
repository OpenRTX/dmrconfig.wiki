#!/usr/bin/env python2
#
# Decode pcap trace file of USB session for RD-5R CPS.
#
import sys, subprocess, json

if len(sys.argv) < 2:
    print 'Usage:', sys.argv[0], 'source.pcap'
    exit(1)

cmd = "tshark -r %s -x -P -T json" % sys.argv[1]
p = subprocess.Popen(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
#output = p.stdout.readlines()
#print output

packets = json.load(p.stdout)
#print packets

for p in packets:
    layers = p["_source"]["layers"]
    src = layers["usb"]["usb.src"]

    if src == "1.6.0":
        # Request from host
        if "usb.control.Response_raw" not in layers:
            continue
        data = bytearray.fromhex(layers["usb.control.Response_raw"][0]).decode(encoding="Latin1")
        len = ord(data[2])
        data = data[:4+len]
        hex = ':'.join(x.encode('hex') for x in data.encode('Latin1'))
        print "Send", hex

    if src == "1.6.1":
        # Reply from device
        if "usb.capdata_raw" not in layers:
            continue
        data = bytearray.fromhex(layers["usb.capdata_raw"][0]).decode(encoding="Latin1")
        len = ord(data[2])
        data = data[:4+len]
        hex = ':'.join(x.encode('hex') for x in data.encode('Latin1'))
        print "Recv", hex
        print
