> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 90Hz Refresh Rate Unlock (`rodin`)

* **Module ID:** `hos4_90hz_unlock_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [refresh90hz-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/refresh90hz-v1.0)

---

## `v1.0` (`versionCode=100`)

### Initial Release
* **Dynamic `device_features` patching at install time (`customize.sh`):**
  * Reads the device's live `/product/etc/device_features/rodin.xml` during flashing and writes the patched copy inside the module (`$MODPATH/system/product/etc/device_features/rodin.xml`), inserting only `<item>90</item>` into `<integer-array name="fpsList">` (`120 / 90 / 60 Hz`).
  * **Future-proof across HyperOS 4 updates:** patching the ROM's own XML dynamically avoids overwriting Xiaomi's future changes with a stale static file.
  * **Idempotent & verified:** detects if `<item>90</item>` is already present (safe to reflash over itself) and verifies an exact `+1` line diff before completing installation.
* **Native Settings UI unlock:** exposes **`90 Hz`** alongside **`60 Hz`** and **`120 Hz`** under *Settings → Display & brightness → Refresh rate → Custom*, unlocking the panel's native `90.0 Hz` hardware mode (`id=4`, `hwcId=3`).
* **Clean uninstallation (`uninstall.sh`):** if `90 Hz` was active when uninstalling, drops a self-deleting one-shot script that restores `user_refresh_rate` and `miui_refresh_rate` to `120` on next boot (canceling itself automatically if the module is reinstalled).
* **Requirements:** «Unmount modules by default» disabled + **Hybrid Mount** active *(does **not** require `DisableApkVerification`; zero ROM partitions modified)*.

### Integrity
* **File:** `HyperOS4_90Hz_Unlock_rodin_v1.0.zip` (`2,620 B`)
* **SHA-256:** `05d75db2326b956d1ede734460e54a96c14b2c06326c1ace36e4f4c0ad7cb00a`
