#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

include device/oneplus/instantnoodlep/BoardConfig.mk

# Properties
TARGET_VENDOR_PROP += device/oneplus/instantnoodlep_tv/vendor.prop

# Kernel
# Disable offline charging mode.
# For this work, the bootloader must use the traditional kernel command line
# boot parameter passing mechanism instead of the newer bootconfig mechanism.
# It also must append its parameters rather than prepend or replace them, as
# Android will mostly honor the first instance of "androidboot.mode" it finds
# in the command line. Finally the "modules.load.charger" kernel module load
# list must not exist causing first-stage init to defaults to "modules.load".
BOARD_KERNEL_CMDLINE += androidboot.mode=normal
