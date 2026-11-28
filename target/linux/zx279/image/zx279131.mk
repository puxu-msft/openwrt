# SPDX-License-Identifier: GPL-2.0-only
# 中兴微 ZX279131 子目标的设备

define Device/zte_f7610m
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7610M
  DEVICE_DTS := zx279131-f7610m
  SUPPORTED_DEVICES := zte,f7610m
endef
TARGET_DEVICES += zte_f7610m
