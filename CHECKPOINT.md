# CHECKPOINT — hammerhead (DumbOS Android 13 / lineage-20.0 UL)

- **Tanggal/Waktu:** 2026-12-06 01:48
- **Build ID / Artifact Terakhir:** `DumbOS-20.0-20261205-UNOFFICIAL-hammerhead.zip` (`527,728,426` bytes / ~503.28 MiB)
  - **SHA-256 ZIP:** `0899964ada6f075a4353e21be936ea012a58463523cf97de6043a52abf1bcc8d`
  - **SHA-256 `boot.img`:** `76b2acb30f5206d55d821cd7736a837ffe896d5b814af38587064c27de63a7d3`
  - **Download Link:** https://github.com/DumbOS-ROM/releases/releases/tag/hammerhead-20261204
- **Kernel:** `3.4.113-z3DD3r-gc802a74b` (`z3DD3r/android_kernel_lge_hammerhead` branch `lineage-20.0`) | **SELinux:** `Enforcing`
- **Batas Partisi (Repartitioned Nexus 5 16 GB):**
  - `boot`: `9,588,736` bytes / `<= 23068672` bytes (`41.57%`) — **PASS**
  - `recovery`: `19,259,392` bytes / `<= 23068672` bytes (`83.49%`) — **PASS**
  - `/system`: `1098 MiB` / `<= 1536000512` bytes (~1464.8 MiB) — **PASS** (~366 MiB margin)
  - `/cache`: `<= 271744512` bytes (~259 MiB) — **PASS**
  - `/userdata`: `13,725,835,776` bytes (~12.78 GiB) — **PASS**

## 1. Do Not Break List (Fitur Terverifikasi Bekerja)
- [x] Boot & `sys.boot_completed=1` (`SELinux Enforcing`, `DumbLauncher` Home aktif)
- [x] Repartisi 1.5 GB `/system` (`1536000512B`) + ~12.78 GiB `/userdata`
- [x] `/system/etc/fonts.xml` (`3502` bytes) & `13` file custom font `*Slate*`
- [x] Kamera (`Aperture` streaming preview aktif, `OutputConfiguration` + `CaptureRequest` parceling sinkron)
- [x] `ContactsProvider` / `android.process.acore` (`0` crash)
- [x] `SimpleKeyboard` (`rkr.simplekeyboard.inputmethod/.latin.LatinIME`), Wi-Fi, Audio, & daemon inti (`netd`, `audioserver`, `cameraserver`, `wificond`, `rild`, `bluetooth`, `nfc`)

## 2. Daftar Patch Aktif (Synced & Idempotent di `DumbOS-ROM/device_hammerhead_patches`)
- `vendor_dumbos/0001-prebuilt-remove-unsupported-preprocessed-property-on.patch`
- `vendor_dumbos/0002-config-drop-PRODUCT_COPY_FILES-fonts.xml-installed-v.patch`
- `vendor_dumbos/0003-DumbLauncher-add-missing-recents_hint-string.patch`
- `vendor_dumbos/0004-prebuilt-drop-fonts.xml-from-SimpleKeyboard-override.patch`
- `frameworks_base/0001-fonts-use-DumbOS-fonts.xml-OnePlus-Slate.patch`
- `frameworks_base/0002-WallpaperManager-guard-null-sGlobals-in-lockScreenWa.patch`
- `frameworks_av/0001-camera-match-OutputConfiguration-parceling-with-A13-.patch`
- `frameworks_av/0002-camera-match-CaptureRequest-userTag-parceling-with-A.patch`
- `external_libjpeg-turbo/0001-libjpeg-add-sdk_version-current.patch`
- `device_lge_hammerhead/0001-hammerhead-avoid-timekeep-collision-with-hardware-so.patch`
- `vendor_partner_gms/0001-GmsCore-fix-zip2zip-glob-pattern-for-A13.patch`
- `packages_providers_ContactsProvider/0001-SelectionBuilder-use-OPTION_NONE-when-OPTION_CHECK_B.patch`
- `packages_services_Telephony/0001-PhoneInterfaceManager-inline-SHELL_UID-check-when-Te.patch`
- `packages_apps_Settings/0001-HighlightablePreferenceGroupAdapter-import-androidx..patch`
- `packages_apps_Settings/0002-Settings-adapt-security-patch-calls-to-frameworks_ba.patch`

## 3. Issue Terbuka / Keterbatasan Diketahui
- 2 warning telemetri `ICameraServiceProxy` (`W Binder: unread size: 268`) non-fatal di `system_server` (tidak memengaruhi fungsi kamera).
- `cg2_bpf` / `BpfNetworkStats` AVC/error normal pada kernel `3.4.x` legacy tanpa cgroups v2 / eBPF.

## 4. Hipotesis yang Sudah Digugurkan (Ruled-Out)
- Menonaktifkan `fonts.xml` di `frameworks/base/data/fonts/Android.bp` gagal karena `fonts.xml` diwajibkan oleh `PRODUCT_PACKAGES`; diganti dengan menimpa `frameworks/base/data/fonts/fonts.xml` dan menghapus `"fonts.xml"` dari `SimpleKeyboard` `overrides`.

## 5. Bukti Audit Terakhir
- **Audit Logcat (15.837 baris):** `0` `FATAL EXCEPTION`, `0` `ANR`, `0` `SIGSEGV/SIGABRT`.
- **Final Clean Full Build (`mka bacon -j64`):** `BACON_RC=0` (`01:19:39`), menyertakan fix `dumbos-setup` (`6aad393`: membiarkan `com.android.sdksandbox` aktif untuk 2nd+ reboot).
