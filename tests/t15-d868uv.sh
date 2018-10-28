#!/bin/sh
set -x
dmrconfig -c ../files/gd77/gd77-empty.dat t13-gd77.conf
mv device.img t13-result.img
hd t13-result.img > t13-result.hd
