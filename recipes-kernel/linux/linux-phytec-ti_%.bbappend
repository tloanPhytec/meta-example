FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:phyboard-lyra-am62xx-3 = " \
    file://0001-arm64-dts-ti-phyboard-lyra-disable-SD-high-speed-on-.patch \
"
