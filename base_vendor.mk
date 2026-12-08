#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# This tree is a <device>_tv variant of an existing device and reuses its
# vendor tree, including its firmware. But the vendor Android.mk (generated
# by setup-makefiles.py) checks the device name and registers firmware files
# only for the base device. So instead of modifying the vendor makefile,
# evaluate it with TARGET_DEVICE temporarily set to the base device name.

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),$(notdir $(LOCAL_PATH)))

ifneq ($(filter %_tv,$(TARGET_DEVICE)),$(TARGET_DEVICE))
$(error $(LOCAL_PATH)/base_vendor.mk not in a <device>_tv tree)
endif

TARGET_DEVICE := $(patsubst %_tv,%,$(TARGET_DEVICE))
include vendor/$(notdir $(patsubst %/,%,$(dir $(LOCAL_PATH))))/$(TARGET_DEVICE)/Android.mk
TARGET_DEVICE := $(TARGET_DEVICE)_tv

endif
