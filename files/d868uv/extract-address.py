#!/usr/bin/python
# -*- coding: utf-8 -*-
#
# Extract addresses from D868UV protocol hexdump.
#
import sys, string, struct

if len(sys.argv) != 2:
    print "Usage:"
    print "    extract-address.py file.hexdump"
    sys.exit(1)

def hex(data):
    return ''.join(["%02x-" % ord(x) for x in data]).strip()[:-1]

def text(data):
    #return ''.join([x if x in string.printable else '.' for x in data])
    return ''.join([x if ord(x) in range(0x20, 0x7f) else '.' for x in data])

#
# Read and process the input file.
#
last = -1
dots_printed = 0
for line in open(sys.argv[1]).readlines():
    word = line.split()
    if len(word) <= 0:
        continue

    if len(word[0]) != 9 or word[0][-1:] != ':':
        continue

    addr = int(word[0][:-1], 16)

    if last >= 0 and addr == last + 0x10:
        # Skip this address
        if not dots_printed:
            print "     ..."
            dots_printed = 1
    else:
        if dots_printed:
            print "%08x" % (last + 0xf)
        print
        print "%08x" % addr
        dots_printed = 0

    last = addr
