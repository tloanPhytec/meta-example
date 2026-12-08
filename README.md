# Branch am62x-wrynose-disable-sd-hs

This branch serves as a reference for disabling SD card high-speed modes on `&sdhci1` (`mmc@fa00000`) and limiting the interface to 25 MHz legacy mode in the Linux kernel.

This was tested with `BSP-Yocto-Ampliphy-AM62x-PD26.1.0`

In order to evaluate this on your phyCORE-AM62x Development Kit:

Navigate to your BSP's sources directory:

```bash
cd $BUILDDIR/../sources
```

Clone this repo and branch:

```bash
git clone [https://github.com/tloanPhytec/meta-example.git](https://github.com/tloanPhytec/meta-example.git) -b am62x-wrynose-disable-sd-hs
```

Enable the layer in your build:

```bash
cd $BUILDDIR
bitbake-layers add-layer ../sources/meta-example
```

Rebuild your target's image with bitbake. 

## Verify on the Target

Once the new image is booted on your phyCORE-AM62x Development Kit, check the active SD card timing and clock speed:

```bash
cat /sys/kernel/debug/mmc1/ios
```

Confirm that the output reports the interface running at 25 MHz in legacy mode:

* `actual clock:` `25000000 Hz`
* `timing spec:` `0 (legacy)`
