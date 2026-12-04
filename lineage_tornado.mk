#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call soong_config_set,surfaceflinger,frame_rate_category_high,120)

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/tornado/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

TARGET_CUSTOM_UDFPS := true
WITH_GMS_COMMS_SUITE := false
WITH_GMS := true
WITH_PIXEL_LAUNCHER := true
TARGET_USE_MAPS := false
TARGET_USE_FILES := true
TARGET_USE_GPHOTOS := false
TARGET_USE_WALLPAPERS := true
SURFACE_FLINGER_BOOST := true

PRODUCT_NAME := lineage_tornado
PRODUCT_DEVICE := tornado
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 2508CRN2B1

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

