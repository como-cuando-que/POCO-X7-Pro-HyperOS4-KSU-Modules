> 🌐 **Español** | [English](README.en.md)

# Módulos KernelSU Next para POCO X7 Pro (`rodin_eea` / `rodin_global`) — HyperOS 4 (Android 17)

Colección de módulos propios para **KernelSU Next**, desarrollados y verificados en vivo en el **POCO X7 Pro (`rodin_eea` / `rodin_global`)** con **HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`) y Global (`OS4.0.2.0.XOJMIXM`)** (Android 17 / SDK 37).

| Campo | Detalle |
|---|---|
| **Dispositivo / Código** | POCO X7 Pro (`rodin_eea` / `rodin_global` · `2412DPC0AG`) |
| **ROM Base verificada** | **HyperOS 4 EEA — `OS4.0.1.0.XOJEUXM`** & **Global — `OS4.0.2.0.XOJMIXM`** (Android 17 · SDK 37) |
| **Kernel / Gestor Root** | Kernel stock o **[EVONIX 4.6.1](https://github.com/NEESCHAL-3/EVONIX-Kernel/)** ([`EVONIX-V4.6.1-HyperOS-KSU-SUSFS-rodin.zip`](https://github.com/NEESCHAL-3/EVONIX-Kernel/releases/download/v4.6.1/EVONIX-V4.6.1-HyperOS-KSU-SUSFS-rodin.zip)) · **[KernelSU Next](https://github.com/KernelSU-Next/KernelSU-Next)** (`v3.4.2`) |
| **Autores** | **[`como-cuando-que`](https://github.com/como-cuando-que)** & **Antigravity** |
| **Guía principal** | **[POCO-X7-Pro-HyperOS4-Debloat-Optimize](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize)** |
| **Descargas / Historial** | **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** · **[CHANGELOG.md](CHANGELOG.md)** |

> [!TIP]
> **Descarga rápida (listo para flashear):** descarga el `.zip` versionado de cada módulo desde **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** e instálalo desde **KernelSU Next → Módulos → Instalar**.

---

## Estructura del repositorio

```text
POCO-X7-Pro-HyperOS4-KSU-Modules/
├── README.md                                        # Esta documentación en español
├── README.en.md                                     # Complete documentation in English
├── CHANGELOG.md                                     # Historial general de cambios (Español)
├── CHANGELOG.en.md                                  # General changelog (English)
├── Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/        # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_Flagship_Visual_Unlock_rodin/           # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_90Hz_Unlock_rodin/                      # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_5_Notif_Icons_rodin/                    # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_SorryGoogle_Placeholders_rodin/         # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_Official_Launcher_rodin/                # Archivos sin comprimir + CHANGELOG (ES/EN)
├── HyperOS4_RustLauncherMod_POCO_Fix/               # Archivos sin comprimir + CHANGELOG (ES/EN)
└── HyperOS4_OptiHyperOS_AOSP_rodin/                 # Archivos sin comprimir + CHANGELOG (ES/EN)
```

> [!NOTE]
> Cada carpeta contiene los **archivos completos del módulo sin comprimir** (`module.prop`, scripts, permisos y APKs) junto con su `CHANGELOG.md` / `CHANGELOG.en.md` para transparencia y auditoría. Los paquetes `.zip` firmes para flashear en **KernelSU Next** están en **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)**.

---

## Módulos incluidos

| # | Módulo (`id`) | Versión | Descarga `.zip` (Releases) | Archivos / Changelog |
|---:|---|---|---|---|
| 1 | **Xiaomi Dialer, InCallUI & Messages** (`xiaomi_dialer_mms_hos4_eea`) | `v1.2-HOS4` | [Release `dialer-v1.2-HOS4`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.2-HOS4) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/dialer-v1.2-HOS4/Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.2-HOS4.zip) | [Carpeta](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md) |
| 2 | **HyperOS 4 Flagship Visual Unlock (`rodin`)** (`hos4_flagship_visual_rodin`) | `v2.0.1` | [Release `visual-v2.0.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/visual-v2.0.1/HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip) | [Carpeta](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md) |
| 3 | **HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)** (`hos4_90hz_unlock_rodin`) | `v1.0` | [Release `refresh90hz-v1.0`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/refresh90hz-v1.0/HyperOS4_90Hz_Unlock_rodin_v1.0.zip) | [Carpeta](./HyperOS4_90Hz_Unlock_rodin/) · [CHANGELOG](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.md) |
| 4 | **HyperOS 4 5 Notification Icons (`rodin`)** (`hos4_5_notif_icons_rodin`) | `v1.0` | [Release `notif5icons-v1.0`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/notif5icons-v1.0/HyperOS4_5_Notif_Icons_rodin_v1.0.zip) | [Carpeta](./HyperOS4_5_Notif_Icons_rodin/) · [CHANGELOG](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.md) |
| 5 | **HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI** (`hos4_sorry_google_placeholders`) | `v1.1` | [Release `sorrygoogle-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.1) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/sorrygoogle-v1.1/HyperOS4_SorryGoogle_Placeholders_rodin_v1.1.zip) | [Carpeta](./HyperOS4_SorryGoogle_Placeholders_rodin/) · [CHANGELOG](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.md) |
| 6 | **HyperOS 4 Official Launcher for POCO (`rodin`)** (`hos4_official_launcher_rodin`) | `v1.1` | [Release `launcher-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/launcher-v1.1) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/launcher-v1.1/HyperOS4_Official_Launcher_rodin_v1.1.zip) | [Carpeta](./HyperOS4_Official_Launcher_rodin/) · [CHANGELOG](./HyperOS4_Official_Launcher_rodin/CHANGELOG.md) |
| 7 | **HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`** (`hyperos_rust_launcher_mod`) | `v1.4-poco` | [Release `rustlauncher-v1.4-poco`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/rustlauncher-v1.4-poco) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/rustlauncher-v1.4-poco/HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip) | [Carpeta](./HyperOS4_RustLauncherMod_POCO_Fix/) · [CHANGELOG](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.md) |
| 8 | **HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)** (`opti_hyperos_rodin`) | `v2.3` | [Release `optihyperos-v2.3`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/optihyperos-v2.3/HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip) | [Carpeta](./HyperOS4_OptiHyperOS_AOSP_rodin/) · [CHANGELOG](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.md) |

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

Reemplaza de forma segura y 100 % reversible las apps de telefonía de Google por las apps oficiales firmadas de Xiaomi (con grabación de llamadas nativa), compatible con la política `enforce` de `privapp-permissions` en Android 17.

* **Montaje systemless en `/system_ext/priv-app/`** *(requiere «Desmontar módulos por defecto» desactivado + Hybrid Mount; **no** requiere `DisableApkVerification`)*:
  * `MiuiContacts` (`com.android.contacts` `18.30.00.75`)
  * `MiuiInCallUI` (`com.android.incallui` `40.01.64` con grabación de llamadas)
  * `MiuiMms` (`com.android.mms` `18.0.0.54-gl`)
* **Permisos Android 17 (`enforce`):** incluye `privapp-permissions-xiaomi-dialer-eea.xml` con los **65 permisos `signature|privileged`** (`0` errores de `privapp`).
* **Automatización con guarda de seguridad (`service.sh`):** al finalizar el arranque verifica primero que los 3 paquetes Xiaomi montaron correctamente; solo entonces retira para el usuario `0` `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts` y `com.android.phone.cust.overlay.miui`, y fija automáticamente los roles `DIALER` y `SMS` a Xiaomi.
* **Reversión automática (`uninstall.sh`):** al desinstalar el módulo y reiniciar, limpia la caché de escaneo de las 3 apps Xiaomi y restaura automáticamente las 4 apps de telefonía de Google y sus roles predeterminados.

📂 **Archivos y cambios:** [Carpeta del módulo](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG.md](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md)

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

Desbloquea el motor visual completo de gama alta ya compilado de fábrica en HyperOS 4 (`libhwui.so`, `framework.jar`, `MiuiSystemUI`, `MIUISystemUIPlugin` y `Settings`), sin modificar archivos del sistema ni el kernel *(no requiere `Hybrid Mount` ni `DisableApkVerification`)* e incorporando desde **`v2.0`** una **WebUI nativa en KernelSU Next (`webroot/index.html`)** para elegir qué activar o desactivar individualmente.

* **Interfaz WebUI en KernelSU Next (`visualctl.sh` + `/data/adb/hos4_visual_unlock/config.conf`):**
  * Muestra **8 interruptores** con descripción explícita de **qué activa al encenderlo** y **qué desactiva / devuelve a stock al apagarlo**, estado en vivo (`getprop`), selector **ES/EN**, tema claro/oscuro automático, botón de reinicio y **3 perfiles rápidos** (**Recomendado `5/8`**, **Activar todo `8/8`**, **Todo en Stock `0/8`**).
  * La configuración persistente sobrevive a actualizaciones del módulo y actualiza dinámicamente el contador `[N/8 activas]` en `module.prop`.
* **Grupo 1 — Motor Visual Flagship (`5` activados por defecto · Recomendado):**
  * **Texturas avanzadas (`BLUR`):** `persist.sys.background_blur_supported=true` + `background_blur_status_default=true` (desenfoque gaussiano en tiempo real + interruptor en Ajustes).
  * **Vidrio Líquido / *Bionic Material* (`LIQUID_GLASS`):** `persist.sys.bionic_material_supported=true` (refracción GPU `drawRectMiGlass` + selector **Clásico / Transparente** en Ajustes).
  * **Generación visual HyperOS 4 (`VISUAL_GEN5`):** `persist.sys.advanced_visual_release=6` (`GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle`, *Boost Blur* y animaciones curvas).
  * **Computility V1 HIGH (`COMPUTILITY_V1`):** `persist.sys.computility.cpulevel=5` y `gpulevel=5` (shader GPU **AGSL** animado en música/Super Isla + 3.ª opción en `getRecentsLayoutStyleNums`).
  * **Computility V2 Visual HIGH_V2 (`COMPUTILITY_V2_VISUAL`):** `persist.sys.computilityV2.gpulevel=3` y `devicelevel=3` (**Recientes Apilados / *Stacked Recents* nativo en POCO Launcher stock**, fuentes variables en reloj de bloqueo, rotación fluida de ventanas flotantes, `bloom_stroke` MediaTek gama alta y hasta 20 notificaciones en bloqueo).
* **Grupo 2 — Opciones Avanzadas / Experimentales (`3` desactivadas por defecto · Stock):**
  * **`COMPUTILITY_V2_CPU` (`persist.sys.computilityV2.cpulevel=3`):** cambia umbrales RAM/ZRAM de `UnifiedMemoryUtils` a gama Ultra *(por defecto se mantiene en stock `2`)*.
  * **`FREEFORM_SHADOW` (`persist.sys.device.freeform_hwui_shadow_supported=true`):** activa sombras HWUI en ventanas flotantes mediante propiedad persistente leída antes del arranque de `SystemUI` *(por defecto `false`)*.
  * **`FREEFORM_CORNER` (`persist.sys.device.freeform_hwui_corner_supported=true`):** activa esquinas redondeadas HWUI en `MultiTaskingCornerShadowController` para ventanas flotantes *(por defecto `false`)*.
* **Sincronización y desinstalación sin rastros (`service.sh` + `uninstall.sh` + `action.sh`):** al desactivar efectos (`BLUR`/`LIQUID_GLASS`) limpia `Settings.Secure` al arrancar; al desinstalar el módulo elimina `config.conf`, las entradas en `persistent_properties` y `Settings.Secure` tras reiniciar.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG.md](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md)

---

## 3. HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

Desbloquea la opción nativa **`90 Hz`** junto a **`60 Hz`** y **`120 Hz`** dentro de *Ajustes → Pantalla y brillo → Frecuencia de actualización → Personalizada*, aprovechando el modo hardware `90.0 Hz` (`id=4`, `hwcId=3`) real del panel AMOLED del POCO X7 Pro.

* **Parcheo dinámico al instalar (`customize.sh`):** lee el `/product/etc/device_features/rodin.xml` real de tu ROM e inserta únicamente `<item>90</item>` dentro de `<integer-array name="fpsList">`, montándolo vía OverlayFS/Hybrid Mount sin modificar particiones y manteniéndose compatible con futuras actualizaciones de HyperOS 4 *(requiere «Desmontar módulos por defecto» desactivado + Hybrid Mount; **no** requiere `DisableApkVerification`)*.
* **Por qué `90 Hz`:** ofrece `11.11 ms` de presupuesto GPU por fotograma (un `33 %` más de margen que `120 Hz` / `8.33 ms`), brindando fluidez suave con menor consumo de batería.
* **Desinstalación limpia (`uninstall.sh`):** si tenías `90 Hz` seleccionado al desinstalar, restaura automáticamente `120 Hz` en el siguiente arranque.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_90Hz_Unlock_rodin/) · [CHANGELOG.md](./HyperOS4_90Hz_Unlock_rodin/CHANGELOG.md)

---

## 4. HyperOS 4 5 Notification Icons (`rodin`)

Reemplaza las opciones del límite de iconos de notificación en la barra de estado (`Ninguno / 1 / 3`) por **`1 icono` / `3 iconos` / `5 iconos`** en *Ajustes → Notificaciones y barra de estado → Personalizar visualización de los iconos*.

* **Overlay RRO estático ultraligero (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`):** sobreescribe únicamente los arrays `notification_icon_counts_entries` y `notification_icon_counts_values` por nombre de recurso (`hasCode="false"`, cero cambios a `Settings.apk` ni a `MiuiSystemUI.apk`; **77 idiomas nativos** y compatible con futuras actualizaciones de HyperOS 4; requiere «Desmontar módulos por defecto» desactivado + Hybrid Mount; **no** requiere `DisableApkVerification`).
* **Soporte nativo en `MiuiSystemUI`:** aprovecha que `NotificationIconObserver` y `NotificationIconContainer` ya admiten `iconLimit=5` sin parchear SystemUI y mantiene el tamaño de 3 opciones que espera `Settings.apk` (`1 / 3 / 5`) para evitar cierres forzados.
* **Desinstalación limpia (`uninstall.sh`):** limpia `package_cache` del overlay y restaura automáticamente `3 iconos` tras reiniciar si tenías `5 iconos` seleccionado.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_5_Notif_Icons_rodin/) · [CHANGELOG.md](./HyperOS4_5_Notif_Icons_rodin/CHANGELOG.md)

