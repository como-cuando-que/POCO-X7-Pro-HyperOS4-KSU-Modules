🌐 **Language / Idioma:** [Español](./README.md) | **English**

# KernelSU Next Modules for POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (Android 17)

Collection of custom **KernelSU Next** modules built and verified on the **POCO X7 Pro (`rodin_eea`)** running **HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)** with stock or **EVONIX 4.6.1** kernel.

- **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
- **Flashable `.zip` Downloads:** [GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)
- **Main Debloat & Optimization Guide:** [POCO-X7-Pro-HyperOS4-Debloat-Optimize](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize)
- **Full Changelog:** [CHANGELOG.md](./CHANGELOG.md)

> [!NOTE]
> Each module folder holds the **complete uncompressed module files** (`module.prop`, scripts, permissions, and APKs) along with its `CHANGELOG.md` for transparency and auditing. Ready-to-flash `.zip` packages for **KernelSU Next** are published under **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)**.

---

## Included Modules

| Module | ID | Version | `.zip` Download (Releases) | Files / Changelog | Size | SHA-256 |
|---|---|---|---|---|---|---|
| **Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)** | `xiaomi_dialer_mms_hos4_eea` | `v1.1-HOS4` | [Release `dialer-v1.1-HOS4`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.1-HOS4) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/dialer-v1.1-HOS4/Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip) | [Folder](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md) | `37,597,246 B` (~35.9 MiB) | `0419145917c2e24d06e1e4f2d4630e17998ddf1f80cf663288ea0675c9743d20` |
| **HyperOS 4 Flagship Visual Unlock (`rodin`)** | `hos4_flagship_visual_rodin` | `v1.1` | [Release `visual-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v1.1) · [Direct `.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/visual-v1.1/HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip) | [Folder](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md) | `2,954 B` (~2.9 KB) | `edf24fd5a9dd38a0e923b847617926595bc13288a94c25e122ef397590c36611` |

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

Safely and reversibly replaces Google telephony apps with official signed Xiaomi Dialer, InCallUI (with native call recording), and Messages APKs, fully compliant with Android 17's `enforce` `privapp-permissions` policy.

### What it includes
- Systemlessly mounts in `/system_ext/priv-app`:
  - `MiuiContacts` (`com.android.contacts` `18.30.00.75`)
  - `MiuiInCallUI` (`com.android.incallui` `40.01.63` with Call Recorder)
  - `MiuiMms` (`com.android.mms` `18.0.0.54-gl`)
- Ships `privapp-permissions-xiaomi-dialer-eea.xml` with all **65 `signature|privileged` permissions** required by Android 17 (`0` `privapp` errors).
- **Safety guard (`service.sh`):** after boot completes, verifies that all 3 Xiaomi packages mounted properly before uninstalling (for user `0`) `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`, and `com.android.phone.cust.overlay.miui`, and automatically sets Xiaomi as the default `DIALER` and `SMS` role holders.
- **Automatic rollback (`uninstall.sh`):** on uninstall + reboot, clears `package_cache` for the 3 Xiaomi apps and automatically restores all 4 Google telephony packages and default roles.

📂 Module folder: [Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/)

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

Unlocks the native flagship visual engine already compiled inside HyperOS 4 EEA (`libhwui.so`, `framework.jar`, `MiuiSystemUI`, `MIUISystemUIPlugin`, and `Settings`) by injecting only **8 non-persistent properties** via `resetprop -n` in `post-fs-data.sh`. **Zero system files, kernel parameters, or RAM/ZRAM policies are modified.**

### What it enables (**Level 1 + Safe Level 2**)

**Level 1 — HyperOS 4 Visual Engine:**
- **Advanced Textures** (`persist.sys.background_blur_supported=true`, `persist.sys.background_blur_status_default=true`): real-time Gaussian and gradient blur + native toggle under *Settings → Display & brightness → Advanced textures*.
- **Liquid Glass / Bionic Material** (`persist.sys.bionic_material_supported=true`): native GPU refraction (`drawRectMiGlass` in `libhwui.so`) + **Classic / Transparent** material style picker in Settings.
- **HyperOS 4 visual release** (`persist.sys.advanced_visual_release=5`): enables `GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, Control Center `MiBackgroundStyle` v5, *Boost Blur*, and curved popup animations.

**Safe Level 2 — Computility-gated features (RAM & kernel untouched):**
- `persist.sys.computility.cpulevel=5` & `gpulevel=5` (`HIGH`): enables the animated **AGSL GPU music shader** in the media player / Super Island.
- `persist.sys.computilityV2.gpulevel=3` & `devicelevel=3` (`HIGH_V2`): unlocks **lockscreen Variable Fonts**, smooth **freeform window rotation animations**, MediaTek high-tier `bloom_stroke` shader profile, and up to **20 lockscreen notifications**.
- **Left stock:** `persist.sys.computilityV2.cpulevel` stays at stock `2` (`UnifiedMemoryUtils` / RAM / ZRAM completely untouched), and freeform HWUI shadows remain stock (`false`).
- **Zero-trace uninstall (`uninstall.sh`):** removes any persistent keys written by the system/launcher and clears `background_blur_enable`, `material_style`, and `material_style_selected` from `Settings.Secure` on next boot.

📂 Module folder: [HyperOS4_Flagship_Visual_Unlock_rodin/](./HyperOS4_Flagship_Visual_Unlock_rodin/)

---

## Requirements & Installation

1. **Requirements:** POCO X7 Pro (`rodin_eea`) on **HyperOS 4 EEA (Android 17)** with **KernelSU Next** (**Hybrid Mount** recommended for `/system_ext` modules).
2. Download the desired module `.zip` and copy it to your phone (e.g., `/sdcard/Documents/`).
3. Open **KernelSU Next → Modules → Install** and select the `.zip`.
4. **Reboot** your device.
5. *(Flagship Visual Unlock only)* Go to **Settings → Display & brightness → Advanced textures** to switch between **Transparent (Liquid Glass)** and **Classic**.

### Uninstallation
Uninstall the module in **KernelSU Next → Modules** and reboot. Both modules ship an `uninstall.sh` script to cleanly restore stock state automatically.
