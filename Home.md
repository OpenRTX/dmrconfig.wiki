DMRconfig is a command line utility for programming digital radios. It runs under Windows, Linux or Mac OS.

Supported radios:

 * [TYT MD-380](http://www.tyt888.com/?mod=product_show&id=78), [Retevis RT3](http://www.retevis.com/dmr-radio-rt3-uhf-1000ch-digital-two-way-radio-walkie-talkie), [RT8](http://www.retevis.com/ip67-waterproof-dustproof-dmr-gps-digital-radio)
 * [TYT MD-390](http://www.tyt888.com/?mod=product_show&id=77)
 * [TYT MD-2017](http://www.tyt888.com/?mod=product_show&id=110), [Retevis RT82](http://www.retevis.com/rt82-144-430mhz-dmr-dual-band-radio)
 * [TYT MD-UV380](http://www.tyt888.com/?mod=product_show&id=127)
 * [TYT MD-UV390](http://www.tyt888.com/?mod=product_show&id=129), [Retevis RT3S](https://www.retevis.com/rt3s-gps-dual-band-uhf-vhf-dmr-digital-radio)
 * [TYT MD-9600](http://www.tyt888.com/?mod=product_show&id=108)
 * [Baofeng DM-1701](https://baofengradio.ca/products/baofeng-dm-1701-premium-digital-dmr-tier-2-ii-dual-band-vhf-uhf-amateur-ham-radio), [Retevis RT84](https://www.retevis.com/rt84)
 * [Baofeng RD-5R](https://www.radioddity.com/products/radioddity-x-baofeng-rd-5r-dmr-ham-amateur-two-way-radio), TD-5R (not DM-5R!)
 * [Radioddity GD-77](https://www.radioddity.com/collections/digital-radioddity-gd-77/products/radioddity-gd-77-dmr-two-way-radio)
 * [Anytone AT-D868UV](http://www.miklor.com/COM/Review_D868.php)
 * [Anytone AT-D878UV](https://radioaficion.com/news/anytone-at-d878uv/)
 * [BTECH DMR-6x2](https://baofengtech.com/dmr-6x2)
 * [Zastone D900](http://www.zastone.com/product/showproduct.php?id=149&lang=en)
 * [Zastone DP880](http://www.zastone.com/product/showproduct.php?id=152&lang=en)
 * [Radtel RT-27D](http://www.miklor.com/COM/Review_RT27D.php)

## Releases
Release package contains binaries for Windows, Linux and Mac OS.

 * [Release 1.1](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/releases/dmrconfig-1.1.zip): Added support for Anytone AT-D878UV and TYT MD-390.
 * [Release 1.0](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/releases/dmrconfig-1.0.zip): Added support for Anytone AT-D868UV, BTECH DMR-6x2 and Baofeng DM-1701. Fixed wrong squelch level for GD-77.
 * [Release 0.9](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/releases/dmrconfig-0.9.zip): Added support for Radioddity GD-77.
 * [Release 0.8](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/releases/dmrconfig-0.8.zip): Added support for Baofeng RD-5R.

## Usage

Read codeplug from the radio and save it to file 'device.img',
and also save text configuration to 'device.conf':

    dmrconfig -r

Write codeplug to the radio:

    dmrconfig -w file.img

Show configuration from the codeplug file:

    dmrconfig file.img

Configure the radio from text file.
Previous codeplug is saved to 'backup.img':

    dmrconfig -c file.conf

Apply configuration from text file to the codeplug file:

    dmrconfig -c file.img file.conf

Update database of contacts from CSV file:

    dmrconfig -u file.csv

Add -t option to trace the USB protocol.

## Permissions

On Linux, a permission to access USB device is required.
It's possible to run dmrconfig as root, like "sudo dmrconfig",
but it's safer to enable access for users. Create a file
[/etc/udev/rules.d/99-dmr.rules](https://github.com/sergev/dmrconfig/blob/master/99-dmr.rules)
with the following contents:

    # TYT MD-UV380
    SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", MODE="666"

    # Baofeng RD-5R, TD-5R
    SUBSYSTEM=="usb", ATTRS{idVendor}=="15a2", ATTRS{idProduct}=="0073", MODE="666"

    # Anytone AT-D868UV: ignore this device in Modem Manager
    ATTRS{idVendor}=="28e9" ATTRS{idProduct}=="018a", ENV{ID_MM_DEVICE_IGNORE}="1"

To activate it, run:

    sudo udevadm control --reload-rules

Then re-attach the USB cable to the radio.

## Tutorials

The utility performs three major functions:

 * [Howto-Read-Codeplug](Howto-Read-Codeplug): read codeplug from the radio and save it to a binary file 'device.img'. Also save a text script to 'device.conf'.
 * [Howto-Write-Codeplug](Howto-Write-Codeplug): write a binary codeplug to the radio.
 * [Howto-Configure-Radio](Howto-Configure-Radio): configure the radio from a text script.

Three additional functions:

 * [Howto-Extract-Configuration](Howto-Extract-Configuration): decompile a binary codeplug into a text script.
 * [Howto-Configure-Codeplug](Howto-Configure-Codeplug): apply a text script to a binary codeplug file.
 * [Howto-Update-Callsign-Database](Howto-Update-Callsign-Database): update the radio's database of ham callsigns from a CSV file.

## Configuration Examples

 * [rd5r-south-bay-area.conf](https://github.com/sergev/dmrconfig/blob/master/examples/rd5r-south-bay-area.conf), [uv380-south-bay-area.conf](https://github.com/sergev/dmrconfig/blob/master/examples/uv380-south-bay-area.conf) - configurations for San Francisco Bay Area by KK6ABQ.
 * [gd77-ver311-W5NOR-Oklahoma.conf](https://github.com/sergev/dmrconfig/blob/master/examples/gd77-ver311-W5NOR-Oklahoma.conf) - configuration for Oklahoma [by W5NOR](https://w5nor.org/codeplugs/).
 * [d868uv-norcal-ka7qqv-2017-11-04.conf](https://github.com/sergev/dmrconfig/blob/master/examples/d868uv-norcal-ka7qqv-2017-11-04.conf) - configuration for Northern California [NorCal BrandMeister Network](https://norcal-brandmeister.org/network/code-plugs/) by KA7QQV.
 * [d868uv-rmham-2018-10-20.conf](https://github.com/sergev/dmrconfig/blob/master/examples/d868uv-rmham-2018-10-20.conf), [dmr6x2-rmham-2018-10-20.conf](https://github.com/sergev/dmrconfig/blob/master/examples/dmr6x2-rmham-2018-10-20.conf) - configurations for Colorado [RMHam](https://www.rmham.org/wordpress/sample-codeplugs/) by K0NGA.
 * [md380-norcal-brandmeister.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md380-norcal-brandmeister.conf) - configuration for Northern California [NorCal BrandMeister Network](https://norcal-brandmeister.org/network/code-plugs/) by W6AWD.
 * [md380-generic-norcal-uhf-20161103b.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md380-generic-norcal-uhf-20161103b.conf) - another [NorCal](https://norcal-brandmeister.org/network/code-plugs/) configuration by AE6TT.
 * [md380-baynet-full-codeplug-rev1.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md380-baynet-full-codeplug-rev1.conf) - [Bay-Net](http://www.bay-net.org/ww6bay_dmr.html) configuration.
 * [md2017-7-23-2017.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md2017-7-23-2017.conf) - configuration for Central Valley in California from [DMRTexas.net](https://dmrtexas.net/california-021318/).
 * [md2017-DualHotspot-PNW-2017-07-19.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md2017-DualHotspot-PNW-2017-07-19.conf) - configuration by [N7EKB](https://n7ekb.net/tytera.php).
 * [md-uv380_bm_2018-08-07.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md-uv380_bm_2018-08-07.conf) - configuration for Denmark by [OZ3ZU](http://www.ydingrepeater.dk/brandmeister/code-plugs/).
 * [md-uv380-factory.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md-uv380-factory.conf) - configuration of my MD-UV380, as it came from factory.
 * [md-uv380-empty.conf](https://github.com/sergev/dmrconfig/blob/master/examples/md-uv380-empty.conf) - empty configuration, created by official TYT CPS software (command File/New).

## Sources

Sources are distributed freely under the terms of Apache 2.0 license.
You can download the sources vith GIT:

    git clone https://github.com/sergev/dmrconfig

To build on Linux or Mac OS X, use:

    make
    make install
