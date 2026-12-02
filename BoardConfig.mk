#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
include vendor/xiaomi/alioth-miuicamera/BoardConfigVendor.mk

MIUICAMERA_PATH := device/xiaomi/alioth-miuicamera

# Properties
TARGET_SYSTEM_PROP += $(MIUICAMERA_PATH)/system.prop

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/vendor

# VINTF manifest fragment: declare the Xiaomi camera post-processing HAL
# (vendor.xiaomi.hardware.campostproc@1.0::IMiPostProcService/default).
# Without it hwservicemanager refuses MiuiCamera's lookup and the camera
# crashes in MiPostProcSessionIntf::initialize (cam13.txt, 2 Dec 2026).
DEVICE_MANIFEST_FILE += $(MIUICAMERA_PATH)/configs/manifest.xml
