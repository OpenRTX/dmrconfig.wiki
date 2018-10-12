#!/bin/sh
set -x
dmrconfig -c ../files/uv380/md-uv380-empty.rdt t1-id.conf
mv device.img t1-result.img
hd t1-result.img > t1-result.hd