---

## 5. HyperOS 4 Sorry Google Placeholders (`v6.7`) + Anti-PAI

Unifica en un único módulo reversible los **3 APKs placeholder vacíos** de **[`rushiranpise/sorry-google` (`v6.7`)](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7)** (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permisos, `0` servicios/receptores) y, desde **`v1.1`**, oculta de forma permanente **Play Auto Installs** (`android.autoinstalls.config.Xiaomi.model`):

* **Android Developer Verifier (`com.google.android.verifier` — preinstalado en `/product/priv-app/AndroidDeveloperVerifier/`):** al instalar retira cualquier actualización previa de Google Play en `/data/app/` (`uninstall-system-updates`), limpia `package_cache`/`dalvik-cache`, oculta `oat/` stock vía whiteout (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS) y monta `verifier-release.apk` (`125,390 B`) de forma systemless *(con respaldo automático `mount --bind` en `post-fs-data.sh` si no hay metamódulo/Magisk; **no** requiere `DisableApkVerification`)*.
* **Android System SafetyCore (`com.google.android.safetycore` — `/data/app/`):** desinstala automáticamente cualquier compilación real de Google e instala el placeholder `safetycore-release.apk` (`125,394 B`, `vc=99999`).
* **Android System Key Verifier (`com.google.android.contactkeys` — `/data/app/`):** desinstala automáticamente cualquier compilación real de Google e instala el placeholder `contactkeys-release.apk` (`125,384 B`, `vc=99999`).
* **Play Auto Installs (`android.autoinstalls.config.Xiaomi.model` — `/product/app/PlayAutoInstallStubApp/`):** desde **`v1.1`** elimina el directorio del árbol montado mediante **whiteout no destructivo** (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS, con fallback `mount --bind`), impidiendo que `PackageManager` lo registre o que Google Play Store vuelva a descargar la actualización `v1001` en `/data/app/`.
* **Verificación en el arranque (`service.sh`) y reversión limpia (`uninstall.sh`):** comprueba los 3 paquetes por SHA-256 y la ocultación vía whiteout de `PlayAutoInstallStubApp` y `AndroidDeveloperVerifier/oat` tras iniciar; desinstalar el módulo restaura los APKs stock de `/product/` y retira los placeholders de usuario (`safetycore` y `contactkeys`) solo si siguen teniendo el SHA-256 de `sorry-google v6.7`.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_SorryGoogle_Placeholders_rodin/) · [CHANGELOG.md](./HyperOS4_SorryGoogle_Placeholders_rodin/CHANGELOG.md) · **Créditos APKs:** [`rushiranpise/sorry-google`](https://github.com/rushiranpise/sorry-google)

---

## 6. HyperOS 4 Official Launcher for POCO (`rodin`)

Reemplaza de forma segura y 100 % reversible POCO Launcher (`com.mi.android.globallauncher`) por **HyperOS 4 Launcher oficial firmado por Xiaomi sin modificar** (`com.miui.home` **`RELEASE-8.01.03.1383-261207-12101349-R`**) en dispositivos POCO con HyperOS 4 *(no instalar simultáneamente con otros mods de launcher como `hyperos_rust_launcher_mod`)*.

* **APK oficial con firma de plataforma Xiaomi:** montado en `/product/priv-app/MiuiHome/MiuiHome.apk` (`hyperos.rustruntime.v5`, idiomas español/inglés/chino; requiere «Desmontar módulos por defecto» desactivado + Hybrid Mount; **no** requiere `DisableApkVerification`).
* **Compatibilidad nativa en POCO:** fija `ro.miui.product.home=com.miui.home` en `system.prop`, oculta `/product/priv-app/MiLauncherGlobal` mediante whiteout no destructivo (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS) y retira cualquier actualización previa de POCO Launcher en `/data/app/`.
* **Permisos Android 17 (`enforce`):** incluye `privapp-permissions-com.miui.home.xml` con los **42 permisos privilegiados** verificados en vivo (`36` activos incluidos `FINDER_ACCESS` y `MIUI_FREEFORM_WINDOW`, más `6` opcionales; `0` errores `privapp`).
* **Reversión limpia (`uninstall.sh`):** limpia `package_cache` y devuelve automáticamente el rol `HOME` a POCO Launcher (`com.mi.android.globallauncher`) al reiniciar.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_Official_Launcher_rodin/) · [CHANGELOG.md](./HyperOS4_Official_Launcher_rodin/CHANGELOG.md)

