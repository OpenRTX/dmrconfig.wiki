#!/bin/sh
set -x

dmrconfig -c ../files/uv380/md2017-empty.rdt ../../dmrconfig/examples/md2017-7-23-2017.conf
mv device.img t8-result1.img
hd t8-result1.img > t8-result1.hd
dmrconfig t8-result1.img > t8-result1.conf
diff -u ../../dmrconfig/examples/md2017-7-23-2017.conf t8-result1.conf > t8-result1.diff

dmrconfig -c ../files/uv380/md2017-empty.rdt ../../dmrconfig/examples/md2017-DualHotspot-PNW-2017-07-19.conf
mv device.img t8-result2.img
hd t8-result2.img > t8-result2.hd
dmrconfig t8-result2.img > t8-result2.conf
diff -u ../../dmrconfig/examples/md2017-DualHotspot-PNW-2017-07-19.conf t8-result2.conf > t8-result2.diff

dmrconfig -c ../files/md380/md380-empty.rdt ../../dmrconfig/examples/md380-baynet-full-codeplug-rev1.conf
mv device.img t8-result3.img
hd t8-result3.img > t8-result3.hd
dmrconfig t8-result3.img > t8-result3.conf
diff -u ../../dmrconfig/examples/md380-baynet-full-codeplug-rev1.conf t8-result3.conf > t8-result3.diff

dmrconfig -c ../files/md380/md380-empty.rdt ../../dmrconfig/examples/md380-generic-norcal-uhf-20161103b.conf
mv device.img t8-result4.img
hd t8-result4.img > t8-result4.hd
dmrconfig t8-result4.img > t8-result4.conf
diff -u ../../dmrconfig/examples/md380-generic-norcal-uhf-20161103b.conf t8-result4.conf > t8-result4.diff

dmrconfig -c ../files/md380/md380-empty.rdt ../../dmrconfig/examples/md380-norcal-brandmeister.conf
mv device.img t8-result5.img
hd t8-result5.img > t8-result5.hd
dmrconfig t8-result5.img > t8-result5.conf
diff -u ../../dmrconfig/examples/md380-norcal-brandmeister.conf t8-result5.conf > t8-result5.diff

dmrconfig -c ../files/uv380/md-uv380-empty.rdt ../../dmrconfig/examples/md-uv380_bm_2018-08-07.conf
mv device.img t8-result6.img
hd t8-result6.img > t8-result6.hd
dmrconfig t8-result6.img > t8-result6.conf
diff -u ../../dmrconfig/examples/md-uv380_bm_2018-08-07.conf t8-result6.conf > t8-result6.diff

dmrconfig -c ../files/uv380/md-uv380-empty.rdt ../../dmrconfig/examples/md-uv380-empty.conf
mv device.img t8-result7.img
hd t8-result7.img > t8-result7.hd
dmrconfig t8-result7.img > t8-result7.conf
diff -u ../../dmrconfig/examples/md-uv380-empty.conf t8-result7.conf > t8-result7.diff

dmrconfig -c ../files/uv380/md-uv380-empty.rdt ../../dmrconfig/examples/md-uv380-factory.conf
mv device.img t8-result8.img
hd t8-result8.img > t8-result8.hd
dmrconfig t8-result8.img > t8-result8.conf
diff -u ../../dmrconfig/examples/md-uv380-factory.conf t8-result8.conf > t8-result8.diff
