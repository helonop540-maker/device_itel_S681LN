# itel S681LN — LineageOS 21 device tree

- **Device**: itel S23+ (flash tool codename `s23plus`, firmware codename `S681LN`)
- **SoC**: Unisoc UMS9230 / Tiger T616 (platform `qogirl6`)
- **Base**: stock firmware in `C:\Users\ijolk\OneDrive\Dokumen\spreadtrum_flash_public\mypr`
- **Stock OS**: Android 13, `TP1A.220624.014`, build `231007V1076`
- **Stock fingerprint**: `Itel/S681LN-GL/itel-S681LN:13/TP1A.220624.014/231007V1076:user/release-keys`
- **Target**: LineageOS 21.0 (Android 14). These blobs come from Android 13, so
  HAL/manifest adjustments may still be required during the build.

## Status

The device and vendor trees are complete, and the proprietary blobs have been extracted
from the stock firmware. The only values that could not be determined are:

- `BOARD_RAMDISK_OFFSET` and `BOARD_KERNEL_TAGS_OFFSET` (the stock `boot.img`
  header is nonstandard; `vendor_boot.img` does not provide these values).
- Android 13 HAL compatibility with LineageOS 21 (a build test is required).

## Firmware extraction (completed)

1. `super.img` (Android sparse) was converted to raw: 6,710,886,400 bytes.
2. Logical partition metadata was parsed; active group: `group_unisoc_a`.
3. Each partition extent was extracted using offsets relative to `super`
   (without adding `first_logical_sector`).
4. The filesystem was confirmed as **EROFS** (`e2 e1 f5 e0` magic at `+1024`) and
   extracted with `extract.erofs.exe` (erofs-utils 1.9.4 Cygwin build).
5. Extracted partitions: `system`, `system_ext`, `vendor`, `product`, `odm`,
   `vendor_dlkm`.
6. Blobs were copied to `vendor/itel/S681LN/proprietary/` and recorded in
   `vendor/itel/S681LN/proprietary-files.txt`.
7. `extract.erofs.exe` (Cygwin) stores Unix symlinks as text files named
   `!<symlink>`; 203 entries were recorded in `symlinks.txt`, and their placeholder
   files were removed so they would not be copied as junk files. They are
   recreated at build time by `vendor/itel/S681LN/Android.bp` (`install_symlink`);
   `./restore-symlinks.sh` is only needed for local inspection, not for the build.
8. Curation: 412 GApps/AOSP files (~1.7 GB) were removed. Remaining: **7,229
   regular files + 203 symlinks (~3.4 GB)** — vendor HALs/libraries and
   Transsion/itel apps only.

Group size from metadata: `6706692096` bytes (`super` size minus 4 MiB of
metadata). Active partition size: approximately 5,816 MiB, which fits in the group.

All partitions use EROFS (as in the stock firmware), so `BoardConfig.mk` sets
`BOARD_*IMAGE_FILE_SYSTEM_TYPE := erofs` and enables `vendor_dlkm` as a separate
dynamic partition (`BOARD_USES_VENDOR_DLKMIMAGE := true`).

## Tree contents

```
device/itel/S681LN/
├── AndroidProducts.mk
├── BoardConfig.mk
├── README.md
├── lineage_S681LN.mk
├── device.mk
├── fstab.unisoc              # stock vendor/etc/fstab.S681LN (EROFS)
├── manifest.xml              # stock vendor/etc/vintf/manifest.xml
├── dtbo.img                  # prebuilt from the firmware
├── vendor_boot.img           # prebuilt from the firmware
├── init/init.S681LN.rc
└── vendorsetup.sh

vendor/itel/S681LN/
├── vendor.mk                 # vendor properties + device-vendor.mk include
├── device-vendor.mk          # generated PRODUCT_COPY_FILES entries for all blobs
├── proprietary-files.txt     # 7641 entries (regular files)
├── symlinks.txt              # 203 firmware symlink entries
├── proprietary/              # vendor/, vendor_dlkm/, odm/, product/, system_ext/
├── extract-files.sh          # repeat extraction from partition folders
├── process-symlinks.py       # normalize Cygwin symlinks -> symlink.txt
├── restore-symlinks.sh       # create real symlinks on Linux (run before building)
├── curate.sh                 # optional: remove AOSP/GApps files before building
└── setup-makefiles.sh        # regenerate device-vendor.mk
```

## Build

```sh
source build/envsetup.sh
lunch lineage_S681LN-userdebug
m
```

## Flashing notes

Dynamic partitions reside in `super` (6.400 MiB), using an A/B scheme, with
`init_boot`, `vendor_boot`, `dtbo`, and `vbmeta*` separate. Do not flash the stock
`super.img` over an existing ROM without backing up `persist`/`prodnv`. Avoid
flashing the stock `vbmeta`, as the Unisoc bootloader may panic.
