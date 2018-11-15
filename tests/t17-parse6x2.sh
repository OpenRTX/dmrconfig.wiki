#!/bin/sh
set -x

dmrconfig -c ../files/d868uv/dmr6x2-factory.img ../../dmrconfig/examples/dmr6x2-rmham-2018-10-20.conf
mv device.img t17-result1.img
hd t17-result1.img > t17-result1.hd
dmrconfig t17-result1.img > t17-result1.conf
diff -u ../../dmrconfig/examples/dmr6x2-rmham-2018-10-20.conf t17-result1.conf > t17-result1.diff

dmrconfig -c ../files/d868uv/dmr6x2-factory.img ../../dmrconfig/examples/dmr6x2-factory.conf
mv device.img t17-result2.img
hd t17-result2.img > t17-result2.hd
dmrconfig t17-result2.img > t17-result2.conf
diff -u ../../dmrconfig/examples/dmr6x2-factory.conf t17-result2.conf > t17-result2.diff
