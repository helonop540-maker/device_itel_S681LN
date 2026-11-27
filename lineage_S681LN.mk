$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product-if-exists, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

$(call inherit-product, device/itel/S681LN/device.mk)
$(call inherit-product, vendor/itel/S681LN/vendor.mk)

PRODUCT_NAME := lineage_S681LN
PRODUCT_DEVICE := S681LN
PRODUCT_BRAND := itel
PRODUCT_MODEL := S681LN
PRODUCT_MANUFACTURER := itel
PRODUCT_VENDOR := itel

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=S681LN \
    PRODUCT_DEVICE=S681LN \
    PRODUCT_BRAND=itel \
    PRODUCT_MODEL=S681LN \
    PRODUCT_MANUFACTURER=itel

PRODUCT_GMS_CLIENTID_BASE := android-unisoc
