PRODUCT_PACKAGES += \
    libinit

# Vendor interface manifests from the extracted vendor partition
PRODUCT_COPY_FILES += \
    device/itel/S681LN/manifest.xml:$(TARGET_COPY_OUT_VENDOR)/etc/manifest.xml

# Init scripts (copied directly; not packages)
PRODUCT_COPY_FILES += \
    device/itel/S681LN/fstab.unisoc:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.unisoc \
    device/itel/S681LN/init/init.S681LN.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.S681LN.rc

PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.device=S681LN

# Proprietary blobs are pulled in from vendor/itel/S681LN/vendor.mk,
# which includes device-vendor.mk. Kept here only as a reminder.
