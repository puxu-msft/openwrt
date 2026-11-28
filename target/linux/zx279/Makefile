# SPDX-License-Identifier: GPL-2.0-only
include $(TOPDIR)/rules.mk

BOARD:=zx279
BOARDNAME:=Sanechips (ZTE Microelectronics) ZX279
SUBTARGETS:=zx279133 zx279131
FEATURES:=dt gpio ramdisk usb source-only
KERNEL_PATCHVER:=6.18

define Target/Description
	Build images for boards based on Sanechips (ZTE Microelectronics) ZX279 series SoCs.
endef

include $(INCLUDE_DIR)/target.mk

$(eval $(call BuildTarget))
