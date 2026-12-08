FILESEXTRAPATHS:prepend:phyboard-pollux-imx8mp-3 := "${THISDIR}/files:"

SRC_URI:append:phyboard-pollux-imx8mp-3 = " file://pollux-ethernet-names.service"

SYSTEMD_SERVICE:${PN}:append:phyboard-pollux-imx8mp-3 = " pollux-ethernet-names.service"
SYSTEMD_AUTO_ENABLE:${PN}:phyboard-pollux-imx8mp-3 = "enable"
