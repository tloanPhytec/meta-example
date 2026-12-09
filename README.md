# meta-example Branch am62-wrynose-exposeMAC

[![Platforms](https://img.shields.io/badge/Platform-phyCORE--AM62x-teal)](https://phytec.com/products/phycore-am62x)

If you've disabled the network interfaces and would still benefit from a Serial Number or unique identifier for your SOM in software, this meta layer reference serves to expose the eth0 MAC ID (which is burned to efuses) to Linux userspace such that you can easily read it without using development tools such as `devmem2` or `ip addr`. This is accomplished by modifying the bootloader to read the MAC from the efuses and then handing the MAC to the Linux device tree at boot time. 

This was tested with **BSP-Yocto-Ampliphy-AM62x-PD26.1.0**

## BSP Integration

Navigate to your BSP's sources directory:

```sh
cd $BUILDDIR/../sources
```

Clone this repo and branch:

```sh
git clone https://github.com/tloanPhytec/meta-example.git -b am62-wrynose-exposeMAC
```

Add the layer to the PHYTEC BSP:

```sh
cd $BUILDDIR
bitbake-layers add-layer $BUILDDIR/../sources/meta-example
```
Rebuild your target image:

```sh
DISTRO=ampliphy MACHINE=phyboard-lyra-am62xx-3 bitbake phytec-qt6demo-image
```

Use the resulting image to boot your phyBOARD-Lyra

## Service Verification on the target

Use the following command in Linux userspace to confirm the MAC ID burned to efuses (which is normally used for eth0):

```sh
hexdump -C /proc/device-tree/chosen/phytec,efuse-mac-address
```

Example output:

```sh
root@phyboard-lyra-am62xx-3:~# hexdump -C /proc/device-tree/chosen/phytec,efuse-mac-address
00000000  28 b5 e8 e2 59 da                                 |(...Y.|
00000006
root@phyboard-lyra-am62xx-3:~# ip addr                                                      # <= 'ip addr' output provided for comparison
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute
       valid_lft forever preferred_lft forever
2: end0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc mq state DOWN group default qlen 1000
    link/ether 28:b5:e8:e2:59:da brd ff:ff:ff:ff:ff:ff                                      # <= matches here
3: end1: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc mq state DOWN group default qlen 1000
    link/ether 9a:c6:90:fd:b7:e9 brd ff:ff:ff:ff:ff:ff
4: main_mcan0: <NOARP,UP,LOWER_UP,ECHO> mtu 72 qdisc pfifo_fast state UP group default qlen 10
    link/can
```
