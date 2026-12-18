#!/bin/bash

shopt -s extglob
SHELL_FOLDER=$(dirname $(readlink -f "$0"))

#bash $SHELL_FOLDER/../common/kernel_6.6.sh

rm -rf package/boot/{*rockchip*,rkbin} target/linux/rockchip

git_clone_path master https://github.com/coolsnowwolf/lede target/linux/rockchip package/boot/uboot-rockchip  package/boot/arm-trusted-firmware-rockchip  package/boot/rockchip-rkbin

git_clone_path main https://github.com/SlAlot/ImmortalWrt_Photonicat1 package/luci-app-swrt-power package/swrt-pcat-manager  package/wlmb-server  package/luci-app-wlmbstart

wget -N https://github.com/coolsnowwolf/lede/raw/refs/heads/master/package/boot/uboot-envtools/files/rockchip -P package/boot/uboot-tools/uboot-envtools/files/

wget -N https://github.com/istoreos/istoreos/raw/refs/heads/istoreos-23.05/target/linux/rockchip/patches-5.15/305-r2s-pwm-fan.patch -P target/linux/rockchip/patches-6.12/

wget -N https://github.com/coolsnowwolf/lede/raw/refs/heads/master/target/linux/generic/backport-6.12/203-v6.15-drivers-base-component-add-function-to-query-the-bound.patch -P target/linux/generic/backport-6.12/

wget -N https://github.com/coolsnowwolf/lede/raw/refs/heads/master/target/linux/generic/backport-6.12/180-v6.14-compiler.h-add-const_true.patch -P target/linux/generic/backport-6.12/

wget -O target/linux/rockchip/files/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts https://github.com/SlAlot/ImmortalWrt_Photonicat1/raw/refs/heads/main/tests/fixtures/photonicat-before.dts

wget -N https://github.com/SlAlot/ImmortalWrt_Photonicat1/raw/refs/heads/main/patches/rockchip/950-swrt-photonicat-keep-aux-power.patch -P target/linux/rockchip/patches-6.12/

wget -N https://github.com/SlAlot/ImmortalWrt_Photonicat1/raw/refs/heads/main/patches/rockchip/990-photonicat-pm-add-driver.patch -P target/linux/rockchip/patches-6.12/

wget -N https://github.com/immortalwrt/immortalwrt/raw/refs/heads/master/target/linux/rockchip/armv8/base-files/etc/init.d/reload-sdio-wifi -P target/linux/rockchip/armv8/base-files/etc/init.d/

sed -i "/KernelPackage,ptp/d" package/kernel/linux/modules/other.mk

rm -rf target/linux/rockchip/armv8/base-files/etc/uci-defaults/13_opkg_update package/feeds/kiddin9/*_QMI_WWAN

sed -i -e 's,kmod-r8168,kmod-r8169,g' target/linux/rockchip/image/armv8.mk
sed -i -e 's,wpad-openssl,wpad-basic-mbedtls,g' target/linux/rockchip/image/armv8.mk

sed -i -e '/KERNEL_TESTING_PATCHVER/d' -e 's/DEFAULT_PACKAGES +=/DEFAULT_PACKAGES += fdisk lsblk kmod-drm-rockchip luci-app-diskman/' -e 's/autocore-arm/autocore/' target/linux/rockchip/Makefile

sed -i 's/Ariaboard/光影猫/' target/linux/rockchip/image/armv8.mk
sed -i 's/\bpcat-firmware pcat-manager\b/swrt-pcat-manager luci-app-swrt-power wlmb-server luci-app-wlmbstart ath10k-firmware-qca9377-sdio kmod-usb-net-cdc-mbim kmod-usb-net-qmi-wwan kmod-usb-serial-option uqmi/g' target/linux/rockchip/image/armv8.mk

sed -i -e 's/6.18/6.12/' \
	   target/linux/rockchip/Makefile

echo "
CONFIG_PHOTONICAT_PM=y
CONFIG_SERIAL_DEV_BUS=y
CONFIG_SERIAL_DEV_CTRL_TTYPORT=y
CONFIG_SERIAL_8250=y
CONFIG_SERIAL_8250_DW=y
CONFIG_STAGING=y
CONFIG_POWER_RESET=y
CONFIG_RTC_CLASS=y
CONFIG_HWMON=y
CONFIG_POWER_SUPPLY=y
CONFIG_THERMAL=y
" >>target/linux/rockchip/armv8/config-6.12

