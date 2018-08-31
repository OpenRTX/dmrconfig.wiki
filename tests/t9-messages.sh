#!/bin/sh
set -x
dmrconfig -c t1-result.img t9-messages.conf
mv device.img t9-result.img
hd t9-result.img > t9-result.hd
dmrconfig t9-result.img > t9-result.conf
