#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/unavailable_features.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/unavailable_features.xml \
    $(LOCAL_PATH)/configs/display_settings.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/display_settings.xml \
    $(LOCAL_PATH)/configs/touchpanel.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/touchpanel.idc

# Vendor tree dependencies
PRODUCT_PACKAGES += \
    TelephonyProvider \
    netutils-wrapper-1.0

# Requirements for mobile data and airplane mode control
PRODUCT_PACKAGES += \
    TeleService \
    TelecomShim \
    CarrierConfig \
    apns-conf.xml

PRODUCT_SYSTEM_SERVER_APPS += \
    TelecomShim

PRODUCT_VENDOR_PROPERTIES += \
    ro.com.android.dataroaming=true

$(call inherit-product, device/oneplus/instantnoodlep/device.mk)
