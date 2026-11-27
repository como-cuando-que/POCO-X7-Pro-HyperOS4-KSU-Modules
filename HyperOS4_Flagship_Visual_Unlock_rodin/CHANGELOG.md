# Changelog — HyperOS 4 Flagship Visual Unlock (`rodin`)

- **ID del módulo:** `hos4_flagship_visual_rodin`
- **Autores:** `como-cuando-que` & Antigravity
- **Objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)

---

## `v1.1` (`versionCode=110`)

**Archivo:** `HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`  
**SHA-256:** `edf24fd5a9dd38a0e923b847617926595bc13288a94c25e122ef397590c36611`

### Cambios y pulido
- **Eliminada `persist.sys.device.freeform_hwui_shadow_supported`:** retirada de `post-fs-data.sh` para mantener las ventanas flotantes sin sombras HWUI extra (valor stock `false`), evitando propiedades inefectivas en `post-fs-data`.
- **Desinstalación 100 % sin rastros (`uninstall.sh`):** añadida la eliminación de `persist.sys.background_blur_setting` en `/data/property/persistent_properties` (clave que guarda el launcher al activar el efecto), junto con `background_blur_supported`, `background_blur_status_default`, `advanced_visual_release`, `bionic_material_supported` y la limpieza en `Settings.Secure`.
- **Metadatos, autoría y empaquetado:**
  - Corregidas la descripción de `module.prop` y la salida de `customize.sh` para reflejar con precisión las **8 propiedades activas** (sin referencias a `AssisRThread` ni a sombras HWUI).
  - Autor actualizado a `como-cuando-que & Antigravity` en `module.prop`.
  - Nombre de archivo versionado (`HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip`).
- **Verificado en dispositivo (`OS4.0.1.0.XOJEUXM`):** `isBionicsEnabled=true`, `blurFeatureSupportedOnDevice=true`, `computilityLevel=2025-5`, `computilityV2.cpulevel=2` (stock), `SELinux=Enforcing`, `FATAL_CRASHES=0`, `GLASS_FAILS=0`.

---

## `v1.0` (`versionCode=100`)

### Lanzamiento inicial
- Creación del módulo KernelSU Next con inyección no persistente (`resetprop -n` en `post-fs-data.sh`, sin modificar archivos del sistema ni particiones).
- **Nivel 1 — Motor visual HyperOS 4:**
  - `persist.sys.background_blur_supported=true` y `persist.sys.background_blur_status_default=true` (Texturas Avanzadas + desenfoque en gradiente).
  - `persist.sys.advanced_visual_release=5` (`GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle` v5 en Centro de Control, *Boost Blur* y animaciones curvas de menús emergentes).
  - `persist.sys.bionic_material_supported=true` (Vidrio Líquido / *Bionic Material* con refracción GPU en `libhwui.so` y selector nativo **Clásico / Transparente** en Ajustes).
- **Nivel 2 seguro — Funciones capadas por *Computility* (sin tocar RAM/ZRAM ni kernel):**
  - `persist.sys.computility.cpulevel=5` y `gpulevel=5` (`HIGH`: shader GPU AGSL animado en el reproductor de música / Super Isla).
  - `persist.sys.computilityV2.gpulevel=3` y `devicelevel=3` (`HIGH_V2`: fuentes variables en el reloj de pantalla de bloqueo, animación fluida de rotación en ventanas flotantes, perfil `bloom_stroke` para MediaTek gama alta y hasta 20 notificaciones en bloqueo).
  - `persist.sys.computilityV2.cpulevel` mantenido en `2` (stock) para dejar intacto `UnifiedMemoryUtils` (gestión de RAM/ZRAM).
- **Desinstalación limpia (`uninstall.sh`):** limpieza de propiedades y script one-shot autolimpiable para borrar `background_blur_enable`, `material_style` y `material_style_selected` en `Settings.Secure`.
- Incluía experimentalmente `persist.sys.device.freeform_hwui_shadow_supported=true` (retirada en `v1.1`).
