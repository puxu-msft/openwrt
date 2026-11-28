# SPDX-License-Identifier: GPL-2.0-only
# 中兴微 ZX279133 子目标的设备

define Device/zte_f7615mv3
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7615MV3
  DEVICE_DTS := zx279133-f7615mv3
  SUPPORTED_DEVICES := zte,f7615mv3
endef
TARGET_DEVICES += zte_f7615mv3
