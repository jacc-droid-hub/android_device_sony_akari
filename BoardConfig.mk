#
# Copyright (C) 2018-2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from tama-common
-include device/sony/tama-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/akari

# Assert
TARGET_OTA_ASSERT_DEVICE := H8266,H8296,H8216,akari,akari_dual

# Crypto
TARGET_HW_DISK_ENCRYPTION := true

# Display: 320 dpi, the same physical UI size as the XA2 at 320 and the XZ2C at 360 (about
# 0.75 x ppi; this 5.7" 2160x1080 panel is ~424 ppi). Stock is 480.
TARGET_SCREEN_DENSITY := 320

# Kernel
TARGET_KERNEL_CONFIG := tama_akari_defconfig

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Partitions
# Reserve space for data encryption (44712771584-16384)
BOARD_USERDATAIMAGE_PARTITION_SIZE := 44712755200

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Treble
BOARD_VNDK_RUNTIME_DISABLE := true

# Inherit from the proprietary version
-include vendor/sony/akari/BoardConfigVendor.mk
