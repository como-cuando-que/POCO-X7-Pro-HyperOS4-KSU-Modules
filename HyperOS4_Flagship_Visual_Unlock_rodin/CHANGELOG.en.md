> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Flagship Visual Unlock (`rodin`)

* **Module ID:** `hos4_flagship_visual_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target:** POCO X7 Pro (`rodin_eea` / `rodin_global`) — HyperOS 4 (`OS4.0.1.0.XOJEUXM` / `OS4.0.2.0.XOJMIXM`, Android 17 / SDK 37)
* **Latest Release:** [visual-v2.0.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · **Previous:** [visual-v2.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0)

---

## `v2.0.1` (`versionCode=201`)

### Critical Hotfix
* **Completely removed `resetprop -p -d` and `--delete` from `post-fs-data.sh`, `visualctl.sh`, and `uninstall.sh`:**
  * Turning off toggles such as `BLUR=0` or `LIQUID_GLASS=0` caused `ksud resetprop -p -d` to rewrite `/data/property/persistent_properties` with `0666` permissions on KernelSU Next `v3.4.2` / Android 17, making `init` discard unrelated persistent properties (`persist.miui.extm.enable=0`, `persist.traced.enable=0`, `persist.security.adbinstall=1`, etc.).
  * `post-fs-data.sh` now performs memory-only overrides exclusively via **`resetprop -n`**, while `visualctl.sh` and `cleanup_hos4_visual_once.sh` (`uninstall.sh`) update persistent properties strictly through **Android's native `setprop`** (atomic via `init`, preserving `/data/property/persistent_properties` at `0600`).
* **WebUI (`webroot/index.html`):** also flags `BLUR`, `LIQUID_GLASS`, and `VISUAL_GEN5` as reboot-pending when changed during the current session and updates the `VISUAL_GEN5` OFF label (`advanced_visual_release=0`).

### Integrity
* **File:** `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip` (`17,211 B`)
* **SHA-256:** `ab1478a290bca1ac853267b1749879f2e84fd5f0c086a6d05a3d2219f1c53192`

---

## `v2.0` (`versionCode=200`)

### What's New & Changes
* **Native KernelSU Next WebUI (`webroot/index.html`):**
  * Individually toggle **8 switches** grouped into **Flagship Visual Engine** (5 enabled by default) and **Advanced / Experimental Options** (3 disabled by default).
  * Every card explicitly explains **what is enabled when turned ON** and **what is disabled / restored to stock when turned OFF**, alongside live `getprop` values and status (`Active in system` / `Stock in system` / `Reboot pending`).
  * Includes **3 one-tap presets** (**Recommended 5/8**, **Enable All 8/8**, **All Stock 0/8**), **ES/EN** toggle, automatic light/dark theme, and a reboot button.
* **Unified Backend (`visualctl.sh`) & Persistent Config (`/data/adb/hos4_visual_unlock/config.conf`):**
  * Preserves user choices across module updates.
  * Added **3 optional advanced toggles** (disabled by default):
    1. `COMPUTILITY_V2_CPU`: raises `persist.sys.computilityV2.cpulevel` to `3` (Ultra-tier `UnifiedMemoryUtils` RAM/ZRAM thresholds).
    2. `FREEFORM_SHADOW`: sets `persist.sys.device.freeform_hwui_shadow_supported=true` in persistent properties before `SystemUI` starts (fixes the `v1.0` limitation where `load_persist_props` overwrote `post-fs-data`).
    3. `FREEFORM_CORNER`: sets `persist.sys.device.freeform_hwui_corner_supported=true` (HWUI rounded corners in `MultiTaskingCornerShadowController`).
  * Dynamic `module.prop` description counter, console summary in `action.sh`, post-boot sync in `service.sh`, and zero-trace cleanup in `uninstall.sh`.
* **Live-verified (`OS4.0.2.0.XOJMIXM`, `rodin_global`):** default `5/8` profile active (`advanced_visual_release=6`, `computility=5/5`, `computilityV2=3/3/2`), `visualctl.sh` (`status`, `set`, `preset`) validated with valid JSON, `SELinux=Enforcing`, `0` tombstones, `0` ANRs, and `0` (`E`/`F`) crashes.

### Integrity
* **File:** `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.zip` (`17,522 B`)
* **SHA-256:** `a54edce4f9be904679c47536fd0a4def49004863626468fd7a6292207d5d7d95`

---

## `v1.1` (`versionCode=110`)

### What's New & Changes
* **Removed `persist.sys.device.freeform_hwui_shadow_supported`:** dropped from `post-fs-data.sh` to keep floating windows without extra HWUI shadows (stock `false`) and eliminate ineffective `post-fs-data` overrides.
* **Zero-trace uninstallation (`uninstall.sh`):** added removal of `persist.sys.background_blur_setting` from `/data/property/persistent_properties` (written by the launcher when the effect is enabled), alongside `background_blur_supported`, `background_blur_status_default`, `advanced_visual_release`, `bionic_material_supported`, and `Settings.Secure` cleanup.
* **Metadata, authorship & packaging:**
  * Updated `module.prop` description and `customize.sh` output to accurately reflect the **8 active properties** (removing references to `AssisRThread` and HWUI shadows).
  * Updated `author=como-cuando-que & Antigravity` in `module.prop` and versioned archive naming (`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`).
* **Live-verified on device (`OS4.0.1.0.XOJEUXM`):** `isBionicsEnabled=true`, `blurFeatureSupportedOnDevice=true`, `computilityLevel=2025-5`, `computilityV2.cpulevel=2` (stock), **native Stacked Recents (`task_stack_view_layout_style = 2`) unlocked directly on stock POCO Launcher (`8.01.02.9248`)**, `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

### Integrity
* **File:** `HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip` (`2,954 B`)
* **SHA-256:** `edf24fd5a9dd38a0e923b847617926595bc13288a94c25e122ef397590c36611`

---

## `v1.0` (`versionCode=100`)

### Initial Release
* Initial KernelSU Next module using non-persistent property injection (`resetprop -n` in `post-fs-data.sh`, modifying zero system files or partitions).
* **Level 1 — HyperOS 4 Visual Engine:**
  * `persist.sys.background_blur_supported=true` and `persist.sys.background_blur_status_default=true` (Advanced Textures + gradient blur).
  * `persist.sys.advanced_visual_release=5` (`GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, Control Center `MiBackgroundStyle` v5, *Boost Blur*, and curved popup animations).
  * `persist.sys.bionic_material_supported=true` (Liquid Glass / Bionic Material with native GPU refraction in `libhwui.so` and **Classic / Transparent** picker in Settings).
* **Safe Level 2 — Computility-gated features (RAM/ZRAM & kernel untouched):**
  * `persist.sys.computility.cpulevel=5` and `gpulevel=5` (`HIGH`: animated AGSL GPU music shader in the media player / Super Island).
  * `persist.sys.computilityV2.gpulevel=3` and `devicelevel=3` (`HIGH_V2`: lockscreen Variable Fonts, smooth freeform window rotation animations, MediaTek high-tier `bloom_stroke` shader profile, and up to 20 lockscreen notifications).
  * `persist.sys.computilityV2.cpulevel` kept at stock `2` so `UnifiedMemoryUtils` (RAM/ZRAM management) remains untouched.
* **Clean uninstallation (`uninstall.sh`):** property cleanup plus a self-deleting one-shot script to clear `background_blur_enable`, `material_style`, and `material_style_selected` from `Settings.Secure`.
* Experimentally included `persist.sys.device.freeform_hwui_shadow_supported=true` (removed in `v1.1`).
