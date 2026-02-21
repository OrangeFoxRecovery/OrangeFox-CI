#!/bin/bash

# Device
export FOX_BRANCH="fox_14.1"
export DT_LINK="https://github.com/ggdorman/android_device_motorola_bogota.git -b dev"

export DEVICE="bogota"
export OEM="motorola"

# Build Target
## "recoveryimage" - for A-Only Devices without using Vendor Boot
## "bootimage" - for A/B devices without recovery partition (and without vendor boot)
## "vendorbootimage" - for devices Using vendor boot for the recovery ramdisk (Usually for devices shipped with Android 12 or higher)
export TARGET="vendorbootimage"

export OUTPUT="OrangeFox*.zip"

# Additional Dependencies (eg: Kernel Source)
# Format: "repo dest"
DEPS=(
    # "https://github.com/OrangeFoxRecovery/Avatar.git misc"
)

# Extra Command
export EXTRA_CMD="export FOX_VIRTUAL_AB_DEVICE=1"
export EXTRA_CMD="export TW_DEFAULT_LANGUAGE="en""
export EXTRA_CMD="export ALLOW_MISSING_DEPENDENCIES=true"
export EXTRA_CMD="export LC_ALL="C""
export EXTRA_CMD="export OF_TWRP_COMPATIBILITY_MODE=1"
export EXTRA_CMD="export OF_SKIP_FBE_DECRYPTION_SDKVERSION=31"
export EXTRA_CMD="export FOX_AB_DEVICE=1"
export EXTRA_CMD="export FOX_VIRTUAL_AB_DEVICE=1"
export EXTRA_CMD="export OF_FORCE_PREBUILT_KERNEL=1"
export EXTRA_CMD="export OF_USE_LZMA_COMPRESSION=1"
export EXTRA_CMD="export FOX_DRASTIC_SIZE_REDUCTION=1"
export EXTRA_CMD="export FOX_DISABLE_UPDATEZIP=1"
export EXTRA_CMD="export FOX_MAINTAINER="bogatyr""
export EXTRA_CMD="export OF_SCREEN_H=2400"
export EXTRA_CMD="export OF_STATUS_H=144"
export EXTRA_CMD="export OF_STATUS_INDENT_LEFT=48"
export EXTRA_CMD="export OF_ALLOW_DISABLE_NAVBAR=0"
export EXTRA_CMD="export FOX_USE_NANO_EDITOR=1"
export EXTRA_CMD="export FOX_USE_TAR_BINARY=1"
export EXTRA_CMD="export FOX_USE_SED_BINARY=1"
export EXTRA_CMD="export FOX_USE_LZ4_BINARY=1"
export EXTRA_CMD="export FOX_USE_ZSTD_BINARY=1"
export EXTRA_CMD="export FOX_USE_XZ_UTILS=1"
export EXTRA_CMD="export FOX_USE_BASH_SHELL=1"
export EXTRA_CMD="export FOX_ASH_IS_BASH=1"
export EXTRA_CMD="export FOX_DELETE_AROMAFM=1"
export EXTRA_CMD="export OF_FLASHLIGHT_ENABLE=0"
export EXTRA_CMD="export OF_ENABLE_ALL_PARTITION_TOOLS=1"
export EXTRA_CMD="export OF_NO_REFLASH_CURRENT_ORANGEFOX=1"
export EXTRA_CMD="export FOX_VENDOR_BOOT_RECOVERY=1"
export EXTRA_CMD="export OF_OPTIONS_LIST_NUM=6"
export EXTRA_CMD="export UNMOUNT_SDCARDS_BEFORE_REBOOT=1"
export EXTRA_CMD="export FOX_USE_UPDATED_MAGISKBOOT=1"
export EXTRA_CMD="export OF_USE_AIDL_BOOT_CONTROL=1"

# Magisk
## Use the Latest Release of Magisk for the OrangeFox addon
export OF_USE_LATEST_MAGISK=true

# Not Recommended to Change
export SYNC_PATH="$HOME/work" # Full (absolute) path.
export USE_CCACHE=1
export CCACHE_SIZE="50G"
export CCACHE_DIR="$HOME/work/.ccache"
export J_VAL=16
