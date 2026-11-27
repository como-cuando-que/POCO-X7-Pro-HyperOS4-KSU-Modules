🌐 **Idioma / Language:** **Español** | [English](./README.en.md)

# Módulos KernelSU Next para POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (Android 17)

Colección de módulos propios para **KernelSU Next**, diseñados y verificados en el **POCO X7 Pro (`rodin_eea`)** con **HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)** y kernel stock o **EVONIX 4.6.1**.

- **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
- **Descargas `.zip` listas para flashear:** [GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)
- **Guía principal de limpieza y optimización:** [POCO-X7-Pro-HyperOS4-Debloat-Optimize](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize)
- **Historial general de cambios:** [CHANGELOG.md](./CHANGELOG.md)

> [!NOTE]
> Cada carpeta del repositorio contiene los **archivos completos del módulo sin comprimir** (`module.prop`, scripts, permisos y APKs) junto con su `CHANGELOG.md` para transparencia y auditoría. Los paquetes `.zip` listos para instalar en **KernelSU Next** se publican en **[GitHub Releases](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases)**.

---

## Módulos incluidos

| Módulo | ID | Versión | Descarga `.zip` (Releases) | Archivos / Changelog | Tamaño | SHA-256 |
|---|---|---|---|---|---|---|
| **Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)** | `xiaomi_dialer_mms_hos4_eea` | `v1.1-HOS4` | [Release `dialer-v1.1-HOS4`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.1-HOS4) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/dialer-v1.1-HOS4/Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip) | [Carpeta](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/) · [CHANGELOG](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/CHANGELOG.md) | `37,597,246 B` (~35.9 MiB) | `0419145917c2e24d06e1e4f2d4630e17998ddf1f80cf663288ea0675c9743d20` |
| **HyperOS 4 Flagship Visual Unlock (`rodin`)** | `hos4_flagship_visual_rodin` | `v1.1` | [Release `visual-v1.1`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/visual-v1.1) · [`.zip` directo](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/download/visual-v1.1/HyperOS4_Flagship_Visual_Unlock_rodin_v1.1.zip) | [Carpeta](./HyperOS4_Flagship_Visual_Unlock_rodin/) · [CHANGELOG](./HyperOS4_Flagship_Visual_Unlock_rodin/CHANGELOG.md) | `2,954 B` (~2.9 KB) | `edf24fd5a9dd38a0e923b847617926595bc13288a94c25e122ef397590c36611` |

---

## 1. Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

Reemplaza de forma segura y 100 % reversible las apps de telefonía de Google por las apps oficiales firmadas de Xiaomi (con grabación de llamadas nativa), totalmente compatible con la política `enforce` de `privapp-permissions` de Android 17.

### Qué incluye
- Monta en `/system_ext/priv-app` (sin modificar particiones del sistema):
  - `MiuiContacts` (`com.android.contacts` `18.30.00.75`)
  - `MiuiInCallUI` (`com.android.incallui` `40.01.63` con grabación de llamadas)
  - `MiuiMms` (`com.android.mms` `18.0.0.54-gl`)
- Incluye `privapp-permissions-xiaomi-dialer-eea.xml` con los **65 permisos `signature|privileged`** exigidos por Android 17 (`0` errores de `privapp`).
- **Guarda de seguridad (`service.sh`):** al terminar el arranque verifica que los 3 paquetes Xiaomi montaron correctamente antes de retirar (para el usuario `0`) `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts` y `com.android.phone.cust.overlay.miui`, y fija automáticamente los roles `DIALER` y `SMS` a Xiaomi.
- **Reversión automática (`uninstall.sh`):** al desinstalar el módulo y reiniciar, limpia la caché de paquetes de las 3 apps Xiaomi y restaura automáticamente las 4 apps de telefonía de Google y sus roles predeterminados.

📂 Carpeta del módulo: [Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/](./Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA/)

---

## 2. HyperOS 4 Flagship Visual Unlock (`rodin`)

Desbloquea el motor visual completo de gama alta que ya viene compilado en HyperOS 4 EEA (`libhwui.so`, `framework.jar`, `MiuiSystemUI`, `MIUISystemUIPlugin` y `Settings`), inyectando únicamente **8 propiedades no persistentes** vía `resetprop -n` en `post-fs-data.sh`. **No modifica ningún archivo del sistema, ni el kernel, ni la gestión de RAM/ZRAM.**

### Qué activa (**Nivel 1 + Nivel 2 seguro**)

**Nivel 1 — Motor visual HyperOS 4:**
- **Texturas avanzadas** (`persist.sys.background_blur_supported=true`, `persist.sys.background_blur_status_default=true`): desenfoque gaussiano y en gradiente en tiempo real + interruptor en *Ajustes → Pantalla y brillo → Texturas avanzadas*.
- **Vidrio Líquido / *Bionic Material*** (`persist.sys.bionic_material_supported=true`): refracción GPU real (`drawRectMiGlass` en `libhwui.so`) + selector nativo **Clásico / Transparente** en Ajustes.
- **Generación visual HyperOS 4** (`persist.sys.advanced_visual_release=5`): desbloquea `GlassBloom`, `MiBloomStroke`, `MiColorAdjust`, `MiBackgroundStyle` v5 en Centro de Control, *Boost Blur* y animaciones curvas de menús emergentes.

**Nivel 2 seguro — Funciones capadas por *Computility* (sin tocar RAM ni kernel):**
- `persist.sys.computility.cpulevel=5` y `gpulevel=5` (`HIGH`): activa el **shader GPU AGSL animado** en el reproductor de música / Super Isla.
- `persist.sys.computilityV2.gpulevel=3` y `devicelevel=3` (`HIGH_V2`): desbloquea **fuentes variables (*Variable Font*)** en el reloj de bloqueo, **animación fluida al rotar ventanas flotantes**, perfil `bloom_stroke` específico para MediaTek gama alta y hasta **20 notificaciones** en pantalla de bloqueo.
- **Intactos de fábrica:** `persist.sys.computilityV2.cpulevel` se conserva en `2` (no altera `UnifiedMemoryUtils` ni la gestión de RAM/ZRAM) y las sombras HWUI de ventanas flotantes se mantienen stock (`false`).
- **Desinstalación sin rastros (`uninstall.sh`):** elimina las entradas persistentes generadas por el sistema/launcher y limpia `background_blur_enable`, `material_style` y `material_style_selected` en `Settings.Secure` al reiniciar.

📂 Carpeta del módulo: [HyperOS4_Flagship_Visual_Unlock_rodin/](./HyperOS4_Flagship_Visual_Unlock_rodin/)

---

## Requisitos e instalación

1. **Requisitos:** POCO X7 Pro (`rodin_eea`) en **HyperOS 4 EEA (Android 17)** con **KernelSU Next** (y **Hybrid Mount** recomendado para módulos con `/system_ext`).
2. Descarga el `.zip` del módulo deseado y pásalo a tu teléfono (por ejemplo, a `/sdcard/Documents/`).
3. Abre **KernelSU Next → Módulos → Instalar** y selecciona el `.zip`.
4. **Reinicia** el teléfono.
5. *(Solo para Flagship Visual Unlock)* Entra a **Ajustes → Pantalla y brillo → Texturas avanzadas** para alternar libremente entre **Transparente (Vidrio Líquido)** y **Clásico**.

### Desinstalación
Desinstala el módulo desde **KernelSU Next → Módulos** y reinicia. Ambos módulos incluyen `uninstall.sh` para restaurar el estado stock automáticamente.
