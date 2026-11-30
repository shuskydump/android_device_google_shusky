#
# SPDX-FileCopyrightText: 2019 The Android Open-Source Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/aosp_husky.mk \
    $(LOCAL_DIR)/aosp_shiba.mk \
    $(LOCAL_DIR)/lineage_husky.mk \
    $(LOCAL_DIR)/lineage_shiba.mk \
    $(LOCAL_DIR)/yaap_husky.mk \
    $(LOCAL_DIR)/yaap_shiba.mk

COMMON_LUNCH_CHOICES := \
    yaap_husky-user \
    yaap_husky-userdebug \
    yaap_shiba-user \
    yaap_shiba-userdebug
