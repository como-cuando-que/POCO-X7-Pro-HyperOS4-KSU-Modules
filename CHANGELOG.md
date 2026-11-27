# Changelog General — Módulos KernelSU Next (POCO X7 Pro / HyperOS 4 EEA)

Autores: **`como-cuando-que` & Antigravity**

Este archivo consolida el historial de versiones de ambos módulos desde su primera hasta su última versión. También puedes consultar el changelog individual dentro de cada carpeta de módulo.

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

- **ID:** `xiaomi_dialer_mms_hos4_eea`
- **Descarga `.zip` (Release):** [`Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.1-HOS4)
- **Archivos sin comprimir:** [Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/)
- **Changelog detallado:** [Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md)

### `v1.1-HOS4` (`versionCode=110`)
- Añadido `service.sh` con guarda de seguridad: verifica que los 3 paquetes Xiaomi (`com.android.contacts`, `com.android.incallui`, `com.android.mms`) estén montados antes de retirar para el usuario `0` las apps de telefonía de Google (`com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`) y el overlay `com.android.phone.cust.overlay.miui`, y fija automáticamente los roles `DIALER` y `SMS` a Xiaomi.
- Añadido `uninstall.sh` 100 % reversible: limpia `package_cache` de los 3 APKs Xiaomi y programa un script one-shot autolimpiable (`/data/adb/service.d/restore_google_telephony_once.sh`) que restaura automáticamente las 4 apps de Google y sus roles al reiniciar (cancelándose solo si el módulo fue reinstalado).
- Actualizada la autoría a `como-cuando-que & Antigravity` y añadido sufijo de versión al `.zip`.
- Scripts validados en formato Unix (`LF`), permisos `0755`/`0644` y sintaxis POSIX (`sh -n` sin errores).

### `v1.0-HOS4` (`versionCode=100`)
- Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37).
- Montaje en `/system_ext/priv-app` de los 3 APKs oficiales firmados de Xiaomi: `MiuiContacts` (`18.30.00.75`), `MiuiInCallUI` (`40.01.63` con grabación de llamadas) y `MiuiMms` (`18.0.0.54-gl`).
- Inclusión de `privapp-permissions-xiaomi-dialer-eea.xml` con los 65 permisos `signature|privileged` para Android 17 (`enforce`), logrando `0` errores de `privapp`.
- Requería retirar las apps de telefonía de Google y asignar roles manualmente tras la instalación.

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

- **ID:** `hos4_flagship_visual_rodin`
- **Descarga `.zip` (Release):** [`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v1.1)
- **Archivos sin comprimir:** [HyperOS4_Flagship_Visual_Unlock_rodin/](./HyperOS4_Flagship_Visual_Unlock_rodin/)
- **Changelog detallado:** [HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md)

### `v1.1` (`versionCode=110`)
- Eliminada `persist.sys.device.freeform_hwui_shadow_supported` de `post-fs-data.sh` (mantiene las ventanas flotantes sin sombras HWUI extra, 100 % stock `false`).
- Mejorado `uninstall.sh`: añadida la limpieza de `persist.sys.background_blur_setting` en `/data/property/persistent_properties` (generada por el launcher al activar el modo), junto con el resto de claves visuales y `Settings.Secure`.
- Actualizadas descripción en `module.prop`, salida de `customize.sh`, autoría (`como-cuando-que & Antigravity`) y nombre versionado del `.zip` para reflejar con exactitud las 8 propiedades activas.
- Verificado post-reinicio en `OS4.0.1.0.XOJEUXM`: `isBionicsEnabled=true`, `computilityLevel=2025-5`, `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

### `v1.0` (`versionCode=100`)
- Lanzamiento inicial para POCO X7 Pro (`rodin_eea`) en HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17).
- **Nivel 1:** activación de Texturas Avanzadas (`background_blur_supported=true`, `background_blur_status_default=true`), generación visual HyperOS 4 (`advanced_visual_release=5`: `GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle` v5, *Boost Blur* y animaciones curvas) y Vidrio Líquido / *Bionic Material* (`bionic_material_supported=true` + selector **Clásico / Transparente** en Ajustes).
- **Nivel 2 seguro:** elevación de `computility` V1 a `5/5` (`HIGH` → shader GPU AGSL de música) y `computilityV2.gpulevel` / `devicelevel` a `3/3` (`HIGH_V2` → fuentes variables en reloj de bloqueo, rotación fluida en ventanas flotantes, perfil `bloom_stroke` MediaTek gama alta y 20 notificaciones en bloqueo), dejando intactos `computilityV2.cpulevel=2` (RAM/ZRAM stock) y kernel.
- Inyección no persistente vía `resetprop -n` en `post-fs-data.sh` + limpieza automática en `uninstall.sh`.
- Incluía experimentalmente `persist.sys.device.freeform_hwui_shadow_supported=true` (retirada en `v1.1`).
