> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 Official Launcher for POCO (`rodin`)

* **ID del módulo:** `hos4_official_launcher_rodin`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity** *(APK oficial firmado por Xiaomi)*
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Release actual:** [launcher-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.0)

---

## `v1.0` (`versionCode=100`)

### Novedades y cambios
* **Lanzamiento inicial:** reemplaza de forma 100 % reversible POCO Launcher (`com.mi.android.globallauncher`) por **HyperOS 4 Launcher oficial sin modificar** (`com.miui.home` **`RELEASE-8.01.03.330-261102-11241730-R`**, `versionCode=801030330`, `minSdk=35`, `targetSdk=36`, librerías nativas `arm64-v8a` sin comprimir, `hyperos.rustruntime.v5`, idiomas español/inglés/chino).
* **Firma oficial de plataforma Xiaomi:** idéntica al certificado de `MiLauncherGlobal.apk` stock (`CN=MIUI, O=Xiaomi`), por lo que **no requiere `DisableApkVerification`**.
* **Compatibilidad nativa en POCO (`rodin`):**
  * `system.prop`: fija `ro.miui.product.home=com.miui.home` para gestos de navegación, Recientes y rol `HOME`.
  * `customize.sh`: valida `hyperos.rustruntime.v5`, bloquea instalaciones en conflicto si `hyperos_rust_launcher_mod` o `miui_launcher_mod` está activo, crea el whiteout no destructivo de `/product/priv-app/MiLauncherGlobal` (`.remove` para Hybrid Mount / `mknod c 0 0` en OverlayFS estándar), retira cualquier actualización previa de POCO Launcher en `/data/app/` y limpia `package_cache`.
  * `privapp-permissions-com.miui.home.xml`: **42 permisos privilegiados** verificados contra `OS4.0.1.0.XOJEUXM` (`36` activos — incluidos `FINDER_ACCESS` y `MIUI_FREEFORM_WINDOW` — más `6` opcionales).
* **Rol `HOME` y desinstalación 100 % reversible (`service.sh` + `uninstall.sh`):** asegura `android.app.role.HOME = com.miui.home` tras arrancar; al desinstalar limpia `package_cache` y restaura automáticamente `com.mi.android.globallauncher` (POCO Launcher) con tu escritorio previo intacto.
* **Verificado en vivo en `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`):** `ro.miui.product.home = com.miui.home`, `HOME = com.miui.home`, `/product/priv-app/MiLauncherGlobal` oculto limpiamente, `78` permisos concedidos (`0` permisos privilegiados/firma denegados), `Hybrid Mount` en modo `overlay` (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` errores `privapp`, `0` crashes y `0` tombstones.

### Integridad
* **Archivo:** `HyperOS4_Official_Launcher_rodin_v1.0.zip` (`29,097,558 B`)
* **SHA-256:** `f929ff3326e24907a125b8279366f3fbe91a9ed952c8fd18a2841aa3e8efe005`
