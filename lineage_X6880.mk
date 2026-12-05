#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from X6880 device
$(call inherit-product, device/infinix/X6880/device.mk)

# Inherit some common Lineage stuff (Axion lineage-23.2).
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
TARGET_DISABLE_EPPE := true

BOARD_VENDOR := Infinix
PRODUCT_DEVICE := X6880
PRODUCT_NAME := lineage_X6880
PRODUCT_BRAND := Infinix
PRODUCT_MANUFACTURER := INFINIX
PRODUCT_MODEL := Infinix X6880

PRODUCT_GMS_CLIENTID_BASE := android-transsion
PRODUCT_SYSTEM_NAME := X6880-OP
PRODUCT_SYSTEM_DEVICE := X6880

# Android 17 bringup fingerprint.
# BASE DUMP IS STILL ANDROID 15 (145SP10) -- no X6880 A17 dump exists yet, so
# this :17 fingerprint is a PLACEHOLDER. Banking apps / Play Integrity checks
# will likely fail until a real A17 dump is available to source it from.
BUILD_FINGERPRINT := Infinix/X6880-OP/Infinix-X6880:17/AP4A.250105.002/145011:user/release-keys

