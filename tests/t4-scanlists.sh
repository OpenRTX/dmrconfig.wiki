#!/bin/sh
set -x
dmrconfig -c t1-result.img t4-scanlists.conf
mv device.img t4-result.img
hd t4-result.img > t4-result.hd
dmrconfig t4-result.img > t4-result.conf
