# CHECKPOINT — hammerhead (DumbOS Android 13 / lineage-20.0 UL)

- **Tanggal/Waktu:** 2026-12-04 17:47
- **Build ID / Artifact Terakhir:** `DumbOS-20.0-20261204-UNOFFICIAL-hammerhead.zip` (527,693,634 bytes / ~503.2 MiB)
  - **SHA-256 ZIP:** `df6933b495b4f51e685cff956d0cc9b8fabeb431ada5a66de13c954d071b99b6`
  - **MD5 ZIP:** `f8989061bc64412b1836e74d307d75e3`
  - **SHA-256 `boot.img`:** `9480cd634818afd93660c56b76ee49fbe683a50573ae11a2d0bbe1a11e11b475`
  - **Download Link:** https://gofile.io/d/Ipi2BQzi
- **Kernel:** `3.4.x` (`z3DD3r/android_kernel_lge_hammerhead` branch `lineage-20.0`) | **SELinux:** Userdebug (`SELINUX_IGNORE_NEVERALLOWS := true`)
- **Batas Partisi (Repartitioned Nexus 5):**
  - `boot`: `9,588,736` bytes / `<= 23068672` bytes (~22 MiB) — **PASS**
  - `recovery`: `19,259,392` bytes / `<= 23068672` bytes (~22 MiB) — **PASS**
  - `/system`: `1098 MiB` / `<= 1536000512` bytes (~1464.8 MiB) — **PASS** (~366 MiB margin)
  - `/cache`: `<= 271744512` bytes (~259 MiB)
  - `/userdata`: `<= 13725837312` bytes (~12.78 GiB)

## 1. Do Not Break List (Fitur Terverifikasi Build)
- [x] Bootimage build (`zImage-dtb` + ramdisk = `9.14 MiB <= 22 MiB`)
- [x] System image budget (`1098 MiB <= 1464.8 MiB`)
- [x] DumbOS UI, `DumbLauncher`, & Custom Fonts (`13` file `*Slate*` + `fonts.xml`)
- [ ] On-device boot & hardware audit (Display, Touch, Audio, Camera, RIL, Wi-Fi, BT, GNSS, NFC — menunggu uji perangkat oleh user)

## 2. Daftar Patch Aktif (Synced & Idempotent di `/serverhive5/eiarf/hammerhead-patches/`)
- `vendor_dumbos/0001-prebuilt-remove-unsupported-preprocessed-property-on.patch` — Hapus properti `preprocessed: true` yang tidak didukung `android_app_import` pada Android 13.
- `vendor_dumbos/0002-config-drop-PRODUCT_COPY_FILES-fonts.xml-installed-v.patch` — Hapus `PRODUCT_COPY_FILES` `fonts.xml` agar tidak bentrok dengan Soong `frameworks/base/data/fonts/Android.bp`.
- `vendor_dumbos/0003-DumbLauncher-add-missing-recents_hint-string.patch` — Tambah string `recents_hint` yang dirujuk `activity_recents.xml`.
- `frameworks_base/0001-fonts-use-DumbOS-fonts.xml-OnePlus-Slate.patch` — Pasang `fonts.xml` DumbOS (OnePlus Slate) melalui `frameworks/base/data/fonts/fonts.xml`.
- `external_libjpeg-turbo/0001-libjpeg-add-sdk_version-current.patch` — Tambah `sdk_version: "current"` pada `libjpeg` untuk memenuhi dependensi `libdng_sdk`.
- `device_lge_hammerhead/0001-hammerhead-avoid-timekeep-collision-with-hardware-so.patch` — Lewati `device/lge/hammerhead/timekeep/Android.mk` jika `hardware/sony/timekeep/Android.bp` ada, dan pindahkan `chown system system /sys/class/rtc/rtc0/since_epoch` ke `init.hammerhead.rc`.
- `vendor_partner_gms/0001-GmsCore-fix-zip2zip-glob-pattern-for-A13.patch` — Perbaiki glob `zip2zip` (`/**` -> `/**/*`) untuk Android 13.
- `packages_providers_ContactsProvider/0001-SelectionBuilder-use-OPTION_NONE-when-OPTION_CHECK_B.patch` — Ganti `OPTION_CHECK_BRACKETS` dengan `OPTION_NONE` agar kompatibel dengan `SQLiteTokenizer` di `frameworks_base-ul`.
- `packages_services_Telephony/0001-PhoneInterfaceManager-inline-SHELL_UID-check-when-Te.patch` — Ganti `TelephonyPermissions.isShell(...)` dengan pengecekan `UserHandle.getAppId(...) == Process.SHELL_UID`.
- `packages_apps_Settings/0001-HighlightablePreferenceGroupAdapter-import-androidx..patch` — Tambah `import androidx.preference.Preference;`.
- `packages_apps_Settings/0002-Settings-adapt-security-patch-calls-to-frameworks_ba.patch` — Sesuaikan 4 pemanggilan security patch (`Utils.isProtectedPackage`, `DeviceAdminAdd`, `DeviceAdminListItem`, `BiometricFragment`) agar kompatibel dengan `frameworks_base-ul`.

## 3. Issue Terbuka / Keterbatasan Diketahui
- Belum diuji di perangkat fisik (akan diuji oleh user setelah flash).

## 4. Hipotesis yang Sudah Digugurkan (Ruled-Out)
- Menonaktifkan `fonts.xml` di `frameworks/base/data/fonts/Android.bp` gagal karena `fonts.xml` diwajibkan oleh `PRODUCT_PACKAGES`; diganti dengan menimpa isi `frameworks/base/data/fonts/fonts.xml` menggunakan `fonts.xml` milik DumbOS.

## 5. Bukti Audit Terakhir
- **Full ROM Build (`mka bacon -j64`):** `BACON_RC=0` (sukses penuh, `Package Complete: DumbOS-20.0-20261204-UNOFFICIAL-hammerhead.zip`).
