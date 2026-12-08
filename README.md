# meta-example Branch 8mp-scarthgap-eth0eth1-FIX

[![Platforms](https://img.shields.io/badge/Platform-phyCORE--i.MX8M_Plus-teal)](https://phytec.com/products/phycore-imx8m-plus)

By default, the ethernet interface labeled Ethernet0 comes up as eth1 by the kernel, and the ethernet interface labeled Ethernet1 comes up as eth0 on the phyCORE-i.MX8M Plus Development Kit running BSP-Yocto-NXP-i.MX8MP-PD24.1.0. This meta layer fixes that so the software and hardware agree. (Some context: this issue is the result of the probe order by the kernel when initializing 30bf0000.ethernet and 30be0000.ethernet).

This was tested with **BSP-Yocto-NXP-i.MX8MP-PD24.1.0**

## BSP Integration

Navigate to your BSP's sources directory:

```sh
cd $BUILDDIR/../sources
```

Clone this repo and branch, and it's dependency meta-layer:

```sh
git clone https://github.com/tloanPhytec/meta-example.git -b 8mp-scarthgap-eth0eth1-FIX
```

Add the layer to the PHYTEC BSP:

```sh
cd $BUILDDIR
bitbake-layers add-layer $BUILDDIR/../sources/meta-example
```
Rebuild your target image:

```sh
DISTRO=ampliphy-vendor-xwayland MACHINE=phyboard-pollux-imx8mp-3 bitbake phytec-qt6demo-image
```

Use the resulting image to boot your phyBOARD-Pollux.

## Service Verification on the target

Connect a network cable to the Ethernet0 or Ethernet1 RJ45 jacks on the carrier board.

Use the following command to confirm which network interface goes up in software:

```sh
ip addr
```
