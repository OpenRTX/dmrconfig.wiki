#!/bin/sh
set -x

dmrconfig -c ../files/gd77/gd77-empty.dat ../../dmrconfig/examples/gd77-ver311-W5NOR-Oklahoma.conf
mv device.img t14-result1.img
hd t14-result1.img > t14-result1.hd
dmrconfig t14-result1.img > t14-result1.conf
diff -u ../../dmrconfig/examples/gd77-ver311-W5NOR-Oklahoma.conf t14-result1.conf > t14-result1.diff

dmrconfig -c ../files/gd77/gd77-empty.dat ../../dmrconfig/examples/gd77-empty.conf
mv device.img t14-result2.img
hd t14-result2.img > t14-result2.hd
dmrconfig t14-result2.img > t14-result2.conf
diff -u ../../dmrconfig/examples/gd77-empty.conf t14-result2.conf > t14-result2.diff

dmrconfig -c ../files/gd77/gd77-empty.dat ../../dmrconfig/examples/gd77-factory.conf
mv device.img t14-result3.img
hd t14-result3.img > t14-result3.hd
dmrconfig t14-result3.img > t14-result3.conf
diff -u ../../dmrconfig/examples/gd77-factory.conf t14-result3.conf > t14-result3.diff
