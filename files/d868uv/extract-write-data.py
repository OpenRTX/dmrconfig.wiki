#!/usr/bin/python
# -*- coding: utf-8 -*-
#
# Extract data from D868UV protocol trace file.
#
import sys, string, struct

if len(sys.argv) != 2:
    print "Usage:"
    print "    extract-data.py usbmon.trace"
    sys.exit(1)

def hex(data):
    return ''.join(["%02x-" % ord(x) for x in data]).strip()[:-1]

def text(data):
    #return ''.join([x if x in string.printable else '.' for x in data])
    return ''.join([x if ord(x) in range(0x20, 0x7f) else '.' for x in data])

image = {}

#
# Read and process the input file.
#
last_command = ""
for line in open(sys.argv[1]).readlines():
    word = line.split()
    if len(word) <= 0:
        continue

    if word[1:3] == ["-->0", "ctrl"]:
        # Control packet, ignore.
        continue

    if word[1:3] == ["<--2", "intr"]:
        # Interrupt notification, ignore.
        continue

    if word[1:] == ["-->3", "bulk", "7:", "5052", "4f47", "5241", "4d"]:
        # Initialize connection.
        last_command = "init_start"
        continue

    if word[1:] == ["-->3", "bulk", "1:", "02"]:
        # Acknowledge connection.
        last_command = "init_done"
        continue

    if word[1:] == ["-->3", "bulk", "3:", "454e", "44"]:
        # Terminate connection.
        last_command = "finish"
        continue

    if word[1:4] == ["-->3", "bulk", "6:"] and word[4][:2] == "52":
        # Send Read command.
        last_command = "read"
        continue

    if word[1:4] == ["-->3", "bulk", "24:"] and word[4][:2] == "57":
        # Send Read command.
        last_command = "write"

        # Process data.
        # Expected format:
        # 24: 5700 8000 0010 4355 2500 0001 0000 1c00  1515 1300 1300 ba06
        data = bytearray.fromhex(''.join(word[4:])).decode(encoding="Latin1").encode("Latin1")
        #print "Data:", word[4:]
        #print "     ", repr(data)

        if data[0] != 'W':
            print "Bad data reply:", word[3:]
            continue
        if data[5] != '\x10':
            print "Wrong data length:", word[3:]
            continue
        if data[23] != '\x06':
            print "Wrong data ack:", word[3:]
            continue

        (addr,) = struct.unpack('>I', data[1:5]) #.encode("Latin1"))
        #print "%08x:" % addr, hex(data[6:22])

        image[addr] = data[6:22]
        continue

    if word[1:] == ["<--1", "bulk", "1:", "06"] and last_command == "write":
        # Acknowledge write done.
        continue

    #print word[1:3]
    if word[1:3] == ["<--1", "bulk"]:
        if len(word) <= 3:
            # No data.
            continue

        if last_command == "init_start":
            # Initialize connection.
            if word[3:] != ["3:", "5158", "06"]:
                print "Unrecognized init reply:", word[3:]
            continue

        if last_command == "init_done":
            # Acknowledge connection.
            # Expected reply: 4944 3836 3855 5645 0056 3130 3200 0006
            if word[3] != "16:":
                print "Unrecognized init done reply:", word[3:]
                continue
            data = bytearray.fromhex(''.join(word[4:])).decode(encoding="Latin1")
            print "Device:", repr(data)
            continue

        if last_command == "finish":
            # Terminate connection.
            if word[3:] != ["1:", "06"]:
                print "Unrecognized finish reply:", word[3:]
            continue

        if last_command == "read":
            # Receive data.
            # Expected format:
            # 24: 5702 6400 0010 feff ffff ffff ffff ffff ffff ffff ffff 6506
            if word[3] != "24:":
                print "Unrecognized data length:", word[3:]
                continue

            data = bytearray.fromhex(''.join(word[4:])).decode(encoding="Latin1").encode("Latin1")
            #print "Data:", word[4:]
            #print "     ", repr(data)

            if data[0] != 'W':
                print "Bad data reply:", word[3:]
                continue
            if data[5] != '\x10':
                print "Wrong data length:", word[3:]
                continue
            if data[23] != '\x06':
                print "Wrong data ack:", word[3:]
                continue

            (addr,) = struct.unpack('>I', data[1:5]) #.encode("Latin1"))
            #print "%08x:" % addr, hex(data[6:22])

            #image[addr] = data[6:22]
            continue

        print "Unknown data:", line.strip()
        continue

    print "Unknown line:", line.strip()

#print image

for addr in sorted(image.iterkeys()):
    data = image[addr]
    print "%08x:" % addr, hex(data), text(data)
