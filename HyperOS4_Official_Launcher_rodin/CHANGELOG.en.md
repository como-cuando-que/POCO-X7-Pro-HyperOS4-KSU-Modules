> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Official Launcher for POCO (`rodin`)

* **Module ID:** `hos4_official_launcher_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity** *(official Xiaomi signed APK)*
* **Target Environment:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [launcher-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.0)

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
