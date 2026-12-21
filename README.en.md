> 🌐 [Español](README.md) | **English**

# KernelSU Next Modules for POCO X7 Pro (`rodin_eea` / `rodin_global`) — HyperOS 4 (Android 17)

Collection of custom **KernelSU Next** modules built and live-verified on the **POCO X7 Pro (`rodin_eea` / `rodin_global`)** running **HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`) & Global (`OS4.0.2.0.XOJMIXM`)** (Android 17 / SDK 37).

| Field | Details |
|---|---|
| **Device / Codename** | POCO X7 Pro (`rodin_eea` / `rodin_global` · `2412DPC0AG`) |
| **Verified Base ROM** | **HyperOS 4 EEA — `OS4.0.1.0.XOJEUXM`** & **Global — `OS4.0.2.0.XOJMIXM`** (Android 17 · SDK 37) |
| **Kernel / Root Manager** | Stock or **[EVONIX 4.6.1](https://github.com/NEESCHAL-3/EVONIX-Kernel/)** kernel ([`EVONIX-V4.6.1-HyperOS-KSU-SUSFS-rodin.zip`](https://github.com/NEESCHAL-3/EVONIX-Kernel/releases/download/v4.6.1/EVONIX-V4.6.1-HyperOS-KSU-SUSFS-rodin.zip)) · **[KernelSU Next](https://github.com/KernelSU-Next/KernelSU-Next)** (`v3.4.2`) |
| **Authors** | **[`como-cuando-que`](https://github.com/como-cuando-que)** & **Antigravity** |
| **Main Guide** | **[POCO-X7-Pro-HyperOS4-Debloat-Optimize](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize)** |
| **Downloads / History** | **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** · **[CHANGELOG.en.md](CHANGELOG.en.md)** |

> [!TIP]
> **Quick download (ready to flash):** grab the versioned `.zip` for each module from **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** and flash it in **KernelSU Next → Modules → Install**.

---

## Repository Structure

```text
POCO-X7-Pro-HyperOS4-KSU-Modules/
├── README.md                                        # Complete documentation in Spanish
├── README.en.md                                     # This documentation in English
├── CHANGELOG.md                                     # General changelog (Spanish)
├── CHANGELOG.en.md                                  # General changelog (English)
├── Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/        # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_Flagship_Visual_Unlock_rodin/           # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_90Hz_Unlock_rodin/                      # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_5_Notif_Icons_rodin/                    # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_SorryGoogle_Placeholders_rodin/         # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_Official_Launcher_rodin/                # Uncompressed files + CHANGELOG (ES/EN)
├── HyperOS4_RustLauncherMod_POCO_Fix/               # Uncompressed files + CHANGELOG (ES/EN)
└── HyperOS4_OptiHyperOS_AOSP_rodin/                 # Uncompressed files + CHANGELOG (ES/EN)
```

> [!NOTE]
> Each folder holds the **complete uncompressed module files** (`module.prop`, scripts, permissions, and APKs) along with its `CHANGELOG.md` / `CHANGELOG.en.md` for full transparency and auditing. Ready-to-flash `.zip` builds for **KernelSU Next** are published under **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)**.

---

## Included Modules

| # | Module (`id`) | Version | `.zip` Download (Releases) | Files / Changelog |
|---:|---|---|---|---|
| 1 | **Xiaomi Dialer, InCallUI & Messages** (`xiaomi_dialer_mms_hos4_eea`) | `v1.2-HOS4` | [Release `dialer-v1.2-HOS4`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.2-HOS4) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/dialer-v1.2-HOS4/Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.2-HOS4.zip) | [Folder](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.en.md) |
| 2 | **HyperOS 4 Flagship Visual Unlock (`rodin`)** (`hos4_flagship_visual_rodin`) | `v2.0.1` | [Release `visual-v2.0.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/visual-v2.0.1/HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip) | [Folder](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.en.md) |
| 3 | **HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)** (`hos4_90hz_unlock_rodin`) | `v1.0` | [Release `refresh90hz-v1.0`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/refresh90hz-v1.0/HyperOS4_90Hz_Unlock_rodin_v1.0.zip) | [Folder](./HyperOS4_90Hz_Unlock_rodin/) · [CHANGELOG](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.en.md) |
| 4 | **HyperOS 4 5 Notification Icons (`rodin`)** (`hos4_5_notif_icons_rodin`) | `v1.0` | [Release `notif5icons-v1.0`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/notif5icons-v1.0/HyperOS4_5_Notif_Icons_rodin_v1.0.zip) | [Folder](./HyperOS4_5_Notif_Icons_rodin/) · [CHANGELOG](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.en.md) |
| 5 | **HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI** (`hos4_sorry_google_placeholders`) | `v1.1` | [Release `sorrygoogle-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.1) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/sorrygoogle-v1.1/HyperOS4_SorryGoogle_Placeholders_rodin_v1.1.zip) | [Folder](./HyperOS4_SorryGoogle_Placeholders_rodin/) · [CHANGELOG](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.en.md) |
| 6 | **HyperOS 4 Official Launcher for POCO (`rodin`)** (`hos4_official_launcher_rodin`) | `v1.1` | [Release `launcher-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.1) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/launcher-v1.1/HyperOS4_Official_Launcher_rodin_v1.1.zip) | [Folder](./HyperOS4_Official_Launcher_rodin/) · [CHANGELOG](./HyperOS4_Official_Launcher_rodin/CHANGELOG.en.md) |
| 7 | **HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`** (`hyperos_rust_launcher_mod`) | `v1.4-poco` | [Release `rustlauncher-v1.4-poco`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/rustlauncher-v1.4-poco/HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip) | [Folder](./HyperOS4_RustLauncherMod_POCO_Fix/) · [CHANGELOG](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.en.md) |
| 8 | **HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)** (`opti_hyperos_rodin`) | `v2.3` | [Release `optihyperos-v2.3`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/optihyperos-v2.3/HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip) | [Folder](./HyperOS4_OptiHyperOS_AOSP_rodin/) · [CHANGELOG](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.en.md) |

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

Safely and reversibly replaces Google telephony apps with official signed Xiaomi Dialer, InCallUI (with native call recording), and Messages APKs, fully compliant with Android 17's `enforce` `privapp-permissions` policy.

* **Systemless mount in `/system_ext/priv-app/`** *(requires «Unmount modules by default» disabled + Hybrid Mount; does **not** require `DisableApkVerification`)*:
  * `MiuiContacts` (`com.android.contacts` `18.30.00.75`)
  * `MiuiInCallUI` (`com.android.incallui` `40.01.64` with Call Recorder)
  * `MiuiMms` (`com.android.mms` `18.0.0.54-gl`)
* **Android 17 permissions (`enforce`):** ships `privapp-permissions-xiaomi-dialer-eea.xml` with all **65 `signature|privileged` permissions** (`0` `privapp` errors).
* **Safety-guarded automation (`service.sh`):** after boot completes, verifies that all 3 Xiaomi packages mounted cleanly before uninstalling (for user `0`) `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`, and `com.android.phone.cust.overlay.miui`, and automatically assigns Xiaomi as the default `DIALER` and `SMS` role holders.
* **Automatic rollback (`uninstall.sh`):** on uninstall + reboot, clears `package_cache` for the 3 Xiaomi apps and automatically restores all 4 Google telephony packages and default roles.

📂 **Files & changes:** [Module folder](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG.en.md](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.en.md)

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

Unlocks the native flagship visual engine already compiled inside HyperOS 4 (`libhwui.so`, `framework.jar`, `MiuiSystemUI`, `MIUISystemUIPlugin`, and `Settings`) without modifying system files or the kernel *(requires neither `Hybrid Mount` nor `DisableApkVerification`)*, and introduces in **`v2.0`** a **native KernelSU Next WebUI (`webroot/index.html`)** to toggle every feature individually.

* **KernelSU Next WebUI (`visualctl.sh` + `/data/adb/hos4_visual_unlock/config.conf`):**
  * Presents **8 individual toggles** detailing explicitly **what each switch enables when ON** and **what it disables / restores to stock when OFF**, plus live `getprop` readout, **ES/EN** language switcher, auto light/dark theme, reboot button, and **3 quick presets** (**Recommended `5/8`**, **Enable All `8/8`**, **All Stock `0/8`**).
  * Persistent configuration survives module updates and dynamically updates the `[N/8 active]` counter in `module.prop`.
* **Group 1 — Flagship Visual Engine (`5` enabled by default · Recommended):**
  * **Advanced Textures (`BLUR`):** `persist.sys.background_blur_supported=true` + `background_blur_status_default=true` (real-time Gaussian blur + native Settings toggle).
  * **Liquid Glass / Bionic Material (`LIQUID_GLASS`):** `persist.sys.bionic_material_supported=true` (GPU `drawRectMiGlass` refraction + **Classic / Transparent** picker in Settings).
  * **HyperOS 4 Visual Release (`VISUAL_GEN5`):** `persist.sys.advanced_visual_release=6` (`GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle`, *Boost Blur*, and curved popups).
  * **Computility V1 HIGH (`COMPUTILITY_V1`):** `persist.sys.computility.cpulevel=5` & `gpulevel=5` (animated **AGSL** music GPU shader / Super Island + 3rd option in `getRecentsLayoutStyleNums`).
  * **Computility V2 Visual HIGH_V2 (`COMPUTILITY_V2_VISUAL`):** `persist.sys.computilityV2.gpulevel=3` & `devicelevel=3` (**native Stacked Recents on stock POCO Launcher**, lockscreen Variable Fonts, smooth floating-window rotation, high-tier MediaTek `bloom_stroke`, and up to 20 lockscreen notifications).
* **Group 2 — Advanced / Experimental Options (`3` disabled by default · Stock):**
  * **`COMPUTILITY_V2_CPU` (`persist.sys.computilityV2.cpulevel=3`):** shifts `UnifiedMemoryUtils` RAM/ZRAM thresholds to Ultra-tier values *(kept at stock `2` by default)*.
  * **`FREEFORM_SHADOW` (`persist.sys.device.freeform_hwui_shadow_supported=true`):** enables floating-window HWUI shadows via persistent property before `SystemUI` starts *(stock `false` by default)*.
  * **`FREEFORM_CORNER` (`persist.sys.device.freeform_hwui_corner_supported=true`):** enables floating-window HWUI rounded corners in `MultiTaskingCornerShadowController` *(stock `false` by default)*.
* **Boot sync & zero-trace uninstall (`service.sh` + `uninstall.sh` + `action.sh`):** clears disabled `Settings.Secure` flags (`BLUR`/`LIQUID_GLASS`) on boot, and removes `config.conf`, `persistent_properties` entries, and `Settings.Secure` keys cleanly on uninstall.

📂 **Files & changes:** [Module folder](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG.en.md](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.en.md)

---

## 3. HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

Unlocks the native **`90 Hz`** option alongside **`60 Hz`** and **`120 Hz`** under *Settings → Display & brightness → Refresh rate → Custom*, leveraging the POCO X7 Pro AMOLED panel's native `90.0 Hz` hardware mode (`id=4`, `hwcId=3`).

* **Dynamic install-time patching (`customize.sh`):** reads the device's live `/product/etc/device_features/rodin.xml` and inserts only `<item>90</item>` into `<integer-array name="fpsList">`, systemlessly mounted via OverlayFS/Hybrid Mount without modifying ROM partitions and staying forward-compatible with future HyperOS 4 updates *(requires «Unmount modules by default» disabled + Hybrid Mount; does **not** require `DisableApkVerification`)*.
* **Why `90 Hz`:** provides an `11.11 ms` GPU frame budget (`33 %` more headroom than `120 Hz` / `8.33 ms`), combining smooth animations with lower battery consumption.
* **Clean uninstallation (`uninstall.sh`):** automatically restores `120 Hz` on next boot if `90 Hz` was selected when uninstalling.

📂 **Files & changes:** [Module folder](./HyperOS4_90Hz_Unlock_rodin/) · [CHANGELOG.en.md](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.en.md)

---

## 4. HyperOS 4 5 Notification Icons (`rodin`)

Replaces the status bar notification icon limit options (`None / 1 / 3`) with **`1 icon` / `3 icons` / `5 icons`** under *Settings → Notifications & status bar → Customize icon display*.

* **Lightweight static RRO overlay (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`):** overrides only `notification_icon_counts_entries` and `notification_icon_counts_values` by resource name (`hasCode="false"`, zero edits to `Settings.apk` or `MiuiSystemUI.apk`; **77 native locales** and forward-compatible across future HyperOS 4 updates; requires «Unmount modules by default» disabled + Hybrid Mount; does **not** require `DisableApkVerification`).
* **Native `MiuiSystemUI` support:** leverages native `iconLimit=5` support in `NotificationIconObserver` and `NotificationIconContainer` without patching SystemUI, while keeping the exact 3-item array size (`1 / 3 / 5`) expected by `Settings.apk` to prevent crashes.
* **Clean uninstallation (`uninstall.sh`):** clears the overlay entry in `package_cache` and automatically restores `3 icons` on next boot if `5 icons` was active.

