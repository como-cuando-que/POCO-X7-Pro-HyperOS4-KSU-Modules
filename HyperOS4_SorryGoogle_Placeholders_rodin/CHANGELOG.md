> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 Sorry Google Placeholders (`v6.7`)

* **ID del módulo:** `hos4_sorry_google_placeholders`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity** *(APKs placeholder por [`rushiranpise/sorry-google`](https://github.com/rushiranpise/sorry-google))*
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea` / `rodin_global`) — HyperOS 4 (`OS4.0.1.0.XOJEUXM` / `OS4.0.2.0.XOJMIXM`, Android 17 / SDK 37)
* **Release actual:** [sorrygoogle-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.1) *(anterior: [sorrygoogle-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.0))*

---

## `v1.1` (`versionCode=110`)

### Novedades y cambios
* **Bloqueo permanente de Play Auto Installs (`android.autoinstalls.config.Xiaomi.model`):**
  * Sustituye el directorio opaco por **whiteout no destructivo** (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS, con respaldo automático `mount --bind` en `post-fs-data.sh` cuando no hay metamódulo/Magisk) sobre `/product/app/PlayAutoInstallStubApp` y `/product/priv-app/AndroidDeveloperVerifier/oat`.
  * Elimina completamente `PlayAutoInstallStubApp` y `oat/` stock de `PackageManagerService` (evitando registros residuales en `packages.list` y avisos `DexOptHelperImpl`), e impide que **Google Play Store** vuelva a descargar la actualización `v1001` en `/data/app/` en segundo plano.
  * Limpia cualquier actualización residual en `/data/app/*/*android.autoinstalls.config.Xiaomi.model*`, fija `pai_selection_page_complete=1` y elimina `/data/miui/pai/pre_install.appsflyer` en `customize.sh`, `post-fs-data.sh` (primer arranque `v1.1`) y `service.sh`.
* **Verificación en el arranque (`service.sh`) y rollback (`uninstall.sh`):** comprueba que `/product/app/PlayAutoInstallStubApp` y `/product/priv-app/AndroidDeveloperVerifier/oat` permanezcan ocultos vía whiteout y añade limpieza de cachés/datos de `PlayAutoInstallStubApp` al desinstalar para restaurar limpiamente el APK stock de `/product/app/`.
* **Verificado en vivo en `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`:** `whiteouts=2, opaque=0`, `PlayAutoInstallStubApp` y `AndroidDeveloperVerifier/oat` ausentes tanto en root como en shell no-root, `android.autoinstalls.config.Xiaomi.model` ausente de `dumpsys`/`packages.list`/`package_cache`, `3/3` placeholders `sorry-google v6.7` (`vc=99999`) con SHA-256 exacto, `SELinux=Enforcing`, `0` procesos activos, `0` errores `privapp` y `0` crashes.

### Integridad
* **Archivo:** `HyperOS4_SorryGoogle_Placeholders_rodin_v1.1.zip` (`371,334 B`)
* **SHA-256:** `aa0e4c52a0a55a736dbf6a97c270747b216b3d566eb6e2a831d644de9103dfa3`

---

## `v1.0` (`versionCode=100`)

### Novedades y cambios
* **Lanzamiento inicial** unificando los **3 APKs placeholder vacíos** de [`rushiranpise/sorry-google` **v6.7**](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7) (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permisos, `0` servicios/receptores):
  1. **`com.google.android.verifier`** (`Android Developer Verifier` — `verifier-release.apk`, `125,390 B`): al ser app privilegiada preinstalada en `/product/priv-app/AndroidDeveloperVerifier/`, el módulo retira primero cualquier actualización previa de Google Play en `/data/app/` (`cmd package uninstall-system-updates`), limpia `package_cache`/`dalvik-cache` y monta el placeholder de forma systemless vía **Hybrid Mount (OverlayFS)** *(con respaldo automático `mount --bind` en `post-fs-data.sh` si no hay metamódulo/Magisk)*.
  2. **`com.google.android.safetycore`** (`Android System SafetyCore` — `safetycore-release.apk`, `125,394 B`): desinstala automáticamente cualquier versión real de Google en `/data/app/` e instala el placeholder `v6.7` (`versionCode=99999`) para impedir que Play Store lo reinstale.
  3. **`com.google.android.contactkeys`** (`Android System Key Verifier` — `contactkeys-release.apk`, `125,384 B`): desinstala automáticamente cualquier versión real de Google en `/data/app/` e instala el placeholder `v6.7` (`versionCode=99999`).
* **Autorreparación en el arranque (`service.sh`):** verifica por SHA-256 los 3 paquetes tras completar el boot, retira cualquier actualización residual en `/data/app/` de `verifier` y registra el estado en `/data/local/tmp/sorry_google_placeholders.log`.
* **Desinstalación 100 % reversible (`uninstall.sh`):** limpia `package_cache`/`dalvik-cache` y datos de `com.google.android.verifier` para restaurar limpiamente el APK original de `/product/priv-app/`, y programa un script one-shot autolimpiable (`/data/adb/service.d/cleanup_sorry_google_once.sh`) que retira `safetycore` y `contactkeys` únicamente si su SHA-256 sigue coincidiendo con `sorry-google v6.7`.
* **Verificado en vivo en `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`):** los 3 paquetes activos en `versionName=6.7` / `versionCode=99999` con SHA-256 exacto, `Hybrid Mount` en modo `overlay` (`is_mounted=true`, `mount_error=null`), `/data/app/*/*verifier*` limpio, `SELinux=Enforcing`, `0` procesos en ejecución, `0` errores `privapp`, `0` crashes y `0` tombstones.

### Integridad
* **Archivo:** `HyperOS4_SorryGoogle_Placeholders_rodin_v1.0.zip` (`370,531 B`)
* **SHA-256:** `27464c04c35075d30a6d9f341c69e1ce0e5a94eda0c8bda19acf51c22ca26dca`
