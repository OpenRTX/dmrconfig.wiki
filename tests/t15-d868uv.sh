#!/bin/sh
set -x
dmrconfig -c ../files/d868uv/d868uv-empty.img t15-d868uv.conf
mv device.img t15-result.img
hd t15-result.img > t15-result.hd
