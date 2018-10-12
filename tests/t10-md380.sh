#!/bin/sh
set -x
dmrconfig -c ../files/md380/md380-empty.rdt t10-md380.conf
mv device.img t10-result.img
hd t10-result.img > t10-result.hd
