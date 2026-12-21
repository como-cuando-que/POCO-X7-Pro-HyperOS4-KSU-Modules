> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog General — Módulos KernelSU Next (POCO X7 Pro / HyperOS 4 EEA)

* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Documentación:** [README.md](README.md) · **Descargas:** [GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

* **ID:** `xiaomi_dialer_mms_hos4_eea`
* **Release actual:** [dialer-v1.2-HOS4](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.2-HOS4) · **Archivos:** [Carpeta](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · **Detalle:** [CHANGELOG.md](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md)

### `v1.2-HOS4` (`versionCode=120`)
* Actualizado **`MiuiInCallUI`** (`com.android.incallui`) de `40.01.63` (`6074`) a **`40.01.64` (`6082`, `targetSdk 37`, firma oficial Xiaomi)** manteniendo intactos `MiuiContacts` (`18.30.00.75`) y `MiuiMms` (`18.0.0.54-gl`).
* Añadida limpieza automática de caché previa de `PackageManager` (`/data/system/package_cache`) en `customize.sh` para actualizaciones limpias desde versiones anteriores.
* Auditado y verificado en vivo en `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`): `20/20` permisos privilegiados de `InCallUI` (`65` totales) con `granted=true`, roles `DIALER`/`SMS` asignados a Xiaomi, `4/4` paquetes de Google retirados, `SELinux=Enforcing`, `0` errores `privapp` y `0` crashes.

### `v1.1-HOS4` (`versionCode=110`)
* Añadido `service.sh` con guarda de seguridad: verifica que los 3 paquetes Xiaomi (`com.android.contacts`, `com.android.incallui`, `com.android.mms`) estén montados antes de retirar para el usuario `0` las apps de telefonía de Google (`com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`) y el overlay `com.android.phone.cust.overlay.miui`, y fija automáticamente los roles `DIALER` y `SMS` a Xiaomi.
* Añadido `uninstall.sh` 100 % reversible: limpia `package_cache` de los 3 APKs Xiaomi y programa un script one-shot autolimpiable (`/data/adb/service.d/restore_google_telephony_once.sh`) que restaura automáticamente las 4 apps de Google y sus roles al reiniciar (cancelándose solo si el módulo fue reinstalado).
* Actualizada la autoría a `como-cuando-que & Antigravity`, archivo versionado (`Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip`) y scripts validados en Unix `LF` (`sh -n` sin errores, permisos `0755`/`0644`).

### `v1.0-HOS4` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37).
* Montaje en `/system_ext/priv-app/` de los 3 APKs oficiales firmados de Xiaomi: `MiuiContacts` (`18.30.00.75`), `MiuiInCallUI` (`40.01.63` con grabación de llamadas) y `MiuiMms` (`18.0.0.54-gl`).
* Inclusión de `privapp-permissions-xiaomi-dialer-eea.xml` con los 65 permisos `signature|privileged` para Android 17 (`enforce`), logrando `0` errores de `privapp`.
* Requería retirar las apps de telefonía de Google y asignar roles manualmente tras la instalación.

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

* **ID:** `hos4_flagship_visual_rodin`
* **Release actual:** [visual-v2.0.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · **Archivos:** [Carpeta](./HyperOS4_Flagship_Visual_Unlock_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md)

### `v2.0.1` (`versionCode=201`)
* **Hotfix crítico (`persistent_properties`):** eliminadas todas las llamadas `resetprop -p -d` y `--delete` en `post-fs-data.sh`, `visualctl.sh` y `uninstall.sh` (en KernelSU Next `v3.4.2` / Android 17 reescribía `/data/property/persistent_properties` en modo `0666` provocando la pérdida de propiedades persistentes no relacionadas como `extm`, `traced` o `adbinstall`). Reemplazado por `resetprop -n` en memoria + `setprop` nativo de Android, manteniendo `0600`.
* Actualizado el indicador de reinicio pendiente en WebUI (`webroot/index.html`) para `BLUR`, `LIQUID_GLASS` y `VISUAL_GEN5`.

### `v2.0` (`versionCode=200`)
* Añadida **WebUI nativa en KernelSU Next** (`webroot/index.html`) + controlador `visualctl.sh` y configuración persistente (`/data/adb/hos4_visual_unlock/config.conf`) para alternar individualmente **8 interruptores** (5 recomendados activos por defecto + 3 opcionales desactivados por defecto: `COMPUTILITY_V2_CPU`, `FREEFORM_SHADOW`, `FREEFORM_CORNER`), con explicación de qué activa y qué desactiva cada interruptor, selector ES/EN, tema claro/oscuro y 3 perfiles rápidos (`5/8`, `8/8`, `0/8`).
* Verificado en vivo en `OS4.0.2.0.XOJMIXM` (`rodin_global`): `SELinux=Enforcing`, `0` tombstones, `0` ANRs y `0` crashes.

### `v1.1` (`versionCode=110`)
* Eliminada `persist.sys.device.freeform_hwui_shadow_supported` de `post-fs-data.sh` (mantiene las ventanas flotantes sin sombras HWUI extra, stock `false`).
* Mejorado `uninstall.sh`: añadida la limpieza de `persist.sys.background_blur_setting` en `/data/property/persistent_properties` (generada por el launcher al activar el modo), junto con el resto de claves visuales y `Settings.Secure`.
* Actualizadas la descripción en `module.prop`, salida de `customize.sh`, autoría (`como-cuando-que & Antigravity`) y nombre versionado (`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`) para reflejar con exactitud las 8 propiedades activas.
* Verificado post-reinicio en `OS4.0.1.0.XOJEUXM`: `isBionicsEnabled=true`, `computilityLevel=2025-5`, **Recientes Apilados (`task_stack_view_layout_style = 2`) desbloqueados nativamente en POCO Launcher stock (`8.01.02.9248`)**, `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

### `v1.0` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* **Nivel 1:** activación de Texturas Avanzadas (`background_blur_supported=true`, `background_blur_status_default=true`), generación visual HyperOS 4 (`advanced_visual_release=5`: `GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle` v5, *Boost Blur* y animaciones curvas) y Vidrio Líquido / *Bionic Material* (`bionic_material_supported=true` + selector **Clásico / Transparente** en Ajustes).
* **Nivel 2 seguro:** elevación de `computility` V1 a `5/5` (`HIGH` → shader GPU AGSL de música) y `computilityV2.gpulevel` / `devicelevel` a `3/3` (`HIGH_V2` → fuentes variables en reloj de bloqueo, rotación fluida en ventanas flotantes, perfil `bloom_stroke` MediaTek gama alta y 20 notificaciones en bloqueo), dejando intactos `computilityV2.cpulevel=2` (RAM/ZRAM stock) y kernel.
* Inyección no persistente vía `resetprop -n` en `post-fs-data.sh` + limpieza automática en `uninstall.sh`.
* Incluía experimentalmente `persist.sys.device.freeform_hwui_shadow_supported=true` (retirada en `v1.1`).

---

## 3. HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

* **ID:** `hos4_90hz_unlock_rodin`
* **Release actual:** [refresh90hz-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0) · **Archivos:** [Carpeta](./HyperOS4_90Hz_Unlock_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.md)

### `v1.0` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* Parcheo dinámico al instalar (`customize.sh`) de `/product/etc/device_features/rodin.xml` para insertar `<item>90</item>` dentro de `fpsList` (`120 / 90 / 60 Hz`), desbloqueando el botón nativo **90 Hz** en *Ajustes → Pantalla y brillo → Frecuencia de actualización → Personalizada* sin sobrescribir cambios de futuras actualizaciones.
* Desinstalación limpia (`uninstall.sh`): restablece automáticamente `120 Hz` tras reiniciar si `90 Hz` estaba activo.

---

## 4. HyperOS 4 5 Notification Icons (`rodin`)

* **ID:** `hos4_5_notif_icons_rodin`
* **Release actual:** [notif5icons-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0) · **Archivos:** [Carpeta](./HyperOS4_5_Notif_Icons_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.md)

### `v1.0` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
* Overlay RRO estático ligero (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`, 77 idiomas nativos) dirigido a `com.android.settings` que reemplaza las opciones del límite de iconos de notificación (`Ninguno / 1 / 3`) por **`1 icono` / `3 iconos` / `5 iconos`** (`["1", "3", "5"]`) sin modificar `Settings.apk` ni `MiuiSystemUI.apk`.
* Verificado en vivo en `OS4.0.1.0.XOJEUXM`: `STATE_ENABLED` (`mPriority=61`), `iconLimit=5` activo en `MiuiSystemUI`, `SELinux=Enforcing`, `0` crashes.
* Desinstalación limpia (`uninstall.sh`): limpia `package_cache` y restablece automáticamente `3` tras reiniciar si `5` estaba activo.

---

## 5. HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI

* **ID:** `hos4_sorry_google_placeholders`
* **Release actual:** [sorrygoogle-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.1) *(anterior: [sorrygoogle-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.0))* · **Archivos:** [Carpeta](./HyperOS4_SorryGoogle_Placeholders_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.md)

### `v1.1` (`versionCode=110`)
* Añadido bloqueo permanente de **Play Auto Installs** (`android.autoinstalls.config.Xiaomi.model`) y ocultación de `AndroidDeveloperVerifier/oat` mediante **whiteout no destructivo** (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS, con fallback `mount --bind` en `post-fs-data.sh`), limpieza de `/data/app/*/*android.autoinstalls.config.Xiaomi.model*` y verificación en `service.sh`.
* Rollback limpio en `uninstall.sh` (limpia cachés/datos de `PlayAutoInstallStubApp` para restaurar el APK stock).
* Verificado en vivo en `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`: `whiteouts=2, opaque=0`, `PlayAutoInstallStubApp` y `AndroidDeveloperVerifier/oat` ausentes tanto en root como en shell no-root, `android.autoinstalls.config.Xiaomi.model` ausente de `dumpsys`/`packages.list`/`package_cache`, `3/3` placeholders `sorry-google v6.7` (`vc=99999`) con SHA-256 exacto, `SELinux=Enforcing`, `0` errores `privapp` y `0` crashes.

### `v1.0` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17), integrando los **3 APKs placeholder vacíos** de [`rushiranpise/sorry-google` **v6.7**](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7) (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permisos):
  * `com.google.android.verifier` (`/product/priv-app/AndroidDeveloperVerifier/`): retira actualizaciones previas de Google Play en `/data/app/` (`uninstall-system-updates`), limpia `package_cache`/`dalvik-cache` y monta el placeholder vía OverlayFS (`Hybrid Mount`, con respaldo automático `mount --bind` en `post-fs-data.sh` si no hay metamódulo/Magisk).
  * `com.google.android.safetycore` y `com.google.android.contactkeys` (`/data/app/`): desinstala automáticamente cualquier versión real de Google e instala los placeholders `v6.7` (`vc=99999`), con verificación/autorreparación por SHA-256 en `service.sh`.
* Verificado en vivo en `OS4.0.1.0.XOJEUXM`: los 3 paquetes activos en `v6.7` (`vc=99999`, SHA-256 exacto), `Hybrid Mount` en modo `overlay` (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` procesos activos, `0` errores `privapp`, `0` crashes y `0` tombstones.
* Desinstalación limpia (`uninstall.sh`): limpia cachés/datos de `AndroidDeveloperVerifier` (restaurando el APK original de `/product/priv-app/`) y retira los placeholders de usuario (`safetycore` y `contactkeys`) solo si siguen teniendo el SHA-256 de `sorry-google v6.7`.

---

## 6. HyperOS 4 Official Launcher for POCO (`rodin`)

* **ID:** `hos4_official_launcher_rodin`
* **Release actual:** [launcher-v1.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.1) *(anterior: [launcher-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.0))* · **Archivos:** [Carpeta](./HyperOS4_Official_Launcher_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_Official_Launcher_rodin/CHANGELOG.md)

### `v1.1` (`versionCode=110`)
* Actualizado **`com.miui.home`** oficial sin modificar de `RELEASE-8.01.03.330-261102-11241730-R` (`801030330`) a **`RELEASE-8.01.03.1383-261207-12101349-R`** (`801031383`, `63,782,756 B`, firma oficial Xiaomi `CN=MIUI, O=Xiaomi` SHA-1 `7B6DC7079C34739CE81159719FB5EB61D2A03225`, `944/944` hashes válidos en `MANIFEST.MF`, `hyperos.rustruntime.v5`, 80+ idiomas).
* Auditado contra `OS4.0.2.0.XOJMIXM` en vivo: `+2` permisos no privilegiados (`BIND_CONTINUITY_SERVICE`, `FULLSCREEN_GESTURE_EXIT`), `0` permisos privilegiados faltantes (se mantiene `privapp-permissions-com.miui.home.xml` de 42 entradas).
* Añadida limpieza de `/data/dalvik-cache/arm64/*MiuiHome*` en `customize.sh` para actualizaciones limpias desde `v1.0`.
* Verificado en vivo en `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1` + `Hybrid Mount v6.2.6`: `ro.miui.product.home = com.miui.home`, `HOME = com.miui.home`, `com.miui.home` activo (`801031383`), `/product/priv-app/MiLauncherGlobal` oculto, `78` permisos concedidos (`0` denegados), `whiteouts=3, opaque=0`, `degraded=false`, `SELinux=Enforcing`, `0` errores `privapp`, `0` crashes y `0` tombstones.

### `v1.0` (`versionCode=100`)
* Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17), reemplazando POCO Launcher por **HyperOS 4 Launcher oficial firmado por Xiaomi sin modificar** (`com.miui.home` **`RELEASE-8.01.03.330-261102-11241730-R`**, `hyperos.rustruntime.v5`, sin requerir `DisableApkVerification`).
* Incluye `system.prop` (`ro.miui.product.home=com.miui.home`), whiteout no destructivo de `/product/priv-app/MiLauncherGlobal` (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS), `42` `privapp-permissions` para Android 17 (`enforce`) incluidos `FINDER_ACCESS` y `MIUI_FREEFORM_WINDOW`, detección de conflictos y limpieza de `package_cache`.
* Verificado en vivo en `OS4.0.1.0.XOJEUXM`: `HOME = com.miui.home`, `/product/priv-app/MiLauncherGlobal` oculto, `78` permisos concedidos (`0` privilegiados/firma denegados), `Hybrid Mount` en modo `overlay` (`is_mounted=true`, `mount_error=null`), `SELinux=Enforcing`, `0` errores `privapp`, `0` crashes y `0` tombstones.
* Desinstalación limpia (`uninstall.sh`): limpia `package_cache` y restaura automáticamente el rol `HOME` a POCO Launcher (`com.mi.android.globallauncher`) tras reiniciar.

---

## 7. HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

* **ID:** `hyperos_rust_launcher_mod`
* **Autor original:** **🅺🅰🆂🅷🅸 / Mods Center** ([GitLab](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)) · **POCO Fix:** `como-cuando-que` & **Antigravity**
* **Release actual:** [rustlauncher-v1.4-poco](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco) · **Archivos:** [Carpeta](./HyperOS4_RustLauncherMod_POCO_Fix/) · **Detalle:** [CHANGELOG.md](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.md)

### `v1.4-poco` (`versionCode=6`)
* Integra automáticamente el fix de compatibilidad POCO sobre el mod original `v1.4` de **🅺🅰🆂🅷🅸 / Mods Center** sin modificar sus binarios: detección automática POCO, guarda anti-conflicto con `hos4_official_launcher_rodin`, creación de `system.prop` (`ro.miui.product.home=com.miui.home`), whiteout no destructivo de `MiLauncherGlobal` (`.remove` para Hybrid Mount / `mknod c 0 0` para OverlayFS), permisos `FINDER_ACCESS` y `MIUI_FREEFORM_WINDOW` para Android 17 (`enforce`), limpieza de `package_cache` y gestión automática del rol `HOME` al instalar y desinstalar.
* Recomendado combinar con **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** (eligiendo `App Vault MIUI` en `HyperLauncherExt`) si se desean Super Widgets.

---

## 8. HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

* **ID:** `opti_hyperos_rodin`
* **Release actual:** [optihyperos-v2.3](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3) · **Archivos:** [Carpeta](./HyperOS4_OptiHyperOS_AOSP_rodin/) · **Detalle:** [CHANGELOG.md](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.md)

### `v2.3` (`versionCode=230`)
* Módulo systemless de eficiencia limpia estilo AOSP (**0 montajes, SUSFS-safe y EVONIX-safe**) con **WebUI nativa en KernelSU Next** y cero solapamiento con `POCO-X7-Pro-HyperOS4-Debloat-Optimize v1.4.1`: tuning auditado en vivo de LMKD/zRAM, VM (`page-cluster=0`, sin `watermark_scale_factor`), UFS `iostats=0`/`add_random=0` (preserva ADIOS/CPQ), CPU `uclamp` (`background`/`system-background`; respeta PowerHAL en `top-app`), Doze, Phantom Procs/Freezer y `120Hz`/`sconfig` opcionales.
* Verificado en vivo en `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`: `0` montajes (`OPTI_MOUNTS=0`, SUSFS-safe), correspondencia 1:1 en VM/LMKD/UFS `iostats=0` (ADIOS/CPQ intactos)/`background` & `system-background` `uclamp.max`/Doze/Freezer, `SELinux=Enforcing` y `0` errores.
