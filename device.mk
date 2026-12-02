#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/alioth-miuicamera/alioth-miuicamera-vendor.mk)

# Permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/gson.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/gson.xml

# Public libraries
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Priv-app permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-miuicamera.xml

# Sysconfig
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml

# Device features
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/device_features/alioth.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/alioth.xml

# Overlays
PRODUCT_PACKAGES += \
    MiuiCameraAliothOverlay

# Shim for the camera JNI libraries (they link against libgui_shim.xiaomi.so,
# see vendor/xiaomi/alioth-miuicamera/extract-files.py). It has to be installed
# explicitly, nothing depends on it. The name has to end with ".xiaomi.so" or
# the public library list below is rejected and zygote aborts at boot.
PRODUCT_PACKAGES += \
    libgui_shim.xiaomi

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)
