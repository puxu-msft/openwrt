# ZX279133、ZX279131 的板子：F7615MV3 的板载系统（docs/12）按 OpenWrt NAND 机型的惯例升级（UBI 里的 kernel、rootfs、rootfs_data 三个卷），只收 sysupgrade 的 tar 形式；别的板子从内存启动、板载闪存里仍是原厂固件，一律拒绝。
REQUIRE_IMAGE_METADATA=1

# 只有自研 U-Boot 的板载一级（boot_ubi）起来的板载系统才升级自己：测试系统（网络、U 盘）里板载 NAND 只读，安装与换卷由主机侧的 tools/onboard-install.py 做
f7615mv3_onboard() {
	grep -qw 'homeiot.bootsrc=uboot-ubi' /proc/cmdline
}

platform_check_image() {
	local board="$(board_name)"

	case "$board" in
	zte,f7615mv3)
		if ! f7615mv3_onboard; then
			echo "This is not the onboard system (no homeiot.bootsrc=uboot-ubi): the onboard NAND is read-only here, install with tools/onboard-install.py from the host." >&2
			return 1
		fi
		local cmd="$(identify_if_gzip "$1")cat"
		case "$(identify "$1" "$cmd" "")" in
		ubi|ubifs|fit)
			# ubinized 镜像会把整个 ubi_main 重新 ubiformat（nand.sh 的 nand_upgrade_ubinized），ubifs、fit 镜像只换一个卷、不合本机的卷布局
			echo "Only the sysupgrade tar (kernel FIT + squashfs rootfs) is accepted on this board; a ubinized, ubifs or FIT image is refused." >&2
			return 1
			;;
		esac
		nand_do_platform_check "$board" "$1"
		return $?
		;;
	esac

	echo "Sysupgrade is not supported on this board yet." >&2
	return 1
}

platform_do_upgrade() {
	case "$(board_name)" in
	zte,f7615mv3)
		CI_UBIPART="ubi_main"
		nand_do_upgrade "$1"
		;;
	*)
		return 1
		;;
	esac
}
