#!/bin/sh
set -x
dmrconfig -c t1-result.img t5-zones.conf
mv device.img t5-result.img
hd t5-result.img > t5-result.hd
dmrconfig t5-result.img > t5-result.conf
