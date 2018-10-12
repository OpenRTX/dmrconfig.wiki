#!/bin/sh
set -x
dmrconfig -c ../files/uv380/md-uv380-empty.rdt t11-uv380.conf
mv device.img t11-result.img
hd t11-result.img > t11-result.hd
