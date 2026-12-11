#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Overlays
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display_settings.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/display_settings.xml

# Input
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/touchpanel.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/touchpanel.idc

$(call inherit-product, device/oneplus/instantnoodlep/device.mk)
