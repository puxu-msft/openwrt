# SPDX-License-Identifier: GPL-2.0-only
include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/image.mk

# 缺省只出内存启动件：未压缩的 arm64 Image（内嵌 initramfs）加单独的板级 DTB，交给能分别接收两者的加载方式（F7615MV3 由自研 U-Boot 或从原厂系统 kexec 载入，F7610M 由原厂系统里的交接模块装入）。写闪存的件由各设备自己声明（F7615MV3 的板载件见 zx279133.mk）。
define Device/Default
  PROFILES = Default $$(DEVICE_NAME)
  KERNEL_NAME := Image
  KERNEL := kernel-bin
  KERNEL_INITRAMFS := kernel-bin
  DEVICE_DTS_DIR := ../dts
  FILESYSTEMS :=
  IMAGES :=
  ARTIFACTS := board.dtb
  ARTIFACT/board.dtb := append-dtb
endef

# 各子目标的设备定义在 <子目标>.mk 里，只在构建该子目标时登记
include $(SUBTARGET).mk

# 框架只在设备有 IMAGES 时定义 <设备>-images，ARTIFACTS 的规则却依赖它；给不出 IMAGES 的设备补一个空目标（出 IMAGES 的设备再多一条没有配方的同名规则也无妨）
$(foreach device,$(TARGET_DEVICES),$(eval $(device)-images:))

$(eval $(call BuildImage))
