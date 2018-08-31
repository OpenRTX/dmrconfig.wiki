#!/bin/sh
set -x
dmrconfig -c t1-result.img t6-contacts.conf
mv device.img t6-result.img
hd t6-result.img > t6-result.hd
dmrconfig t6-result.img > t6-result.conf
