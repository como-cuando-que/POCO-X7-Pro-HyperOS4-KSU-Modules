> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

* **ID del módulo:** `xiaomi_dialer_mms_hos4_eea`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Release actual:** [dialer-v1.1-HOS4](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.1-HOS4)

---

## `v1.1-HOS4` (`versionCode=110`)

### Novedades y cambios
* **Automatización segura en el arranque (`service.sh`):**
  * Espera a `sys.boot_completed=1` y ejecuta una guarda de seguridad verificando que los 3 paquetes Xiaomi (`com.android.contacts`, `com.android.incallui`, `com.android.mms`) estén montados antes de retirar ningún paquete de Google.
  * Desinstala automáticamente para el usuario `0` `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts` y `com.android.phone.cust.overlay.miui`.
  * Asigna automáticamente los roles predeterminados `android.app.role.DIALER` (`com.android.contacts`) y `android.app.role.SMS` (`com.android.mms`).
* **Desinstalación 100 % reversible (`uninstall.sh`):**
  * Limpia la caché de paquetes (`/data/system/package_cache`) de `MiuiContacts`, `MiuiInCallUI` y `MiuiMms`.
  * Crea un script one-shot autolimpiable (`/data/adb/service.d/restore_google_telephony_once.sh`) que, tras reiniciar, restaura los 4 paquetes de Google con `cmd package install-existing` y reasigna los roles `DIALER` y `SMS` a Google (se cancela automáticamente si detecta que el módulo fue reinstalado).
* **Empaquetado y metadatos:**
  * Autor actualizado a `como-cuando-que & Antigravity` en `module.prop`.
  * Nombre de archivo versionado (`Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip`) y scripts validados con saltos `LF`, permisos `0755`/`0644` y `sh -n` sin errores.

### Integridad
* **Archivo:** `Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip` (`37,597,246 B`)
* **SHA-256:** `0419145917c2e24d06e1e4f2d4630e17998ddf1f80cf663288ea0675c9743d20`

---

## `v1.0-HOS4` (`versionCode=100`)

### Lanzamiento inicial
* Empaquetado inicial del módulo KernelSU Next para montar en `/system_ext/priv-app/` los 3 APKs oficiales firmados de Xiaomi: `MiuiContacts` (`18.30.00.75`), `MiuiInCallUI` (`40.01.63`, con grabación de llamadas) y `MiuiMms` (`18.0.0.54-gl`).
* Añadido `/system_ext/etc/permissions/privapp-permissions-xiaomi-dialer-eea.xml` con los **65 permisos `signature|privileged`** exigidos por Android 17 (`ro.control_privapp_permissions=enforce`), evitando bootloops y errores de permisos privilegiados.
* El retiro de las apps de telefonía de Google y la asignación de roles `DIALER`/`SMS` debían realizarse manualmente o mediante un script externo.
