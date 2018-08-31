#!/bin/sh
set -x
dmrconfig -c t1-result.img t2-digital.conf
mv device.img t2-result.img
hd t2-result.img > t2-result.hd
dmrconfig t2-result.img > t2-result.conf
