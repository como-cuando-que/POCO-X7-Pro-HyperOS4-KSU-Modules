> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

* **ID del módulo:** `hyperos_rust_launcher_mod`
* **Autor original:** **🅺🅰🆂🅷🅸 / Mods Center** ([GitLab — `mods-center/HyperOS-Rust-Launcher-Mod`](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod) · [Telegram — Mods Center](https://t.me/kashis_cringey_stuffs))
* **Fix de compatibilidad POCO:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Release actual:** [rustlauncher-v1.4-poco](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco)

> [!NOTE]
> **Créditos:** Todo el trabajo de parcheo del launcher (`MiuiHome.apk`, `libkashidock.so` y `HyperLauncherExt.apk`) pertenece íntegramente a **🅺🅰🆂🅷🅸 / Mods Center** ([GitLab oficial](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)). Esta publicación conserva intactos todos sus binarios originales y añade únicamente el fix de instalación automática para dispositivos **POCO** en **Android 17 (`enforce`)**.

> [!TIP]
> **¿Quieres Super Widgets / widgets de HyperOS?** Se recomienda instalar junto con **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** y elegir **`App Vault MIUI`** dentro de **HyperLauncherExt → Selector de widgets (App Vault)** (reiniciando el launcher después).

---

## `v1.4-poco` (`versionCode=6`)

### Novedades y cambios (sobre `v1.4` original de Mods Center)
* **Fix automático para dispositivos POCO integrado en `customize.sh` (sin ejecutar scripts externos tras flashear):**
  * Detecta dispositivos POCO (`/product/priv-app/MiLauncherGlobal`, `ro.miui.product.home=com.mi.android.globallauncher` o marca `POCO`, incluso al migrar directamente desde `hos4_official_launcher_rodin`).
  * Verifica y bloquea conflictos si `hos4_official_launcher_rodin` está activo.
  * Retira cualquier actualización previa de POCO Launcher en `/data/app/` (`pm uninstall-system-updates com.mi.android.globallauncher`).
  * Crea automáticamente `system.prop` con `ro.miui.product.home=com.miui.home`.
  * Crea el whiteout no destructivo de `/product/priv-app/MiLauncherGlobal` (`.remove` en **Hybrid Mount** / `mknod c 0 0` en OverlayFS estándar).
  * Amplía la limpieza de `/data/system/package_cache` para incluir `*MiLauncherGlobal*`.
* **Permisos Android 17 (`enforce`):** añadidos `com.mi.appfinder.normal.permission.FINDER_ACCESS` y `miui.permission.MIUI_FREEFORM_WINDOW` en `privapp-permissions-com.miui.home-mod.xml`.
* **Rol `HOME` y reversión limpia (`service.sh` + `uninstall.sh`):** asegura `android.app.role.HOME = com.miui.home` tras arrancar; al desinstalar limpia `package_cache` (incluido `*MiLauncherGlobal*`) y restaura automáticamente `HOME = com.mi.android.globallauncher` (POCO Launcher).
* **Requisitos:** requiere **Hybrid Mount** («Desmontar módulos por defecto» desactivado) y **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)** instalado y reiniciado previamente. **No instalar junto con `HyperOS 4 Official Launcher for POCO`.**

### Integridad
* **Archivo:** `HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip` (`37,207,968 B`)
* **SHA-256:** `6f72f2bd907f251dc5ec6b49ec0b7f1e17aa88bf436ac7648273a4f2e8504155`
