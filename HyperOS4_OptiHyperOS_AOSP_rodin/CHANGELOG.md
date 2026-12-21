> 🌐 **Español** | [English](CHANGELOG.en.md)

# Changelog — HyperOS 4 OptiHyperOS AOSP Efficiency (`rodin`)

* **ID del módulo:** `opti_hyperos_rodin`
* **Autores:** [`como-cuando-que`](https://github.com/como-cuando-que) & **Antigravity**
* **Entorno objetivo:** POCO X7 Pro (`rodin_global` / `rodin_eea`) — HyperOS 4 (`OS4.0.2.0.XOJMIXM` / `OS4.0.1.0.XOJEUXM`, Android 17 / SDK 37) + Kernel EVONIX 4.6.1
* **Release actual:** [optihyperos-v2.3](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-KSU-Modules/releases/tag/optihyperos-v2.3)

---

## `v2.3` (`versionCode=230`)

### Novedades y cambios
* **Enfoque puro de eficiencia limpia estilo AOSP** sin solaparse con [`POCO-X7-Pro-HyperOS4-Debloat-Optimize`](https://github.com/como-cuando-que/POCO-X7-Pro-HyperOS4-Debloat-Optimize) (`v1.4.1`) y con **0 montajes en `/proc/mounts` (SUSFS-safe)**:
  * **Android 17 LMKD & zRAM (`system.prop`):** corrige los umbrales agresivos de stock sobre 12 GB ZRAM (`psi_partial=100`, `psi_complete=700`, `thrashing_limit=100`, `decay=25`, `swap_free_low=10`, `ro.lmk.medium=700`, `ro.zram_backing_device_min_free_mb=1536` + overrides live `persist.device_config.lmkd_native.*`).
  * **ART / Dalvik / SurfaceFlinger / Wi-Fi (`system.prop`):** `dalvik.vm.systemuicompilerfilter=speed`, `heapstartsize=16m`, `madvise.vdex/odex=31457280`, `artfile=0`, `debug.alloc=0`, `persist.fsck.disable_linear_lookup=on`, `debug.sf.enable_transaction_tracing=false`, `persist.sys.strictmode.disable=true`, `ro.input.video_enabled=false`, `wifi.supplicant_scan_interval=120` y flags anti-anuncios/reportes.
  * **No toca `debug.sf.enable_gl_backpressure` (stock `0` en Mali-G720)** ni repite props ya nativas de `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`.
* **Ajustes en caliente (`apply_profile.sh`) + WebUI nativa en KernelSU Next (`webroot/index.html`):**
  * 3 perfiles (`balanced` / `battery` / `gaming`) + 8 claves limpias: `TUNE_VM_ZRAM` (`page-cluster=0`, `swappiness`, `vfs=60`, `stat_interval=10`), `TUNE_IO` (solo `iostats=0` y `add_random=0`, preservando **ADIOS/CPQ** de EVONIX), `TUNE_UCLAMP` (acota `background`/`system-background`, dejando `top-app` a MTK PowerHAL), `TUNE_DOZE`, `DISABLE_PHANTOM_PROCS` + `cached_apps_freezer=enabled`, `FORCE_120HZ=0` (respeta `is_smart_fps=1` y módulo `90Hz`) y `THERMAL_SCONFIG=auto` (`-1` stock / `0` / `10`).
* **Reversión 100 % limpia (`--restore-all` / `uninstall.sh`):** devuelve VM, I/O `iostats`, `uclamp`, Doze, Phantom Procs y overrides de refresco a los valores stock verificados de `OS4.0.2.0.XOJMIXM`.
* **Killswitch de emergencia:** `touch /data/local/tmp/opti_hyperos_disable` y reiniciar.
* **Verificado en vivo en `OS4.0.2.0.XOJMIXM` + `EVONIX 4.6.1`:** `0` montajes (`OPTI_MOUNTS=0`, SUSFS-safe), correspondencia 1:1 en VM (`swappiness=60`, `vfs=60`, `page-cluster=0`, `stat_interval=10`), LMKD/ART/props, UFS `iostats=0`/`add_random=0` (ADIOS/CPQ intactos), CPU `uclamp` (`background max=30.00`, `system-background max=40.00`), Doze, Phantom Procs/Freezer, `is_smart_fps=1`, `sconfig=-1`, `SELinux=Enforcing` y `0` errores.

### Integridad
* **Archivo:** `HyperOS4_OptiHyperOS_AOSP_rodin_v2.3.zip` (`13,052 B`)
* **SHA-256:** `2465ea487970d3c7ca280037c16bc9f03ac9b93bd44838d3aa7992f340626fbb`
