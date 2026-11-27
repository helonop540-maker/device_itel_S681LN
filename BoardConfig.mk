# BoardConfig.mk for itel S681LN (UMS9230 / qogirl6)
# Values marked TODO must be confirmed from the running device or stock images.

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a75

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_BOOTLOADER_BOARD_NAME := S681LN
TARGET_BOARD_PLATFORM := ums9230
TARGET_NO_BOOTLOADER := true

BOARD_VENDOR := itel
TARGET_VENDOR := itel

# Boot image (header version 4: init_boot + vendor_boot are present)
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 buildvariant=user
BOARD_KERNEL_PAGESIZE := 4096          # confirmed from stock vendor_boot.img header
BOARD_KERNEL_BASE := 0x54000000        # kernel_addr from stock vendor_boot.img header
BOARD_RAMDISK_OFFSET := 0x01000000     # TODO: stock boot.img has a nonstandard header
BOARD_KERNEL_TAGS_OFFSET := 0x00000100 # TODO
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

BOARD_INCLUDE_DTB_IN_BOOTIMG := false
BOARD_USES_DTBO := true
BOARD_PREBUILT_DTBOIMAGE := device/itel/S681LN/dtbo.img
# Stock vendor_boot (v4, page size 4096, cmdline console=ttyS1,115200n8 buildvariant=user).
BOARD_PREBUILT_VENDOR_BOOTIMAGE := device/itel/S681LN/vendor_boot.img

# Dynamic partitions. Values read from the stock LP metadata in super.img.
BOARD_SUPER_PARTITION_SIZE := 6710886400
BOARD_SUPER_PARTITION_GROUPS := group_unisoc_a
# maximum_size of group_unisoc_a from the stock LP metadata (super size - 4 MiB)
BOARD_GROUP_UNISOC_A_SIZE := 6706692096
BOARD_GROUP_UNISOC_A_PARTITION_LIST := \
    system system_ext vendor product odm vendor_dlkm

# Stock images are EROFS. Keep the same filesystem types so the generated
# images match the stock fstab entries in fstab.unisoc.
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs

# vendor_dlkm is a separate dynamic partition (not a subdir of vendor).
BOARD_USES_VENDOR_DLKMIMAGE := true

# AVB: stock images are signed; disable for a userdebug build until keys are set up
BOARD_AVB_ENABLE := false
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS := --flags 2

# Misc
BOARD_USES_GENERIC_AUDIO := true
TARGET_HAS_NO_WIFI_STA_IFACE := false
BOARD_HAVE_BLUETOOTH := true
TARGET_USES_HARDWARE_KEYS := true
