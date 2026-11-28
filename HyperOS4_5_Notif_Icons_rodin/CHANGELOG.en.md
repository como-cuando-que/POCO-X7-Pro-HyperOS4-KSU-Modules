> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 5 Notification Icons (`rodin`)

* **Module ID:** `hos4_5_notif_icons_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [notif5icons-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/notif5icons-v1.0)

---

## `v1.0` (`versionCode=100`)

### Initial Release
* **Lightweight static RRO overlay (`/product/overlay/HyperOS4NotifIcons5Overlay.apk`):**
  * Targets `com.android.settings` only (`hasCode="false"`, zero executable code), overriding `notification_icon_counts_entries` and `notification_icon_counts_values` by resource name without modifying `Settings.apk` or `MiuiSystemUI.apk`.
  * **3 crash-free options (`1 / 3 / 5 icons`):** preserves the exact 3-element size expected by the hardcoded `counts[0..2]` loop in `IconDisplayCustomizationSettings.setupShowNotificationIconCount()`, replacing `None / 1 / 3` with **`1 icon` / `3 icons` / `5 icons`** (`["1", "3", "5"]`).
  * **77 native locales:** localized strings generated directly from official `Settings.apk` translations (including `en` → `1 icon / 3 icons / 5 icons`, `es` → `1 icono / 3 iconos / 5 iconos`, and `es-rUS` → `1 ícono / 3 íconos / 5 íconos`).
  * **Forward-compatible across HyperOS 4 updates:** `idmap2` binds both arrays by resource name (`Constraints: None`), independent of build-specific resource IDs.
* **Native `MiuiSystemUI` support:** `NotificationIconObserver` and `NotificationIconContainerStatusBarViewModel` natively honor `status_bar_show_notification_icon = 5` (`iconLimit=5`) with zero SystemUI patching.
* **Live-verified on `OS4.0.1.0.XOJEUXM`:** `STATE_ENABLED` (`mPriority=61`), `idmap` mapping both `notification_icon_counts_entries` and `notification_icon_counts_values`, `iconLimit=5`, `SELinux=Enforcing`, `0` crashes.
* **Clean uninstallation (`uninstall.sh`):** clears the overlay entry in `package_cache` and drops a self-deleting one-shot script that restores `status_bar_show_notification_icon` to `3` on next boot if `5` was active (canceling itself automatically if the module is reinstalled).
* **Requirements:** «Unmount modules by default» disabled + **Hybrid Mount** active *(does **not** require `DisableApkVerification`; zero ROM partitions modified)*.

### Integrity
* **File:** `HyperOS4_5_Notif_Icons_rodin_v1.0.zip` (`9,083 B`)
* **SHA-256:** `e13f42561b4ec026780102884b9d7e1d04d501bbe98898c4d45d2376786165d2`
