> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Flagship Visual Unlock (`rodin`)

* **Module ID:** `hos4_flagship_visual_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [visual-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v1.1)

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
