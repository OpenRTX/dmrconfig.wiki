#!/usr/bin/env python2

print "Radio ID,CallSign,Name,Nickname,City,State/Prov,Country"

for i in range(1024):
    id = 0x5ad001 + i
    print "%d,%06X,Name%d" % (id, id, i+1)
