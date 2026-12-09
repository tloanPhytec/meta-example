FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:phyboard-lyra-am62xx-3 = " \
    file://0001-lyra-expose-AM62x-MAC-address-to-linux-userspace.patch \
"
