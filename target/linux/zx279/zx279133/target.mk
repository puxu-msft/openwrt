ARCH:=aarch64
SUBTARGET:=zx279133
BOARDNAME:=ZX279133 based boards
CPU_TYPE:=cortex-a53
KERNELNAME:=Image
# F7615MV3 的板载系统：SPI-NAND 上的 UBI 里放 FIT、squashfs 根与 UBIFS 叠加层（docs/12）；nand 让 base-files 带上 NAND 的 sysupgrade（nand.sh、ubi-utils）
FEATURES+=nand squashfs

define Target/Description
	Sanechips (ZTE Microelectronics) ZX279133 (dual Cortex-A53) based boards.
endef
