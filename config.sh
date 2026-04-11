#!/bin/bash
# =========================================================
# OrangeFox Config - Samsung T720 Wi-Fi (Android 11)
# =========================================================

# Device Info
DEVICE=gts4lvwifiq         # T720 Android 11 device tree
OEM=samsung
FOX_BRANCH=fox_11.0        # OrangeFox branch for Android 11

# Device Tree URL
DT_LINK="https://gitlab.com/AirysDark/android_device_samsung_gts4lvwifi.git"

# Build Target
TARGET=recoveryimage       # Standard A-only recovery partition
OUTPUT="OrangeFox*.zip"

# Dependencies (optional)
DEPS=(
    "https://github.com/OrangeFoxRecovery/Avatar.git misc"
)

# Maintainer
OF_MAINTAINER="AirysDark"

# Magisk
OF_USE_LATEST_MAGISK=true

# Build Paths / Ccache
SYNC_PATH="$HOME/work"
USE_CCACHE=1
CCACHE_SIZE="50G"
CCACHE_DIR="$SYNC_PATH/.ccache"
J_VAL=16                   # Number of parallel jobs