📂 **Files & changes:** [Module folder](./HyperOS4_5_Notif_Icons_rodin/) · [CHANGELOG.en.md](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.en.md)

---

## 5. HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI

Bundles all **3 empty placeholder APKs** from **[`rushiranpise/sorry-google` (`v6.7`)](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7)** (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permissions, `0` services/receivers) and, starting in **`v1.1`**, permanently hides **Play Auto Installs** (`android.autoinstalls.config.Xiaomi.model`):

* **Android Developer Verifier (`com.google.android.verifier` — preinstalled in `/product/priv-app/AndroidDeveloperVerifier/`):** removes any active Google Play update in `/data/app/` (`uninstall-system-updates`) on install, clears stale `package_cache`/`dalvik-cache`, hides stock `oat/` via whiteout (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS), and systemlessly mounts `verifier-release.apk` (`125,390 B`) *(with an automatic `mount --bind` fallback in `post-fs-data.sh` if no metamodule/Magisk is present; does **not** require `DisableApkVerification`)*.
* **Android System SafetyCore (`com.google.android.safetycore` — `/data/app/`):** automatically uninstalls any real Google-signed build and installs the `safetycore-release.apk` (`125,394 B`, `vc=99999`) placeholder.
* **Android System Key Verifier (`com.google.android.contactkeys` — `/data/app/`):** automatically uninstalls any real Google-signed build and installs the `contactkeys-release.apk` (`125,384 B`, `vc=99999`) placeholder.
* **Play Auto Installs (`android.autoinstalls.config.Xiaomi.model` — `/product/app/PlayAutoInstallStubApp/`):** from **`v1.1`**, removes the directory via **non-destructive whiteout** (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS, with automatic `mount --bind` fallback), preventing `PackageManager` from scanning it or Google Play Store from silently downloading `v1001` updates into `/data/app/`.
* **Boot verification (`service.sh`) & clean rollback (`uninstall.sh`):** verifies all 3 packages by SHA-256 and confirms `PlayAutoInstallStubApp` and `AndroidDeveloperVerifier/oat` remain hidden via whiteout on boot; uninstalling the module restores the stock `/product/` APKs and removes user-space placeholders (`safetycore` & `contactkeys`) only if their SHA-256 still matches `sorry-google v6.7`.

