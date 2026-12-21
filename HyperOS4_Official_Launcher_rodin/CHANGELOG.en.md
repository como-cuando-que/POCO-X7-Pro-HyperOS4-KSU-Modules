> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Official Launcher for POCO (`rodin`)

* **Module ID:** `hos4_official_launcher_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity** *(official Xiaomi signed APK)*
* **Target Environment:** POCO X7 Pro (`rodin_global` / `rodin_eea`) — HyperOS 4 (`OS4.0.2.0.XOJMIXM` / `OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [launcher-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.1) *(previous: [launcher-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.0))*

---

## `v1.1` (`versionCode=110`)

### New & Changed
* **Official HyperOS 4 Launcher (`com.miui.home`) upgrade:** updated from `RELEASE-8.01.03.330-261102-11241730-R` (`801030330`) to **`RELEASE-8.01.03.1383-261207-12101349-R`** (`versionCode=801031383`, `63,782,756 B`, SHA-256 `d3237f513c8002f4d5b617ea8ba381afe2ae501aa397540132911ea06c392030`, `minSdk=35`, `targetSdk=36`, `hyperos.rustruntime.v5`, 4 uncompressed `arm64-v8a` native libs, 80+ locales including Spanish/English/Chinese).
* **Cryptographic verification:** official Xiaomi platform cert identical to `v1.0` and stock `MiLauncherGlobal.apk` (`E=miui@xiaomi.com, CN=MIUI, O=Xiaomi`, SHA-1 `7B6DC7079C34739CE81159719FB5EB61D2A03225`), `944/944` `MANIFEST.MF` hashes valid, valid PKCS#7 signature, and intact APK Signing Block v2/v3 (does **not** require `DisableApkVerification`).
* **Permissions audit against live `OS4.0.2.0.XOJMIXM`:** `+2` new non-privileged permissions (`com.xiaomi.permission.BIND_CONTINUITY_SERVICE` `normal` and `com.android.quicksearchbox.permission.FULLSCREEN_GESTURE_EXIT`), `0` missing privileged permissions (42-entry `privapp-permissions-com.miui.home.xml` remains complete).
* **Clean upgrade in `customize.sh`:** added `/data/dalvik-cache/arm64/*MiuiHome*` cleanup alongside `package_cache` to prevent stale ART/ODEX cache when upgrading in-place from `v1.0`.
* **Live-verified on `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`:** `ro.miui.product.home = com.miui.home`, `HOME = com.miui.home`, `com.miui.home` running (`versionCode=801031383`, `PRIVILEGED PRODUCT`), `/product/priv-app/MiLauncherGlobal` cleanly hidden, `78` install permissions granted (`0` denied), `whiteouts=3, opaque=0`, `degraded=false`, `SELinux=Enforcing`, `0` `privapp` errors, `0` crashes, and `0` tombstones.

### Integrity
* **File:** `HyperOS4_Official_Launcher_rodin_v1.1.zip` (`30,114,319 B`)
* **SHA-256:** `ff872e0120b3a90b7b96c84f086a23586b735d1575957de191f350f561b45872`

---

## `v1.0` (`versionCode=100`)

### New & Changed
* **Initial release:** cleanly and reversibly replaces POCO Launcher (`com.mi.android.globallauncher`) with the **unmodified official HyperOS 4 Launcher** (`com.miui.home` **`RELEASE-8.01.03.330-261102-11241730-R`**, `versionCode=801030330`, `minSdk=35`, `targetSdk=36`, uncompressed `arm64-v8a` native libs, `hyperos.rustruntime.v5`, Spanish/English/Chinese locales).
* **Official Xiaomi platform signature:** bit-for-bit identical signing certificate to stock `MiLauncherGlobal.apk` (`CN=MIUI, O=Xiaomi`), so it does **not** require `DisableApkVerification`.
* **Native POCO (`rodin`) compatibility:**
  * `system.prop`: sets `ro.miui.product.home=com.miui.home` for navigation gestures, Recents, and the `HOME` role.
  * `customize.sh`: validates `hyperos.rustruntime.v5`, aborts cleanly if a conflicting launcher module (`hyperos_rust_launcher_mod` or `miui_launcher_mod`) is active, creates a non-destructive whiteout for `/product/priv-app/MiLauncherGlobal` (`.remove` for Hybrid Mount / `mknod c 0 0` for standard OverlayFS), removes any `/data/app/` update of POCO Launcher, and purges `package_cache`.
  * `privapp-permissions-com.miui.home.xml`: **42 privileged permissions** audited live against `OS4.0.1.0.XOJEUXM` (`36` active — including `FINDER_ACCESS` and `MIUI_FREEFORM_WINDOW` — plus `6` optional MIUI app permissions).
* **`HOME` role & 100 % reversible rollback (`service.sh` + `uninstall.sh`):** ensures `android.app.role.HOME = com.miui.home` after boot; uninstalling clears `package_cache` and automatically restores `com.mi.android.globallauncher` (POCO Launcher) with your original layout intact.
* **Live-verified on `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`):** `ro.miui.product.home = com.miui.home`, `HOME = com.miui.home`, `/product/priv-app/MiLauncherGlobal` cleanly hidden, `78` permissions granted (`0` privileged/signature permissions denied), `Hybrid Mount` in `overlay` mode (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` `privapp` errors, `0` crashes, and `0` tombstones.

### Integrity
* **File:** `HyperOS4_Official_Launcher_rodin_v1.0.zip` (`29,097,558 B`)
* **SHA-256:** `f929ff3326e24907a125b8279366f3fbe91a9ed952c8fd18a2841aa3e8efe005`
