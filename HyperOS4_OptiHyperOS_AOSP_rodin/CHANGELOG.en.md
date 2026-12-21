> 🌐 [Español](CHANGELOG.md) | **English**

# Changelog — HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

* **Module ID:** `opti_hyperos_rodin`
* **Authors:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Target Environment:** POCO X7 Pro (`rodin_global` / `rodin_eea`) — HyperOS 4 (`OS4.0.2.0.XOJMIXM` / `OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37) + EVONIX 4.6.1 Kernel
* **Latest Release:** [optihyperos-v2.3](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3)

---

## `v2.3` (`versionCode=230`)

### New & Changed
* **Pure AOSP-clean efficiency focus** with zero overlap against [`POCO-X7-Pro-HyperOS4-Debloat-Optimize`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize) (`v1.4.1`) and **0 mounts in `/proc/mounts` (SUSFS-safe)**:
  * **Android 17 LMKD & zRAM (`system.prop`):** tunes HyperOS 4's aggressive stock thresholds on 12 GB ZRAM (`psi_partial=100`, `psi_complete=700`, `thrashing_limit=100`, `decay=25`, `swap_free_low=10`, `ro.lmk.medium=700`, `ro.zram_backing_device_min_free_mb=1536` + live `persist.device_config.lmkd_native.*` triggers).
  * **ART / Dalvik / SurfaceFlinger / Wi-Fi (`system.prop`):** `dalvik.vm.systemuicompilerfilter=speed`, `heapstartsize=16m`, `madvise.vdex/odex=31457280`, `artfile=0`, `debug.alloc=0`, `persist.fsck.disable_linear_lookup=on`, `debug.sf.enable_transaction_tracing=false`, `persist.sys.strictmode.disable=true`, `ro.input.video_enabled=false`, `wifi.supplicant_scan_interval=120`, and anti-ad/log flags.
  * **Leaves `debug.sf.enable_gl_backpressure` untouched (stock `0` on Mali-G720)** and avoids duplicating props already native to `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`.
* **Runtime tuning (`apply_profile.sh`) + native KernelSU Next WebUI (`webroot/index.html`):**
  * 3 profiles (`balanced` / `battery` / `gaming`) + 8 clean keys: `TUNE_VM_ZRAM` (`page-cluster=0`, `swappiness`, `vfs=60`, `stat_interval=10`), `TUNE_IO` (`iostats=0` & `add_random=0` only, preserving EVONIX **ADIOS/CPQ**), `TUNE_UCLAMP` (caps `background`/`system-background` only, leaving `top-app` to MTK PowerHAL), `TUNE_DOZE`, `DISABLE_PHANTOM_PROCS` + `cached_apps_freezer=enabled`, `FORCE_120HZ=0` (respects `is_smart_fps=1` & `90Hz` unlock), and `THERMAL_SCONFIG=auto` (`-1` stock / `0` / `10`).
* **100 % clean rollback (`--restore-all` / `uninstall.sh`):** restores VM, I/O `iostats`, `uclamp`, Doze, Phantom Procs, and refresh overrides back to verified `OS4.0.2.0.XOJMIXM` stock defaults.
* **Emergency killswitch:** `touch /data/local/tmp/opti_hyperos_disable` and reboot.
* **Live-verified on `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`:** `0` mounts (`OPTI_MOUNTS=0`, SUSFS-safe), 1:1 match across VM (`swappiness=60`, `vfs=60`, `page-cluster=0`, `stat_interval=10`), LMKD/ART/props, UFS `iostats=0`/`add_random=0` (ADIOS/CPQ intact), CPU `uclamp` (`background max=30.00`, `system-background max=40.00`), Doze, Phantom Procs/Freezer, `is_smart_fps=1`, `sconfig=-1`, `SELinux=Enforcing`, and `0` errors.

### Integrity
* **File:** `HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip` (`13,052 B`)
* **SHA-256:** `2465ea487970d3c7ca280037c16bc9f03ac9b93bd44838d3aa7992f340626fbb`
