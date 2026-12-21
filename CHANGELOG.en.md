> 🌐 [Español](CHANGELOG.md) | **English**

# General Changelog — KernelSU Next Modules (POCO X7 Pro / HyperOS 4 EEA)

* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Documentation:** [README.en.md](README.en.md) · **Downloads:** [GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

* **ID:** `xiaomi_dialer_mms_hos4_eea`
* **Latest Release:** [dialer-v1.2-HOS4](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.2-HOS4) · **Files:** [Folder](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · **Details:** [CHANGELOG.en.md](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.en.md)

### `v1.2-HOS4` (`versionCode=120`)
* Updated **`MiuiInCallUI`** (`com.android.incallui`) from `40.01.63` (`6074`) to **`40.01.64` (`6082`, `targetSdk 37`, official Xiaomi platform signature)** while keeping `MiuiContacts` (`18.30.00.75`) and `MiuiMms` (`18.0.0.54-gl`).
* Added automatic cleanup of stale `PackageManager` scan cache (`/data/system/package_cache`) inside `customize.sh` for clean in-place upgrades from earlier releases.
* Audited and live-verified on `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`): `20/20` `InCallUI` privileged permissions (`65` total) `granted=true`, `DIALER`/`SMS` roles set to Xiaomi, `4/4` Google telephony packages removed, `SELinux=Enforcing`, `0` `privapp` errors, and `0` crashes.

### `v1.1-HOS4` (`versionCode=110`)
* Added safety-guarded `service.sh`: verifies that all 3 Xiaomi packages (`com.android.contacts`, `com.android.incallui`, `com.android.mms`) mounted properly before uninstalling (for user `0`) Google telephony apps (`com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`) and `com.android.phone.cust.overlay.miui`, and automatically sets Xiaomi as default `DIALER` and `SMS` role holders.
* Added 100 % reversible `uninstall.sh`: clears `package_cache` for the 3 Xiaomi APKs and drops a self-deleting one-shot script (`/data/adb/service.d/restore_google_telephony_once.sh`) that automatically restores all 4 Google apps and roles on next boot (canceling itself if the module is reinstalled).
* Updated author to `como-cuando-que & Antigravity`, added versioned archive naming (`Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip`), and validated all scripts with Unix `LF` line endings (`sh -n` clean, `0755`/`0644` permissions).

### `v1.0-HOS4` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37).
* Systemless mount into `/system_ext/priv-app/` of the 3 official signed Xiaomi APKs: `MiuiContacts` (`18.30.00.75`), `MiuiInCallUI` (`40.01.63` with Call Recorder), and `MiuiMms` (`18.0.0.54-gl`).
* Included `privapp-permissions-xiaomi-dialer-eea.xml` with all 65 `signature|privileged` permissions for Android 17 (`enforce`), achieving `0` `privapp` errors.
* Required manual removal of Google telephony apps and manual `DIALER`/`SMS` role assignment after installation.

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

* **ID:** `hos4_flagship_visual_rodin`
* **Latest Release:** [visual-v2.0.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · **Files:** [Folder](./HyperOS4_Flagship_Visual_Unlock_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.en.md)

### `v2.0.1` (`versionCode=201`)
* **Critical hotfix (`persistent_properties`):** removed all `resetprop -p -d` and `--delete` calls from `post-fs-data.sh`, `visualctl.sh`, and `uninstall.sh` (on KernelSU Next `v3.4.2` / Android 17, it rewrote `/data/property/persistent_properties` with `0666` permissions, causing unrelated persistent properties like `extm`, `traced`, or `adbinstall` to be dropped). Replaced with memory-only `resetprop -n` + Android native `setprop`, keeping `0600` intact.
* Updated WebUI (`webroot/index.html`) reboot-pending indicator to cover `BLUR`, `LIQUID_GLASS`, and `VISUAL_GEN5`.

### `v2.0` (`versionCode=200`)
* Added a **native KernelSU Next WebUI** (`webroot/index.html`) + `visualctl.sh` backend and persistent config (`/data/adb/hos4_visual_unlock/config.conf`) to individually toggle **8 switches** (5 recommended default-ON + 3 optional default-OFF: `COMPUTILITY_V2_CPU`, `FREEFORM_SHADOW`, `FREEFORM_CORNER`), explicitly detailing what each switch enables and disables, with ES/EN toggle, auto light/dark theme, and 3 quick presets (`5/8`, `8/8`, `0/8`).
* Live-verified on `OS4.0.2.0.XOJMIXM` (`rodin_global`): `SELinux=Enforcing`, `0` tombstones, `0` ANRs, and `0` crashes.

### `v1.1` (`versionCode=110`)
* Removed `persist.sys.device.freeform_hwui_shadow_supported` from `post-fs-data.sh` (keeps floating windows without extra HWUI shadows, stock `false`).
* Improved `uninstall.sh`: added cleanup of `persist.sys.background_blur_setting` from `/data/property/persistent_properties` (created by the launcher when the mode is enabled), alongside the other visual keys and `Settings.Secure`.
* Updated `module.prop` description, `customize.sh` output, author (`como-cuando-que & Antigravity`), and versioned archive name (`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`) to match the exact 8 active properties.
* Live-verified post-reboot on `OS4.0.1.0.XOJEUXM`: `isBionicsEnabled=true`, `computilityLevel=2025-5`, **native Stacked Recents (`task_stack_view_layout_style = 2`) unlocked directly on stock POCO Launcher (`8.01.02.9248`)**, `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

### `v1.0` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* **Level 1:** enabled Advanced Textures (`background_blur_supported=true`, `background_blur_status_default=true`), HyperOS 4 visual generation (`advanced_visual_release=5`: `GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, Control Center `MiBackgroundStyle` v5, *Boost Blur*, and curved popup animations), and Liquid Glass / Bionic Material (`bionic_material_supported=true` + **Classic / Transparent** picker in Settings).
* **Safe Level 2:** raised `computility` V1 to `5/5` (`HIGH` → AGSL animated music GPU shader) and `computilityV2.gpulevel` / `devicelevel` to `3/3` (`HIGH_V2` → lockscreen Variable Fonts, smooth freeform rotation animations, MediaTek high-tier `bloom_stroke` profile, and up to 20 lockscreen notifications), keeping `computilityV2.cpulevel=2` (stock RAM/ZRAM) and kernel untouched.
* Non-persistent injection via `resetprop -n` in `post-fs-data.sh` + automatic cleanup in `uninstall.sh`.
* Experimentally included `persist.sys.device.freeform_hwui_shadow_supported=true` (removed in `v1.1`).

---

## 3. HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

* **ID:** `hos4_90hz_unlock_rodin`
* **Latest Release:** [refresh90hz-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0) · **Files:** [Folder](./HyperOS4_90Hz_Unlock_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.en.md)

### `v1.0` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* Dynamic install-time patching (`customize.sh`) of `/product/etc/device_features/rodin.xml` to insert `<item>90</item>` into `fpsList` (`120 / 90 / 60 Hz`), exposing the native **90 Hz** picker in *Settings → Display & brightness → Refresh rate → Custom* while remaining forward-compatible with future HyperOS 4 updates.
* Clean uninstallation (`uninstall.sh`): automatically restores `120 Hz` on next boot if `90 Hz` was active.

---

## 4. HyperOS 4 5 Notification Icons (`rodin`)

* **ID:** `hos4_5_notif_icons_rodin`
* **Latest Release:** [notif5icons-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0) · **Files:** [Folder](./HyperOS4_5_Notif_Icons_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.en.md)

### `v1.0` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* Lightweight static RRO overlay (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`, 77 native locales) targeting `com.android.settings` that replaces the notification icon limit options (`None / 1 / 3`) with **`1 icon` / `3 icons` / `5 icons`** (`["1", "3", "5"]`) without modifying `Settings.apk` or `MiuiSystemUI.apk`.
* Live-verified on `OS4.0.1.0.XOJEUXM`: `STATE_ENABLED` (`mPriority=61`), `iconLimit=5` active in `MiuiSystemUI`, `SELinux=Enforcing`, `0` crashes.
* Clean uninstallation (`uninstall.sh`): clears `package_cache` and automatically restores `3` on next boot if `5` was active.

---

## 5. HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI

* **ID:** `hos4_sorry_google_placeholders`
* **Latest Release:** [sorrygoogle-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.1) *(previous: [sorrygoogle-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.0))* · **Files:** [Folder](./HyperOS4_SorryGoogle_Placeholders_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.en.md)

### `v1.1` (`versionCode=110`)
* Added permanent **Play Auto Installs** (`android.autoinstalls.config.Xiaomi.model`) neutralization and `AndroidDeveloperVerifier/oat` hiding via **non-destructive whiteout** (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS, with automatic `mount --bind` fallback in `post-fs-data.sh`), cleaning `/data/app/*/*android.autoinstalls.config.Xiaomi.model*`, and verifying in `service.sh`.
* Clean rollback in `uninstall.sh` (clears `PlayAutoInstallStubApp` caches/data to restore the stock APK).
* Live-verified on `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`: `whiteouts=2, opaque=0`, `PlayAutoInstallStubApp` and `AndroidDeveloperVerifier/oat` absent in both root and non-root shells, `android.autoinstalls.config.Xiaomi.model` absent from `dumpsys`/`packages.list`/`package_cache`, `3/3` `sorry-google v6.7` placeholders (`vc=99999`) verified by exact SHA-256, `SELinux=Enforcing`, `0` `privapp` errors, and `0` crashes.

### `v1.0` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17), bundling all **3 empty placeholder APKs** from [`rushiranpise/sorry-google` **v6.7**](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7) (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permissions):
  * `com.google.android.verifier` (`/product/priv-app/AndroidDeveloperVerifier/`): removes any active Google Play update in `/data/app/` (`uninstall-system-updates`), clears `package_cache`/`dalvik-cache`, and mounts the placeholder via OverlayFS (`Hybrid Mount`, with automatic `mount --bind` fallback in `post-fs-data.sh` when no metamodule/Magisk is installed).
  * `com.google.android.safetycore` & `com.google.android.contactkeys` (`/data/app/`): automatically uninstalls any real Google-signed build and installs the `v6.7` (`vc=99999`) placeholders, with SHA-256 verification/self-healing in `service.sh`.
* Live-verified on `OS4.0.1.0.XOJEUXM`: all 3 packages active at `v6.7` (`vc=99999`, exact SHA-256 match), `Hybrid Mount` in `overlay` mode (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` running processes, `0` `privapp` errors, `0` crashes, and `0` tombstones.
* Clean uninstallation (`uninstall.sh`): clears caches/data for `AndroidDeveloperVerifier` (restoring the stock `/product/priv-app/` APK) and removes user-space placeholders (`safetycore` & `contactkeys`) only if their SHA-256 still matches `sorry-google v6.7`.

---

## 6. HyperOS 4 Official Launcher for POCO (`rodin`)

* **ID:** `hos4_official_launcher_rodin`
* **Latest Release:** [launcher-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.1) *(previous: [launcher-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.0))* · **Files:** [Folder](./HyperOS4_Official_Launcher_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_Official_Launcher_rodin/CHANGELOG.en.md)

### `v1.1` (`versionCode=110`)
* Updated unmodified official **`com.miui.home`** from `RELEASE-8.01.03.330-261102-11241730-R` (`801030330`) to **`RELEASE-8.01.03.1383-261207-12101349-R`** (`801031383`, `63,782,756 B`, official Xiaomi cert `CN=MIUI, O=Xiaomi` SHA-1 `7B6DC7079C34739CE81159719FB5EB61D2A03225`, `944/944` valid `MANIFEST.MF` hashes, `hyperos.rustruntime.v5`, 80+ locales).
* Audited against live `OS4.0.2.0.XOJMIXM`: `+2` non-privileged permissions (`BIND_CONTINUITY_SERVICE`, `FULLSCREEN_GESTURE_EXIT`), `0` missing privileged permissions (42-entry `privapp-permissions-com.miui.home.xml` remains complete).
* Added `/data/dalvik-cache/arm64/*MiuiHome*` cleanup in `customize.sh` for clean in-place upgrades from `v1.0`.
* Live-verified on `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`: `ro.miui.product.home = com.miui.home`, `HOME = com.miui.home`, `com.miui.home` running (`801031383`), `/product/priv-app/MiLauncherGlobal` hidden, `78` install permissions granted (`0` denied), `whiteouts=3, opaque=0`, `degraded=false`, `SELinux=Enforcing`, `0` `privapp` errors, `0` crashes, and `0` tombstones.

### `v1.0` (`versionCode=100`)
* Initial release for POCO X7 Pro (`rodin_eea`) on HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17), replacing POCO Launcher with the **unmodified official Xiaomi-signed HyperOS 4 Launcher** (`com.miui.home` **`RELEASE-8.01.03.330-261102-11241730-R`**, `hyperos.rustruntime.v5`, no `DisableApkVerification` required).
* Includes `system.prop` (`ro.miui.product.home=com.miui.home`), non-destructive whiteout for `/product/priv-app/MiLauncherGlobal` (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS), `42` Android 17 (`enforce`) `privapp-permissions` including `FINDER_ACCESS` and `MIUI_FREEFORM_WINDOW`, conflict detection, and `package_cache` cleanup.
* Live-verified on `OS4.0.1.0.XOJEUXM`: `HOME = com.miui.home`, `/product/priv-app/MiLauncherGlobal` hidden, `78` permissions granted (`0` privileged/signature permissions denied), `Hybrid Mount` in `overlay` mode (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` `privapp` errors, `0` crashes, and `0` tombstones.
* Clean uninstallation (`uninstall.sh`): purges `package_cache` and automatically restores the `HOME` role to POCO Launcher (`com.mi.android.globallauncher`) on reboot.

---

## 7. HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

* **ID:** `hyperos_rust_launcher_mod`
* **Original Author:** **🅺🅰🆂🅷🅸 / Mods Center** ([GitLab](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)) · **POCO Fix:** `como-cuando-que` & **Antigravity**
* **Latest Release:** [rustlauncher-v1.4-poco](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco) · **Files:** [Folder](./HyperOS4_RustLauncherMod_POCO_Fix/) · **Details:** [CHANGELOG.en.md](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.en.md)

### `v1.4-poco` (`versionCode=6`)
* Integrates the automatic POCO compatibility fix directly into upstream `v1.4` by **🅺🅰🆂🅷🅸 / Mods Center** without altering its binaries: automatic POCO detection, conflict guard against `hos4_official_launcher_rodin`, `system.prop` (`ro.miui.product.home=com.miui.home`), non-destructive `MiLauncherGlobal` whiteout (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS), Android 17 (`enforce`) `FINDER_ACCESS` & `MIUI_FREEFORM_WINDOW` permissions, `package_cache` cleanup, and automatic `HOME` role handling on install/uninstall.
* Recommended to pair with **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** (selecting `MIUI App Vault` in `HyperLauncherExt`) if you want Super Widgets.

---

## 8. HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

* **ID:** `opti_hyperos_rodin`
* **Latest Release:** [optihyperos-v2.3](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3) · **Files:** [Folder](./HyperOS4_OptiHyperOS_AOSP_rodin/) · **Details:** [CHANGELOG.en.md](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.en.md)

### `v2.3` (`versionCode=230`)
* Systemless AOSP-clean efficiency module (**0 mounts, SUSFS-safe & EVONIX-safe**) with a **native KernelSU Next WebUI** and zero overlap with `POCO-X7-Pro-HyperOS4-Debloat-Optimize v1.4.1`: live-audited LMKD/zRAM, VM (`page-cluster=0`, without `watermark_scale_factor`), UFS `iostats=0`/`add_random=0` (preserving ADIOS/CPQ), CPU `uclamp` (`background`/`system-background`; leaves `top-app` to MTK PowerHAL), Doze, Phantom Procs/Freezer, and optional `120Hz`/`sconfig`.
* Live-verified on `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`: `0` mounts (`OPTI_MOUNTS=0`, SUSFS-safe), 1:1 verified VM/LMKD/UFS `iostats=0` (ADIOS/CPQ intact)/`background` & `system-background` `uclamp.max`/Doze/Freezer, `SELinux=Enforcing`, and `0` errors.
