> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

* **ID del módulo:** `hos4_90hz_unlock_rodin`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Release actual:** [refresh90hz-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0)

---

## `v1.0` (`versionCode=100`)

### Lanzamiento inicial
* **Parcheo dinámico de `device_features` al instalar (`customize.sh`):**
  * Lee el archivo real `/product/etc/device_features/rodin.xml` del teléfono durante la instalación y genera su versión parcheada dentro del módulo (`$MODPATH/system/product/etc/device_features/rodin.xml`), insertando únicamente `<item>90</item>` dentro de `<integer-array name="fpsList">` (`120 / 90 / 60 Hz`).
  * **Compatible con futuras actualizaciones de HyperOS 4:** al parchear dinámicamente el XML propio de cada build (en lugar de incluir un XML estático fijo), no sobrescribe cambios futuros de Xiaomi.
  * **Idempotente y con validación:** comprueba si `<item>90</item>` ya está presente (sin duplicarlo al reinstalar) y verifica que el número de líneas resultante sea exactamente `+1` antes de completar el flasheo.
* **Desbloqueo nativo en Ajustes:** hace visible la opción **`90 Hz`** junto a **`60 Hz`** y **`120 Hz`** en *Ajustes → Pantalla y brillo → Frecuencia de actualización → Personalizada*, aprovechando el modo hardware `90.0 Hz` (`id=4`, `hwcId=3`) soportado nativamente por el panel AMOLED del POCO X7 Pro.
* **Desinstalación limpia (`uninstall.sh`):** si al desinstalar el módulo estaba seleccionado `90 Hz`, programa un script one-shot autolimpiable que restablece `user_refresh_rate` y `miui_refresh_rate` a `120` tras reiniciar (se cancela automáticamente si el módulo fue reinstalado).
* **Requisitos:** «Desmontar módulos por defecto» desactivado + **Hybrid Mount** activo *(**no** requiere `DisableApkVerification`; cero particiones modificadas)*.

### Integridad
* **Archivo:** `HyperOS4_90Hz_Unlock_rodin_v1.0.zip` (`2,620 B`)
* **SHA-256:** `05d75db2326b956d1ede734460e54a96c14b2c06326c1ace36e4f4c0ad7cb00a`
