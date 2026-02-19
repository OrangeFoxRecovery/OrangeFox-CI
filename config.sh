#!/bin/bash

# Device
export FOX_BRANCH="fox_11.1"  # 适配一加11的OrangeFox分支（R11.1版本）
export DT_LINK="https://github.com/Wishmasterflo/ofox_salami.git -b main"  # 一加11专用设备树

export DEVICE="salami"        # 一加11的设备代号
export OEM="oneplus"          # 厂商改为一加

# Build Target
## "recoveryimage" - for A-Only Devices without using Vendor Boot
## "bootimage" - for A/B devices without recovery partition (and without vendor boot)
## "vendorbootimage" - for devices Using vendor boot for the recovery ramdisk (Usually for devices shipped with Android 12 or higher)
export TARGET="vendorbootimage"  # 一加11是Android 13+，使用vendor boot，所以选这个

export OUTPUT="OrangeFox*.zip"

# Additional Dependencies (eg: Kernel Source)
# Format: "repo dest"
DEPS=(
    "https://github.com/OrangeFoxRecovery/Avatar.git misc"
)

# Extra Command
export EXTRA_CMD="export OF_MAINTAINER=Numbersf"  # 把维护者改成你自己的ID

# Magisk
## Use the Latest Release of Magisk for the OrangeFox addon
export OF_USE_LATEST_MAGISK=true

# Not Recommended to Change
export SYNC_PATH="$HOME/work" # Full (absolute) path.
export USE_CCACHE=1
export CCACHE_SIZE="50G"
export CCACHE_DIR="$HOME/work/.ccache"
export J_VAL=16
