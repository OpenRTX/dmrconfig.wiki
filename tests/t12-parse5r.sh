#!/bin/sh
set -x

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-baden-wuertemburg-codeplug-v3.conf
mv device.img t12-result1.img
hd t12-result1.img > t12-result1.hd
dmrconfig t12-result1.img > t12-result1.conf
diff -u ../../dmrconfig/examples/rd5r-baden-wuertemburg-codeplug-v3.conf t12-result1.conf > t12-result1.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-bayern-codeplug-v3.conf
mv device.img t12-result2.img
hd t12-result2.img > t12-result2.hd
dmrconfig t12-result2.img > t12-result2.conf
diff -u ../../dmrconfig/examples/rd5r-bayern-codeplug-v3.conf t12-result2.conf > t12-result2.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-empty.conf
mv device.img t12-result3.img
hd t12-result3.img > t12-result3.hd
dmrconfig t12-result3.img > t12-result3.conf
diff -u ../../dmrconfig/examples/rd5r-empty.conf t12-result3.conf > t12-result3.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-factory.conf
mv device.img t12-result4.img
hd t12-result4.img > t12-result4.hd
dmrconfig t12-result4.img > t12-result4.conf
diff -u ../../dmrconfig/examples/rd5r-factory.conf t12-result4.conf > t12-result4.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-s-yorks-codeplug-v3.conf
mv device.img t12-result5.img
hd t12-result5.img > t12-result5.hd
dmrconfig t12-result5.img > t12-result5.conf
diff -u ../../dmrconfig/examples/rd5r-s-yorks-codeplug-v3.conf t12-result5.conf > t12-result5.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-v21x-Charlotte-NC.conf
mv device.img t12-result6.img
hd t12-result6.img > t12-result6.hd
dmrconfig t12-result6.img > t12-result6.conf
diff -u ../../dmrconfig/examples/rd5r-v21x-Charlotte-NC.conf t12-result6.conf > t12-result6.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-v21x-Ft-Launderdale-FL.conf
mv device.img t12-result7.img
hd t12-result7.img > t12-result7.hd
dmrconfig t12-result7.img > t12-result7.conf
diff -u ../../dmrconfig/examples/rd5r-v21x-Ft-Launderdale-FL.conf t12-result7.conf > t12-result7.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-v21x-Los-Angeles-CA.conf
mv device.img t12-result8.img
hd t12-result8.img > t12-result8.hd
dmrconfig t12-result8.img > t12-result8.conf
diff -u ../../dmrconfig/examples/rd5r-v21x-Los-Angeles-CA.conf t12-result8.conf > t12-result8.diff

dmrconfig -c ../files/rd5r/rd5r-empty.dat ../../dmrconfig/examples/rd5r-v21x-Tampa-FL.conf
mv device.img t12-result9.img
hd t12-result9.img > t12-result9.hd
dmrconfig t12-result9.img > t12-result9.conf
diff -u ../../dmrconfig/examples/rd5r-v21x-Tampa-FL.conf t12-result9.conf > t12-result9.diff
