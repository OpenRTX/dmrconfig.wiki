#!/bin/sh
set -x
dmrconfig -c t1-result.img t7-grouplists.conf
mv device.img t7-result.img
hd t7-result.img > t7-result.hd
dmrconfig t7-result.img > t7-result.conf
