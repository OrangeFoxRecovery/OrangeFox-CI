#!/bin/bash

# Device
export FOX_BRANCH="fox_11.0"
export DT_LINK="https://gitlab.com/AirysDark/android_device_samsung_gts4lvwifi.gitt -b fox_11.0"

export DEVICE="gts4lvwifiq"
export OEM="samsung"

# Build Target
## "recoveryimage" - for A-Only Devices without using Vendor Boot
## "bootimage" - for A/B devices without recovery partition (and without vendor boot)
## "vendorbootimage" - for devices Using vendor boot for the recovery ramdisk (Usually for devices shipped with Android 12 or higher)
export TARGET="recoveryimage"

export OUTPUT="OrangeFox*.zip"

# Additional Dependencies (eg: Kernel Source)
# Format: "repo dest"
DEPS=(
    "https://github.com/OrangeFoxRecovery/Avatar.git misc"
)

# Extra Command
export EXTRA_CMD="export OF_MAINTAINER=AirysDark"

export OF_MAINTAINER="AirysDark"
# Magisk
## Use the Latest Release of Magisk for the OrangeFox addon
export OF_USE_LATEST_MAGISK=true
  
# Not Recommended to Change
export SYNC_PATH="$HOME/work"            # Absolute path for workspace
export USE_CCACHE=1
export CCACHE_SIZE="50G"
export CCACHE_DIR="$SYNC_PATH/.ccache" 
export J_VAL=16
