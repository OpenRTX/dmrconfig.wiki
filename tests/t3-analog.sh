#!/bin/sh
set -x
dmrconfig -c t1-result.img t3-analog.conf
mv device.img t3-result.img
hd t3-result.img > t3-result.hd
dmrconfig t3-result.img > t3-result.conf
