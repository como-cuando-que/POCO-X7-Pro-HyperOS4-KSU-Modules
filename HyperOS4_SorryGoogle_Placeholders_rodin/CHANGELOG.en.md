> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 Sorry Google Placeholders (`v6.7`)

* **Module ID:** `hos4_sorry_google_placeholders`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity** *(placeholder APKs by [`rushiranpise/sorry-google`](https://github.com/rushiranpise/sorry-google))*
* **Target Environment:** POCO X7 Pro (`rodin_eea`) — HyperOS 4 EEA (`OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37)
* **Latest Release:** [sorrygoogle-v1.0](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/sorrygoogle-v1.0)

---

## `v1.0` (`versionCode=100`)

### New & Changed
* **Initial release** bundling all **3 empty placeholder APKs** from [`rushiranpise/sorry-google` **v6.7**](https://github.com/rushiranpise/sorry-google/releases/tag/v6.7) (`versionName=6.7`, `versionCode=99999`, `hasCode=false`, `0` permissions, `0` services/receivers):
  1. **`com.google.android.verifier`** (`Android Developer Verifier` — `verifier-release.apk`, `125,390 B`): because it is a preinstalled privileged system app at `/product/priv-app/AndroidDeveloperVerifier/`, the module first removes any active Google Play update in `/data/app/` (`cmd package uninstall-system-updates`), clears stale `package_cache`/`dalvik-cache`, and systemlessly mounts the placeholder via **Hybrid Mount (OverlayFS)** *(with an automatic `mount --bind` fallback in `post-fs-data.sh` when no metamodule/Magisk is present)*.
  2. **`com.google.android.safetycore`** (`Android System SafetyCore` — `safetycore-release.apk`, `125,394 B`): automatically uninstalls any real Google-signed build in `/data/app/` and installs the `v6.7` placeholder (`versionCode=99999`) to prevent silent Play Store reinstallation.
  3. **`com.google.android.contactkeys`** (`Android System Key Verifier` — `contactkeys-release.apk`, `125,384 B`): automatically uninstalls any real Google-signed build in `/data/app/` and installs the `v6.7` placeholder (`versionCode=99999`).
* **Boot-time self-check (`service.sh`):** verifies all 3 packages by SHA-256 after boot, clears any leftover `/data/app/` update of `verifier`, and writes a status summary to `/data/local/tmp/sorry_google_placeholders.log`.
* **100 % clean rollback (`uninstall.sh`):** clears `package_cache`/`dalvik-cache` and data for `com.google.android.verifier` so the stock `/product/priv-app/` APK restores cleanly on reboot, and drops a self-deleting one-shot script (`/data/adb/service.d/cleanup_sorry_google_once.sh`) that removes `safetycore` and `contactkeys` only if their SHA-256 still matches `sorry-google v6.7`.
* **Live-verified on `OS4.0.1.0.XOJEUXM` (Android 17 `enforce`):** all 3 packages active at `versionName=6.7` / `versionCode=99999` with exact SHA-256 match, `Hybrid Mount` in `overlay` mode (`is_mounted=true`, `mount_error=null`), `/data/app/*/*verifier*` clean, `SELinux=Enforcing`, `0` running processes, `0` `privapp` errors, `0` crashes, and `0` tombstones.

### Integrity
* **File:** `HyperOS4_SorryGoogle_Placeholders_rodin_v1.0.zip` (`370,531 B`)
* **SHA-256:** `27464c04c35075d30a6d9f341c69e1ce0e5a94eda0c8bda19acf51c22ca26dca`
