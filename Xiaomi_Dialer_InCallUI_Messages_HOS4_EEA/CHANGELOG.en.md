> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)

* **Module ID:** `xiaomi_dialer_mms_hos4_eea`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [dialer-v1.1-HOS4](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/dialer-v1.1-HOS4)

---

## `v1.1-HOS4` (`versionCode=110`)

### What's New & Changes
* **Safety-guarded boot automation (`service.sh`):**
  * Waits for `sys.boot_completed=1` and verifies that all 3 Xiaomi packages (`com.android.contacts`, `com.android.incallui`, `com.android.mms`) mounted properly before touching any Google package.
  * Automatically uninstalls (for user `0`) `com.google.android.dialer`, `com.google.android.apps.messaging`, `com.google.android.contacts`, and `com.android.phone.cust.overlay.miui`.
  * Automatically sets default roles `android.app.role.DIALER` (`com.android.contacts`) and `android.app.role.SMS` (`com.android.mms`).
* **100 % reversible uninstallation (`uninstall.sh`):**
  * Clears `/data/system/package_cache` entries for `MiuiContacts`, `MiuiInCallUI`, and `MiuiMms`.
  * Drops a self-deleting one-shot script (`/data/adb/service.d/restore_google_telephony_once.sh`) that restores all 4 Google packages via `cmd package install-existing` and reassigns `DIALER`/`SMS` roles to Google on next boot (canceling itself automatically if the module is reinstalled).
* **Packaging & metadata:**
  * Updated `author=como-cuando-que & Antigravity` in `module.prop`.
  * Versioned filename (`Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip`) and validated scripts with Unix `LF`, `0755`/`0644` permissions, and `sh -n` syntax checks.

### Integrity
* **File:** `Xiaomi_Dialer_InCallUI_Messages_HOS4_EEA_v1.1-HOS4.zip` (`37,597,246 B`)
* **SHA-256:** `0419145917c2e24d06e1e4f2d4630e17998ddf1f80cf663288ea0675c9743d20`

---

## `v1.0-HOS4` (`versionCode=100`)

### Initial Release
* Initial KernelSU Next module mounting the 3 official signed Xiaomi APKs into `/system_ext/priv-app/`: `MiuiContacts` (`18.30.00.75`), `MiuiInCallUI` (`40.01.63`, with Call Recorder), and `MiuiMms` (`18.0.0.54-gl`).
* Added `/system_ext/etc/permissions/privapp-permissions-xiaomi-dialer-eea.xml` with all **65 `signature|privileged` permissions** required by Android 17 (`ro.control_privapp_permissions=enforce`), preventing bootloops and `privapp` errors.
* Removing Google telephony apps and assigning `DIALER`/`SMS` roles had to be performed manually or via an external script.