---

## 7. HyperOS 4 Launcher Mod (Rust/Flutter) `[POCO Fix]`

Versión lista para flashear en dispositivos **POCO** del mod **HyperOS 4 Launcher Mod (Rust/Flutter)** de **🅺🅰🆂🅷🅸 / Mods Center** ([repositorio original en GitLab](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod) · [Telegram — Mods Center](https://t.me/kashis_cringey_stuffs)), conservando intactos todos sus binarios originales (`MiuiHome.apk`, `libkashidock.so` y `HyperLauncherExt.apk`) e integrando el fix automático para POCO y Android 17 sin tener que ejecutar scripts aparte *(no instalar simultáneamente con `#6` `HyperOS 4 Official Launcher for POCO`)*.

* **Qué incluye el mod original de 🅺🅰🆂🅷🅸 / Mods Center:** dock nativo, *soft glass*, búsqueda personalizable, iconos, Recientes avanzados y **HyperLauncherExt** con selector de App Vault (`App Vault MIUI` / `App Vault Global`) y desbloqueo de widgets.
* **Qué añade el `[POCO Fix]` al instalar (`customize.sh`):** detecta automáticamente dispositivos POCO, bloquea conflictos con `hos4_official_launcher_rodin`, crea `system.prop` (`ro.miui.product.home=com.miui.home`), crea el whiteout no destructivo de `/product/priv-app/MiLauncherGlobal` (`.remove` en Hybrid Mount / `mknod c 0 0` en OverlayFS), retira actualizaciones de POCO Launcher en `/data/app/`, añade `FINDER_ACCESS` y `MIUI_FREEFORM_WINDOW` al XML `privapp-permissions` de Android 17 (`enforce`) y asegura/restaura el rol `HOME` al instalar y desinstalar.
* **Recomendado si quieres Super Widgets / widgets de HyperOS:** instálalo junto con **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)** y selecciona **`App Vault MIUI`** en **HyperLauncherExt → Selector de widgets (App Vault)** (reiniciando el launcher después).
* **Requisitos:** requiere «Desmontar módulos por defecto» desactivado + **Hybrid Mount** + **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)** instalado y reiniciado previamente.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_RustLauncherMod_POCO_Fix/) · [CHANGELOG.md](./HyperOS4_RustLauncherMod_POCO_Fix/CHANGELOG.md) · **Autor original (GitLab):** [`mods-center/HyperOS-Rust-Launcher-Mod`](https://gitlab.com/mods-center/HyperOS-Rust-Launcher-Mod)

---

## 8. HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

Módulo systemless de eficiencia limpia estilo AOSP (**0 montajes en `/proc/mounts`, SUSFS-safe y EVONIX-safe**) con **WebUI nativa en KernelSU Next**, enfocado exclusivamente en **RAM/LMKD/ZRAM, I/O UFS, CPU `uclamp`, Doze y fluidez UI** sin solaparse con `POCO-X7-Pro-HyperOS4-Debloat-Optimize v1.4.1`.

* **`system.prop` auditado en vivo (`OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`):** corrige los umbrales agresivos de LMKD en 12 GB ZRAM (`psi_partial=100`, `psi_complete=700`, `thrashing_limit=100`, `decay=25`, `swap_free_low=10`, `ro.lmk.medium=700`, `ro.zram_backing_device_min_free_mb=1536` + overrides live `lmkd_native`), `systemuicompilerfilter=speed`, `heapstartsize=16m`, `madvise` 30 MB, `disable_linear_lookup=on`, `transaction_tracing=false`, `strictmode.disable=true`, `input.video_enabled=false`, `wifi.supplicant_scan_interval=120` y flags anti-anuncios/reportes.
* **WebUI + `apply_profile.sh` (8 claves limpias):** perfiles `balanced` / `battery` / `gaming`, `TUNE_VM_ZRAM` (`page-cluster=0`, `swappiness`, `vfs=60`, `stat_interval=10`), `TUNE_IO` (`iostats=0`/`add_random=0`, preserva **ADIOS/CPQ** de EVONIX), `TUNE_UCLAMP` (acota `background`/`system-background`, respeta PowerHAL en `top-app`), `TUNE_DOZE`, `DISABLE_PHANTOM_PROCS` + `cached_apps_freezer=enabled`, `FORCE_120HZ=0` (respeta `is_smart_fps=1` y `90Hz`) y `THERMAL_SCONFIG=auto` (`-1` stock / `0` / `10`).
* **Reversión completa (`uninstall.sh` / `--restore-all`):** devuelve VM, `iostats`, `uclamp`, Doze, Phantom Procs y refresco a valores stock; incluye killswitch `/data/local/tmp/opti_hyperos_disable`.

📂 **Archivos y cambios:** [Carpeta del módulo](./HyperOS4_OptiHyperOS_AOSP_rodin/) · [CHANGELOG.md](./HyperOS4_OptiHyperOS_AOSP_rodin/CHANGELOG.md)

---

## 9. Cómo instalar y desinstalar

### Instalación
1. Descarga el `.zip` del módulo desde **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)** y cópialo a tu teléfono (por ejemplo, a `/sdcard/Documents/`).
2. *(Para **Xiaomi Dialer**, **90Hz Refresh Rate Unlock**, **5 Notification Icons**, **Official Launcher for POCO**, **Rust Launcher Mod `[POCO Fix]`** y montaje OverlayFS de **Sorry Google Placeholders**)* Verifica que en **KernelSU Next → Ajustes** tengas desactivada la opción **Desmontar módulos por defecto** y el metamódulo **[Hybrid Mount](https://github.com/Hybrid-Mount/meta-hybrid_mount)** instalado y reiniciado. *(Para **Rust Launcher Mod `[POCO Fix]`**, instala y reinicia antes **[DisableApkVerification (`v4`)](https://gitlab.com/mods-center/Apk-Signature-Verification-Patch)**.)*
3. Abre **KernelSU Next → Módulos → Instalar**, selecciona el `.zip` y **reinicia** el teléfono.
4. *(Si instalaste **Flagship Visual Unlock**)* Abre **KernelSU Next → Módulos → WebUI** en la tarjeta del módulo si deseas personalizar cualquiera de los `8` interruptores (por defecto ya trae el perfil **Recomendado `5/8`**). Ve luego a *Ajustes → Pantalla y brillo → Texturas avanzadas* para alternar entre **Transparente (Vidrio Líquido)** y **Clásico**, y a *Ajustes → Pantalla de inicio → Organizar elementos en Recientes* para activar **Apilado**.
5. *(Si instalaste **90Hz Refresh Rate Unlock**)* Ve a *Ajustes → Pantalla y brillo → Frecuencia de actualización → Personalizada* para elegir entre **60 / 90 / 120 Hz**.
6. *(Si instalaste **5 Notification Icons**)* Ve a *Ajustes → Notificaciones y barra de estado → Personalizar visualización de los iconos* para elegir entre **1 / 3 / 5 iconos**.
7. *(Si instalaste **Rust Launcher Mod `[POCO Fix]`** y quieres Super Widgets)* Instala también **[HyperOS App Vault (`mods-center/HyperOS-App-Vault`)](https://gitlab.com/mods-center/HyperOS-App-Vault)**, abre **HyperLauncherExt → Selector de widgets (App Vault) → `App Vault MIUI`** y reinicia el launcher.

### Desinstalación
Desinstala el módulo desde **KernelSU Next → Módulos** y reinicia. Los 8 módulos incluyen `uninstall.sh` para restaurar automáticamente el estado stock.

---

## 10. Integridad (SHA-256)

| Archivo (Releases) | Tamaño | SHA-256 |
|---|---:|---|
| `Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.2-HOS4.zip` | `37,584,202 B` | `69e0ebce67469ed7694fb0f49566dc3e35fe5e19b0265b86787229695f8bab8a` |
| `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip` | `17,211 B` | `ab1478a290bca1ac853267b1749879f2e84fd5f0c086a6d05a3d2219f1c53192` |
| `HyperOS4_90Hz_Unlock_rodin_v1.0.zip` | `2,620 B` | `05d75db2326b956d1ede734460e54a96c14b2c06326c1ace36e4f4c0ad7cb00a` |
| `HyperOS4_5_Notif_Icons_rodin_v1.0.zip` | `9,083 B` | `e13f42561b4ec026780102884b9d7e1d04d501bbe98898c4d45d2376786165d2` |
| `HyperOS4_SorryGoogle_Placeholders_rodin_v1.1.zip` | `371,334 B` | `aa0e4c52a0a55a736dbf6a97c270747b216b3d566eb6e2a831d644de9103dfa3` |
| `HyperOS4_Official_Launcher_rodin_v1.1.zip` | `30,114,319 B` | `ff872e0120b3a90b7b96c84f086a23586b735d1575957de191f350f561b45872` |
| `HyperOS4_RustLauncherMod_v1.4_POCO_Fix.zip` | `37,207,968 B` | `6f72f2bd907f251dc5ec6b49ec0b7f1e17aa88bf436ac7648273a4f2e8504155` |
| `HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip` | `13,068 B` | `f19ae6371c09ac5694a53435aa8866e2ab39c67353e532e86ff5a6c77b5cf486` |