📂 **Files & changes:** [Module folder](./HyperOS4_SorryGoogle_Placeholders_rodin/) · [CHANGELOG.en.md](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.en.md) · **APK Credits:** [`rushiranpise/sorry-google`](https://github.com/rushiranpise/sorry-google)

---

## 6. HyperOS 4 Official Launcher for POCO (`rodin`)

Safely and reversibly replaces POCO Launcher (`com.mi.android.globallauncher`) with the **unmodified official Xiaomi-signed HyperOS 4 Launcher** (`com.miui.home` **`RELEASE-8.01.03.1383-261207-12101349-R`**) on POCO devices running HyperOS 4 *(do not install simultaneously alongside other launcher mods such as `hyperos_rust_launcher_mod`)*.

* **Official Xiaomi platform-signed APK:** systemlessly mounted at `/product/priv-app/MiuiHome/MiuiHome.apk` (`hyperos.rustruntime.v5`, Spanish/English/Chinese locales; requires «Unmount modules by default» disabled + Hybrid Mount; does **not** require `DisableApkVerification`).
* **Native POCO compatibility:** sets `ro.miui.product.home=com.miui.home` via `system.prop`, hides `/product/priv-app/MiLauncherGlobal` via non-destructive whiteout (`.remove` on Hybrid Mount / `mknod c 0 0` on standard OverlayFS), and removes any prior `/data/app/` update of POCO Launcher.
* **Android 17 (`enforce`) permissions:** ships `privapp-permissions-com.miui.home.xml` with all **42 live-verified privileged permissions** (`36` active including `FINDER_ACCESS` and `MIUI_FREEFORM_WINDOW`, plus `6` optional; `0` `privapp` errors).
* **Clean rollback (`uninstall.sh`):** purges `package_cache` and automatically restores the `HOME` role to POCO Launcher (`com.mi.android.globallauncher`) on reboot.

📂 **Files & changes:** [Module folder](./HyperOS4_Official_Launcher_rodin/) · [CHANGELOG.en.md](./HyperOS4_Official_Launcher_rodin/CHANGELOG.en.md)

---

## 7. HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

Ready-to-flash **POCO** edition of **HyperOS 4 Launcher Mod (Rust/Flutter)** by **🅺🅰🆂🅷🅸 / Mods Center** ([original GitLab repository](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod) · [Telegram — Mods Center](https://t.me/kashis_cringey_stuffs)), keeping all upstream binaries (`MiuiHome.apk`, `libkashidock.so`, and `HyperLauncherExt.apk`) untouched while bundling the automatic POCO & Android 17 fix directly into the installer so no external script is needed *(do not install simultaneously with `#6` `HyperOS 4 Official Launcher for POCO`)*.

* **Included from upstream by 🅺🅰🆂🅷🅸 / Mods Center:** native Dock, soft glass, customizable search, icons, enhanced Recents, and **HyperLauncherExt** with an App Vault selector (`MIUI App Vault` / `Global App Vault`) and widget unlocks.
* **Added by `[POCO Fix]` at install time (`customize.sh`):** auto-detects POCO devices, blocks conflicts with `hos4_official_launcher_rodin`, creates `system.prop` (`ro.miui.product.home=com.miui.home`), creates a non-destructive whiteout for `/product/priv-app/MiLauncherGlobal` (`.remove` on Hybrid Mount / `mknod c 0 0` on OverlayFS), removes `/data/app/` updates of POCO Launcher, appends `FINDER_ACCESS` and `MIUI_FREEFORM_WINDOW` to the Android 17 (`enforce`) `privapp-permissions` XML, and ensures/restores the `HOME` role on install and uninstall.
* **Recommended if you want HyperOS / MIUI Super Widgets:** install alongside **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** and pick **`MIUI App Vault`** under **HyperLauncherExt → Widget picker (App Vault)** (then restart the launcher).
* **Requirements:** requires «Unmount modules by default» disabled + **Hybrid Mount** + **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)** installed and rebooted beforehand.

📂 **Files & changes:** [Module folder](./HyperOS4_RustLauncherMod_POCO_Fix/) · [CHANGELOG.en.md](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.en.md) · **Original Author (GitLab):** [`mods-center/HyperOS-Rust-Launcher-Mod`](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)

---

## 8. HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

Systemless AOSP-clean efficiency module (**0 mounts in `/proc/mounts`, SUSFS-safe & EVONIX-safe**) with a **native KernelSU Next WebUI**, focused strictly on **RAM/LMKD/ZRAM, UFS I/O, CPU `uclamp`, Doze, and UI smoothness** with zero overlap against `POCO-X7-Pro-HyperOS4-Debloat-Optimize v1.4.1`.

* **Live-audited `system.prop` (`OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`):** tunes HyperOS 4's aggressive LMKD thresholds on 12 GB ZRAM (`psi_partial=100`, `psi_complete=700`, `thrashing_limit=100`, `decay=25`, `swap_free_low=10`, `ro.lmk.medium=700`, `ro.zram_backing_device_min_free_mb=1536` + live `lmkd_native` overrides), `systemuicompilerfilter=speed`, `heapstartsize=16m`, `madvise` 30 MB, `disable_linear_lookup=on`, `transaction_tracing=false`, `strictmode.disable=true`, `input.video_enabled=false`, `wifi.supplicant_scan_interval=120`, and anti-ad/log flags.
* **WebUI + `apply_profile.sh` (8 clean keys):** `balanced` / `battery` / `gaming` profiles, `TUNE_VM_ZRAM` (`page-cluster=0`, `swappiness`, `vfs=60`, `stat_interval=10`), `TUNE_IO` (`iostats=0`/`add_random=0`, preserving EVONIX **ADIOS/CPQ**), `TUNE_UCLAMP` (caps `background`/`system-background` only, leaving `top-app` to MTK PowerHAL), `TUNE_DOZE`, `DISABLE_PHANTOM_PROCS` + `cached_apps_freezer=enabled`, `FORCE_120HZ=0` (respects `is_smart_fps=1` & `90Hz`), and `THERMAL_SCONFIG=auto` (`-1` stock / `0` / `10`).
* **Clean rollback (`uninstall.sh` / `--restore-all`):** restores VM, `iostats`, `uclamp`, Doze, Phantom Procs, and refresh overrides to stock defaults; includes killswitch `/data/local/tmp/opti_hyperos_disable`.

📂 **Files & changes:** [Module folder](./HyperOS4_OptiHyperOS_AOSP_rodin/) · [CHANGELOG.en.md](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.en.md)

---

## 9. Quick Start & Uninstallation

### Installation
1. Download the module `.zip` from **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** and copy it to your phone (e.g., `/sdcard/Documents/`).
2. *(For **Xiaomi Dialer**, **90Hz Refresh Rate Unlock**, **5 Notification Icons**, **Official Launcher for POCO**, **Rust Launcher Mod `[POCO Fix]`**, and OverlayFS mounting of **Sorry Google Placeholders**)* Make sure **Unmount modules by default** is disabled in **KernelSU Next → Settings** and the **[Hybrid Mount](https://github.com/Hybrid-Mount/meta-hybrid_mount)** metamodule is installed and rebooted. *(For **Rust Launcher Mod `[POCO Fix]`**, also install and reboot **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)** beforehand.)*
3. Open **KernelSU Next → Modules → Install**, select the `.zip`, and **reboot** your phone.
4. *(If installing **Flagship Visual Unlock**)* Open **KernelSU Next → Modules → WebUI** on the module card if you want to customize any of the `8` toggles (defaults to **Recommended `5/8`**). Then open *Settings → Display & brightness → Advanced textures* to switch between **Transparent (Liquid Glass)** and **Classic**, and *Settings → Home screen → Arrange items in Recents* to pick **Stacked**.
5. *(If installing **90Hz Refresh Rate Unlock**)* Open *Settings → Display & brightness → Refresh rate → Custom* to choose between **60 / 90 / 120 Hz**.
6. *(If installing **5 Notification Icons**)* Open *Settings → Notifications & status bar → Customize icon display* to choose between **1 / 3 / 5 icons**.
7. *(If installing **Rust Launcher Mod `[POCO Fix]`** and you want Super Widgets)* Also install **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)**, open **HyperLauncherExt → Widget picker (App Vault) → `MIUI App Vault`**, and restart the launcher.

### Uninstallation
Uninstall the module from **KernelSU Next → Modules** and reboot. All 8 modules include `uninstall.sh` to automatically restore stock state.

---

## 10. Integrity (SHA-256)

| File (Releases) | Size | SHA-256 |
|---|---:|---|
| `Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.2-HOS4.zip` | `37,584,202 B` | `69e0ebce67469ed7694fb0f49566dc3e35fe5e19b0265b86787229695f8bab8a` |
| `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip` | `17,211 B` | `ab1478a290bca1ac853267b1749879f2e84fd5f0c086a6d05a3d2219f1c53192` |
| `HyperOS4_90Hz_Unlock_rodin_v1.0.zip` | `2,620 B` | `05d75db2326b956d1ede734460e54a96c14b2c06326c1ace36e4f4c0ad7cb00a` |
| `HyperOS4_5_Notif_Icons_rodin_v1.0.zip` | `9,083 B` | `e13f42561b4ec026780102884b9d7e1d04d501bbe98898c4d45d2376786165d2` |
| `HyperOS4_SorryGoogle_Placeholders_rodin_v1.1.zip` | `371,334 B` | `aa0e4c52a0a55a736dbf6a97c270747b216b3d566eb6e2a831d644de9103dfa3` |
| `HyperOS4_Official_Launcher_rodin_v1.1.zip` | `30,114,319 B` | `ff872e0120b3a90b7b96c84f086a23586b735d1575957de191f350f561b45872` |
| `HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip` | `37,207,968 B` | `6f72f2bd907f251dc5ec6b49ec0b7f1e17aa88bf436ac7648273a4f2e8504155` |
| `HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip` | `13,068 B` | `f19ae6371c09ac5694a53435aa8866e2ab39c67353e532e86ff5a6c77b5cf486` |
