# SPDX-License-Identifier: GPL-2.0-only
# 中兴微 ZX279133 子目标的设备

# F7615MV3 出两套件（docs/12 §5.4）：
# - 内存启动件（测试系统）：未压缩的 Image 内嵌 initramfs（KERNEL_INITRAMFS）加单独的 board.dtb，由自研 U-Boot 经网络或 U 盘载入，或从原厂系统 kexec；
# - 板载件：FIT（gzip 压缩的 Image + board.dtb，子映像带 crc32 与 sha1，载入与入口地址 0x80200000，同自研 U-Boot 现在 booti 用的 staged_kernel）与 squashfs 根，按 OpenWrt NAND 机型的惯例分别装进 UBI 的 kernel、rootfs 卷，rootfs_data 卷作叠加层；
#   sysupgrade.bin 是 tar 形式（只换这三个卷，不重格式化 UBI），不出 ubinized 的 factory 镜像：整片 ubiformat 会冲掉 UBI 里将来别的卷，平台层也拒绝它（base-files 的 platform.sh）。
#   安装由测试系统里的 tools/onboard-install.py 做（设备目录），sysupgrade 只给已在服役的板载系统自己升级用。
# Wi-Fi：MT7916 走 mt76 的 mt7915e 与 mt76 包的 mt7916 固件；hostapd 取完整版 wpad-mbedtls（11k/11v/11r、MBO、SAE 都要），iw 供现场查看。
# XG-PON：OMCI 引擎 airoha-pond（组级本地 feed homeiot 的包，在 homeiot 仓库的 devices/openwrt/feeds/homeiot/airoha-pond；构建主树经 feeds.conf 的 src-cpy 行装进 package/feeds/homeiot），在 pon%d/omci%d（补丁 490）上跑；开机由它的 init 拉起 omci0、写线路身份，不拉起 PON 一侧、不放行发射。
define Device/zte_f7615mv3
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7615MV3
  DEVICE_DTS := zx279133-f7615mv3
  SUPPORTED_DEVICES := zte,f7615mv3
  KERNEL_LOADADDR := 0x80200000
  KERNEL := kernel-bin | gzip | fit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  BLOCKSIZE := 128k
  PAGESIZE := 2048
  KERNEL_IN_UBI := 1
  FILESYSTEMS := squashfs
  IMAGES := sysupgrade.bin
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  DEVICE_PACKAGES := kmod-mt7915e kmod-mt7916-firmware wpad-mbedtls iw airoha-pond
endef
TARGET_DEVICES += zte_f7615mv3
