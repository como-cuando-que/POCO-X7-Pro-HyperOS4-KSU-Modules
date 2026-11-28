> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 5 Notification Icons (`rodin`)

* **ID del módulo:** `hos4_5_notif_icons_rodin`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Release actual:** [notif5icons-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0)

---

## `v1.0` (`versionCode=100`)

### Lanzamiento inicial
* **Overlay RRO estático ultraligero (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`):**
  * Dirigido exclusivamente a `com.android.settings` (`hasCode="false"`, cero código ejecutable), sustituye por nombre de recurso los arrays `notification_icon_counts_entries` y `notification_icon_counts_values` sin modificar `Settings.apk` ni `MiuiSystemUI.apk`.
  * **3 opciones sin crashear Ajustes (`1 / 3 / 5 iconos`):** mantiene el tamaño exacto de 3 elementos que espera el bucle `counts[0..2]` en `IconDisplayCustomizationSettings.setupShowNotificationIconCount()`, reemplazando `Ninguno / 1 / 3` por **`1 icono` / `3 iconos` / `5 iconos`** (`["1", "3", "5"]`).
  * **77 idiomas nativos:** textos generados a partir de las traducciones oficiales de `Settings.apk` (incluidos `es` → `1 icono / 3 iconos / 5 iconos`, `es-rUS` → `1 ícono / 3 íconos / 5 íconos` y `en` → `1 icon / 3 icons / 5 icons`).
  * **Compatible con futuras actualizaciones de HyperOS 4:** `idmap2` enlaza ambos arrays por nombre de recurso (`Constraints: None`), sin depender de los IDs internos de una build concreta.
* **Soporte nativo en `MiuiSystemUI`:** `NotificationIconObserver` y `NotificationIconContainerStatusBarViewModel` ya aceptan `status_bar_show_notification_icon = 5` (`iconLimit=5`) sin parchear `SystemUI`.
* **Verificado en vivo en `OS4.0.1.0.XOJEUXM`:** `STATE_ENABLED` (`mPriority=61`), `idmap` mapeando `notification_icon_counts_entries` y `notification_icon_counts_values`, `iconLimit=5`, `SELinux=Enforcing`, `0` crashes.
* **Desinstalación limpia (`uninstall.sh`):** limpia la caché del overlay en `package_cache` y programa un script one-shot autolimpiable que restablece `status_bar_show_notification_icon` a `3` tras reiniciar si `5` estaba seleccionado (se cancela automáticamente si el módulo fue reinstalado).
* **Requisitos:** «Desmontar módulos por defecto» desactivado + **Hybrid Mount** activo *(**no** requiere `DisableApkVerification`; cero particiones modificadas)*.

### Integridad
* **Archivo:** `HyperOS4_5_Notif_Icons_rodin_v1.0.zip` (`9,083 B`)
* **SHA-256:** `e13f42561b4ec026780102884b9d7e1d04d501bbe98898c4d45d2376786165d2`
