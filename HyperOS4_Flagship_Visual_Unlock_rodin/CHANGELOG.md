> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 Flagship Visual Unlock (`rodin`)

* **ID del módulo:** `hos4_flagship_visual_rodin`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea` / `rodin_global`) — HyperOS 4 (`OS4.0.1.0.XOJEUXM` / `OS4.0.2.0.XOJMIXM`, Android 17 / SDK 37)
* **Release actual:** [visual-v2.0.1](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0.1) · **Anterior:** [visual-v2.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v2.0)

---

## `v2.0.1` (`versionCode=201`)

### Corrección crítica (Hotfix)
* **Eliminación total de `resetprop -p -d` y `--delete` en `post-fs-data.sh`, `visualctl.sh` y `uninstall.sh`:**
  * Al desactivar interruptores como `BLUR=0` o `LIQUID_GLASS=0`, `ksud resetprop -p -d` reescribía `/data/property/persistent_properties` con permisos `0666` en KernelSU Next `v3.4.2` / Android 17, provocando que `init` descartara propiedades persistentes previas del usuario (`persist.miui.extm.enable=0`, `persist.traced.enable=0`, `persist.security.adbinstall=1`, etc.).
  * Ahora `post-fs-data.sh` inyecta únicamente propiedades en memoria con **`resetprop -n`**, y tanto `visualctl.sh` como `cleanup_hos4_visual_once.sh` (`uninstall.sh`) sincronizan propiedades persistentes usando exclusivamente **`setprop` nativo de Android** (atómico vía `init`, manteniendo `/data/property/persistent_properties` intacto en modo `0600`).
* **WebUI (`webroot/index.html`):** marca también `BLUR`, `LIQUID_GLASS` y `VISUAL_GEN5` con estado de reinicio pendiente en cuanto se modifican en la sesión actual y actualiza el texto de `VISUAL_GEN5` (`advanced_visual_release=0`).

### Integridad
* **Archivo:** `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.1.zip` (`17,211 B`)
* **SHA-256:** `ab1478a290bca1ac853267b1749879f2e84fd5f0c086a6d05a3d2219f1c53192`

---

## `v2.0` (`versionCode=200`)

### Novedades y cambios
* **Interfaz WebUI nativa en KernelSU Next (`webroot/index.html`):**
  * Permite activar o desactivar individualmente **8 interruptores** divididos en **Motor Visual Flagship** (5 activados por defecto) y **Opciones Avanzadas / Experimentales** (3 desactivadas por defecto).
  * Cada tarjeta detalla explícitamente **qué activa al encenderlo** y **qué desactiva / devuelve a stock al apagarlo**, junto con sus propiedades en vivo (`getprop`) y estado (`Activo en sistema` / `Stock en sistema` / `Reinicio pendiente`).
  * Incluye **3 perfiles rápidos de 1 toque** (**Recomendado 5/8**, **Activar todo 8/8**, **Todo en Stock 0/8**), selector **ES/EN**, tema claro/oscuro automático y botón de reinicio.
* **Controlador unificado (`visualctl.sh`) y configuración persistente (`/data/adb/hos4_visual_unlock/config.conf`):**
  * La configuración sobrevive a reinstalaciones/actualizaciones del módulo.
  * Añadidas las **3 opciones avanzadas** desactivadas por defecto:
    1. `COMPUTILITY_V2_CPU`: sube `persist.sys.computilityV2.cpulevel` a `3` (cambia umbrales de `UnifiedMemoryUtils` para gama Ultra).
    2. `FREEFORM_SHADOW`: activa `persist.sys.device.freeform_hwui_shadow_supported=true` en propiedades persistentes antes del arranque de `SystemUI` (en `v1.0` no aplicaba por cargarse `persistent_properties` después de `post-fs-data`).
    3. `FREEFORM_CORNER`: activa `persist.sys.device.freeform_hwui_corner_supported=true` (esquinas redondeadas HWUI en `MultiTaskingCornerShadowController`).
  * Actualización dinámica de la descripción en `module.prop`, soporte de consola en `action.sh`, sincronización post-arranque en `service.sh` y desinstalación sin rastros en `uninstall.sh`.
* **Verificado en vivo (`OS4.0.2.0.XOJMIXM`, `rodin_global`):** perfil por defecto `5/8` activo (`isBionicsEnabled=true`, `advanced_visual_release=6`, `computility=5/5`, `computilityV2=3/3/2`), pruebas `visualctl.sh` (`status`, `set`, `preset`) con JSON válido, `SELinux=Enforcing`, `0` tombstones, `0` ANRs y `0` crashes (`E`/`F`).

### Integridad
* **Archivo:** `HyperOS4_Flagship_Visual_Unlock_rodin_v2.0.zip` (`17,522 B`)
* **SHA-256:** `a54edce4f9be904679c47536fd0a4def49004863626468fd7a6292207d5d7d95`

---

## `v1.1` (`versionCode=110`)

### Novedades y cambios
* **Eliminada `persist.sys.device.freeform_hwui_shadow_supported`:** retirada de `post-fs-data.sh` para mantener las ventanas flotantes sin sombras HWUI extra (valor stock `false`) y evitar propiedades inefectivas en `post-fs-data`.
* **Desinstalación 100 % sin rastros (`uninstall.sh`):** añadida la eliminación de `persist.sys.background_blur_setting` en `/data/property/persistent_properties` (clave generada por el launcher al activar el efecto), junto con `background_blur_supported`, `background_blur_status_default`, `advanced_visual_release`, `bionic_material_supported` y la limpieza en `Settings.Secure`.
* **Metadatos, autoría y empaquetado:**
  * Corregidas la descripción de `module.prop` y la salida de `customize.sh` para reflejar exactamente las **8 propiedades activas** (sin referencias a `AssisRThread` ni a sombras HWUI).
  * Autor actualizado a `como-cuando-que & Antigravity` en `module.prop` y nombre versionado (`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`).
* **Verificado en dispositivo (`OS4.0.1.0.XOJEUXM`):** `isBionicsEnabled=true`, `blurFeatureSupportedOnDevice=true`, `computilityLevel=2025-5`, `computilityV2.cpulevel=2` (stock), **Recientes Apilados (`task_stack_view_layout_style = 2`) desbloqueados nativamente en POCO Launcher stock (`8.01.02.9248`)**, `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

