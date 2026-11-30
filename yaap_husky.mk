#
# Copyright (C) 2024 YAAP
# SPDX-License-Identifier: Apache-2.0
#

# YAAP Build Flags
TARGET_BUILD_GAPPS := true
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_ENABLE_BLUR := true

# Inherit some common YAAP stuff
$(call inherit-product, vendor/yaap/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := husky
DEVICE_PATH := device/google/shusky
VENDOR_PATH := vendor/google/husky
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Inherit proprietary vendor blobs
$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := yaap_$(DEVICE_CODENAME)
PRODUCT_DEVICE := $(DEVICE_CODENAME)
PRODUCT_BRAND := Google
PRODUCT_MODEL := Pixel 8 Pro
PRODUCT_MANUFACTURER := Google

PRODUCT_SYSTEM_BRAND := Google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2992
TARGET_SCREEN_WIDTH := 1344

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="husky-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildFingerprint=google/husky/husky:17/CP3A.261005.005/16271449:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.005/16271449:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)
