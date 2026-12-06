# SPDX-License-Identifier: GPL-2.0-only
# 中兴微 ZX279131 子目标的设备

# F7610M 的 flash 一级 FIT（osgi1 偏移 0x400000 起的 53 MiB OpenWrt 段，由自研 U-Boot zx_boot_flash 读取）：
# - 内核与设备树直接取同一份内嵌 initramfs 的未压缩 arm64 Image 与板级 DTB（不压缩：自研 U-Boot imxtract 解压上限 8 MiB，Image 约 14.5 MiB）；
# - 数据内嵌在 FIT 内（不加 mkimage -E：zx_fit_boot 只读 FIT 头 totalsize）；
# - 传 -H sha256 给 scripts/mkits.sh（通用 Build/fit 不传 -H、缺省 sha1，会被 zx_fit_check 拒绝），子映像 kernel-1 与 fdt-1 的 hash-2 均为 sha256；
# - 载入与入口地址 0x86000000，与自研 U-Boot 的 kernel_addr_r 一致。
define Build/zx279131-initramfs-fit
	cp $(BIN_DIR)/$(KERNEL_INITRAMFS_IMAGE) $@.kernel
	$(TOPDIR)/scripts/mkits.sh \
		-D $(DEVICE_NAME) -o $@.its -k $@.kernel \
		-C none \
		-d $(KDIR)/image-$(firstword $(DEVICE_DTS)).dtb \
		-a $(KERNEL_LOADADDR) -e $(KERNEL_LOADADDR) \
		-c "config-1" -A $(LINUX_KARCH) -v $(LINUX_VERSION) \
		-H sha256
	PATH=$(LINUX_DIR)/scripts/dtc:$(PATH) SOURCE_DATE_EPOCH=$(SOURCE_DATE_EPOCH) mkimage -f $@.its $@.new
	@mv $@.new $@
	@rm -f $@.kernel $@.its
endef

define Device/zte_f7610m
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7610M
  DEVICE_DTS := zx279131-f7610m
  SUPPORTED_DEVICES := zte,f7610m
  KERNEL_LOADADDR := 0x86000000
  ARTIFACTS += initramfs-fit.itb
  ARTIFACT/initramfs-fit.itb := zx279131-initramfs-fit
endef
TARGET_DEVICES += zte_f7610m