### Integridad
* **Archivo:** `HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip` (`2,954 B`)
* **SHA-256:** `edf24fd5a9dd38a0e923b847617926595bc13288a94c25e122ef397590c36611`

---

## `v1.0` (`versionCode=100`)

### Lanzamiento inicial
* Creación del módulo KernelSU Next con inyección no persistente (`resetprop -n` en `post-fs-data.sh`, sin modificar archivos del sistema ni particiones).
* **Nivel 1 — Motor visual HyperOS 4:**
  * `persist.sys.background_blur_supported=true` y `persist.sys.background_blur_status_default=true` (Texturas Avanzadas + desenfoque en gradiente).
  * `persist.sys.advanced_visual_release=5` (`GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle` v5 en Centro de Control, *Boost Blur* y animaciones curvas de menús emergentes).
  * `persist.sys.bionic_material_supported=true` (Vidrio Líquido / *Bionic Material* con refracción GPU en `libhwui.so` y selector nativo **Clásico / Transparente** en Ajustes).
* **Nivel 2 seguro — Funciones capadas por *Computility* (sin tocar RAM/ZRAM ni kernel):**
  * `persist.sys.computility.cpulevel=5` y `gpulevel=5` (`HIGH`: shader GPU AGSL animado en el reproductor de música / Super Isla).
  * `persist.sys.computilityV2.gpulevel=3` y `devicelevel=3` (`HIGH_V2`: fuentes variables en el reloj de bloqueo, animación fluida al rotar ventanas flotantes, perfil `bloom_stroke` para MediaTek gama alta y hasta 20 notificaciones en bloqueo).
  * `persist.sys.computilityV2.cpulevel` mantenido en `2` (stock) para dejar intacto `UnifiedMemoryUtils` (gestión de RAM/ZRAM).
* **Desinstalación limpia (`uninstall.sh`):** limpieza de propiedades y script one-shot autolimpiable para borrar `background_blur_enable`, `material_style` y `material_style_selected` en `Settings.Secure`.
* Incluía experimentalmente `persist.sys.device.freeform_hwui_shadow_supported=true` (retirada en `v1.1`).
