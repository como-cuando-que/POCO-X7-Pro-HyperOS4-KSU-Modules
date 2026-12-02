> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

* **Module ID:** `hyperos_rust_launcher_mod`
* **Original Author:** **🅺🅰🆂🅷🅸 / Mods Center** ([GitLab — `mods-center/HyperOS-Rust-Launcher-Mod`](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod) · [Telegram — Mods Center](https://t.me/kashis_cringey_stuffs))
* **POCO Compatibility Fix:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target Environment:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [rustlauncher-v1.4-poco](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco)

> [!NOTE]
> **Credits:** All launcher patching work (`MiuiHome.apk`, `libkashidock.so`, and `HyperLauncherExt.apk`) belongs entirely to **🅺🅰🆂🅷🅸 / Mods Center** ([official GitLab repository](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)). This build keeps all upstream binaries untouched and adds only the automatic install-time compatibility fix for **POCO** devices on **Android 17 (`enforce`)**.

> [!TIP]
> **Want HyperOS / MIUI Super Widgets?** Pair this module with **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** and select **`MIUI App Vault`** under **HyperLauncherExt → Widget picker (App Vault)** (then restart the launcher).

---

## `v1.4-poco` (`versionCode=6`)

### New & Changed (on top of upstream Mods Center `v1.4`)
* **Built-in automatic POCO fix inside `customize.sh` (no post-install script required):**
  * Automatically detects POCO devices (`/product/priv-app/MiLauncherGlobal`, `ro.miui.product.home=com.mi.android.globallauncher`, or `POCO` brand — even when migrating directly from `hos4_official_launcher_rodin`).
  * Aborts cleanly on conflict if `hos4_official_launcher_rodin` is still enabled.
  * Removes any prior `/data/app/` update of POCO Launcher (`pm uninstall-system-updates com.mi.android.globallauncher`).
  * Automatically generates `system.prop` with `ro.miui.product.home=com.miui.home`.
  * Creates a non-destructive whiteout for `/product/priv-app/MiLauncherGlobal` (`.remove` on **Hybrid Mount** / `mknod c 0 0` on standard OverlayFS).
  * Expands `/data/system/package_cache` cleanup to include `*MiLauncherGlobal*`.
* **Android 17 (`enforce`) permissions:** added `com.mi.appfinder.normal.permission.FINDER_ACCESS` and `miui.permission.MIUI_FREEFORM_WINDOW` to `privapp-permissions-com.miui.home-mod.xml`.
* **`HOME` role & clean rollback (`service.sh` + `uninstall.sh`):** ensures `android.app.role.HOME = com.miui.home` after boot; uninstalling purges `package_cache` (including `*MiLauncherGlobal*`) and automatically restores `HOME = com.mi.android.globallauncher` (POCO Launcher).
* **Requirements:** requires **Hybrid Mount** («Unmount modules by default» disabled) and **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)** installed and rebooted beforehand. **Do not install alongside `HyperOS 4 Official Launcher for POCO`.**

### Integrity
* **File:** `HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip` (`37,207,968 B`)
* **SHA-256:** `6f72f2bd907f251dc5ec6b49ec0b7f1e17aa88bf436ac7648273a4f2e8504155`
