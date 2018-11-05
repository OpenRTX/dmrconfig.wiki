#!/bin/sh
set -x

dmrconfig -c ../files/d868uv/d868uv-empty.img ../../dmrconfig/examples/d868uv-rmham-2018-10-20.conf
mv device.img t16-result1.img
hd t16-result1.img > t16-result1.hd
dmrconfig t16-result1.img > t16-result1.conf
diff -u ../../dmrconfig/examples/d868uv-rmham-2018-10-20.conf t16-result1.conf > t16-result1.diff

dmrconfig -c ../files/d868uv/d868uv-empty.img ../../dmrconfig/examples/d868uv-empty.conf
mv device.img t16-result2.img
hd t16-result2.img > t16-result2.hd
dmrconfig t16-result2.img > t16-result2.conf
diff -u ../../dmrconfig/examples/d868uv-empty.conf t16-result2.conf > t16-result2.diff

dmrconfig -c ../files/d868uv/d868uv-empty.img ../../dmrconfig/examples/d868uv-norcal-ka7qqv-2017-11-04.conf
mv device.img t16-result3.img
hd t16-result3.img > t16-result3.hd
dmrconfig t16-result3.img > t16-result3.conf
diff -u ../../dmrconfig/examples/d868uv-norcal-ka7qqv-2017-11-04.conf t16-result3.conf > t16-result3.diff
