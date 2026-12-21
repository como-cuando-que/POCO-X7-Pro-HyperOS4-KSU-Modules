#!/system/bin/sh
# apply_profile.sh - OptiHyperOS 4 v2.3 (AOSP-Clean Efficiency)
# Solo ajustes de eficiencia del sistema: VM/ZRAM, UFS iostats, CPU uclamp, Doze,
# Phantom Procs/Freezer, sconfig y 120Hz opcional.
# Cero debloat duplicado, cero daemons detenidos, cero montajes (SUSFS-safe).
# POSIX sh puro (mksh / BusyBox ash). Uso: sh apply_profile.sh [--restore-all]

MODDIR=${0%/*}
LOGFILE="/data/local/tmp/opti_hyperos.log"
KILLSWITCH="/data/local/tmp/opti_hyperos_disable"
CONF="$MODDIR/config/profile.conf"

MODE="apply"
if [ "$1" = "--restore-all" ]; then
  MODE="restore"
fi

log() {
  _ts=$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)
  _line="[$_ts] $1"
  echo "$_line"
  echo "$_line" >> "$LOGFILE" 2>/dev/null
}

write_val() {
  _path="$1"
  _val="$2"
  if [ -e "$_path" ]; then
    if [ ! -w "$_path" ]; then
      chmod 644 "$_path" 2>/dev/null
    fi
    if printf '%s\n' "$_val" > "$_path" 2>/dev/null; then
      log "APPLIED: $_path = $_val"
    else
      log "SKIPPED (write denied): $_path"
    fi
  else
    log "SKIPPED (missing): $_path"
  fi
}

mkdir -p /data/local/tmp 2>/dev/null

restore_all() {
  log "=== OptiHyperOS 4 v2.3 - Restaurando ajustes de eficiencia a stock ==="
  # VM / ZRAM stock live en OS4.0.2.0.XOJMIXM
  write_val "/proc/sys/vm/swappiness" "100"
  write_val "/proc/sys/vm/vfs_cache_pressure" "100"
  write_val "/proc/sys/vm/page-cluster" "3"
  write_val "/proc/sys/vm/dirty_ratio" "20"
  write_val "/proc/sys/vm/dirty_background_ratio" "10"
  write_val "/proc/sys/vm/stat_interval" "1"

  # I/O iostats stock
  for _blk in /sys/block/sd* /sys/block/mmcblk*; do
    [ -d "$_blk/queue" ] || continue
    write_val "$_blk/queue/iostats" "1"
  done

  # CPU uclamp stock (PowerHAL gestiona top-app y foreground)
  write_val "/dev/cpuctl/background/cpu.uclamp.max" "max"
  write_val "/dev/cpuctl/system-background/cpu.uclamp.max" "max"

  # Doze, Phantom Procs y overrides de refresco
  settings delete global device_idle_constants 2>/dev/null
  settings put global settings_enable_monitor_phantom_procs true 2>/dev/null
  settings delete system min_refresh_rate 2>/dev/null
  settings delete system peak_refresh_rate 2>/dev/null
  settings delete system user_refresh_rate 2>/dev/null

  log "=== Restauracion completada. Reinicia para efecto total. ==="
  exit 0
}

if [ "$MODE" = "restore" ]; then
  restore_all
fi

if [ -f "$KILLSWITCH" ]; then
  log "KILLSWITCH detectado ($KILLSWITCH). Saliendo sin aplicar ajustes."
  exit 0
fi

# Valores por defecto
PROFILE="balanced"
TUNE_VM_ZRAM="1"
TUNE_IO="1"
TUNE_UCLAMP="1"
TUNE_DOZE="1"
DISABLE_PHANTOM_PROCS="1"
FORCE_120HZ="0"
THERMAL_SCONFIG="auto"

if [ -f "$CONF" ]; then
  while IFS='=' read -r _k _v || [ -n "$_k" ]; do
    case "$_k" in
      ''|'#'*) continue ;;
    esac
    _k=$(printf '%s' "$_k" | tr -d ' \t\r')
    _v=$(printf '%s' "$_v" | tr -d ' \t\r"')
    case "$_k" in
      PROFILE) PROFILE="$_v" ;;
      TUNE_VM_ZRAM) TUNE_VM_ZRAM="$_v" ;;
      TUNE_IO) TUNE_IO="$_v" ;;
      TUNE_UCLAMP) TUNE_UCLAMP="$_v" ;;
      TUNE_DOZE) TUNE_DOZE="$_v" ;;
      DISABLE_PHANTOM_PROCS) DISABLE_PHANTOM_PROCS="$_v" ;;
      FORCE_120HZ) FORCE_120HZ="$_v" ;;
      THERMAL_SCONFIG) THERMAL_SCONFIG="$_v" ;;
    esac
  done < "$CONF"
fi

log "=== OptiHyperOS 4 v2.3 (perfil=$PROFILE, 120hz=$FORCE_120HZ, sconfig=$THERMAL_SCONFIG) ==="

case "$PROFILE" in
  battery)
    SWAPPINESS=80
    BG_MAX=20
    SYS_BG_MAX=30
    ;;
  gaming)
    SWAPPINESS=40
    BG_MAX=25
    SYS_BG_MAX=35
    ;;
  *)
    PROFILE="balanced"
    SWAPPINESS=60
    BG_MAX=30
    SYS_BG_MAX=40
    ;;
esac

# --- 1. VM & ZRAM ---
if [ "$TUNE_VM_ZRAM" = "1" ]; then
  log "--- Tuning VM / ZRAM ---"
  write_val "/proc/sys/vm/swappiness" "$SWAPPINESS"
  write_val "/proc/sys/vm/vfs_cache_pressure" "60"
  write_val "/proc/sys/vm/page-cluster" "0"
  write_val "/proc/sys/vm/dirty_ratio" "20"
  write_val "/proc/sys/vm/dirty_background_ratio" "5"
  write_val "/proc/sys/vm/stat_interval" "10"
fi

# --- 2. UFS 4.0 I/O (EVONIX-safe: preserva ADIOS/CPQ intactos) ---
if [ "$TUNE_IO" = "1" ]; then
  log "--- Tuning UFS / Block I/O (EVONIX ADIOS/CPQ preserved) ---"
  for _blk in /sys/block/sd* /sys/block/mmcblk*; do
    [ -d "$_blk/queue" ] || continue
    write_val "$_blk/queue/iostats" "0"
    write_val "$_blk/queue/add_random" "0"
  done
fi

# --- 3. CPU uclamp (Dimensity 8400-Ultra; PowerHAL gestiona top-app) ---
if [ "$TUNE_UCLAMP" = "1" ]; then
  log "--- Tuning CPU uclamp (background/sys-bg; PowerHAL gestiona top-app) ---"
  write_val "/dev/cpuctl/background/cpu.uclamp.max" "$BG_MAX"
  write_val "/dev/cpuctl/system-background/cpu.uclamp.max" "$SYS_BG_MAX"
fi

# --- 4. Perfil termico Xiaomi sconfig (opcional; auto = stock intacto) ---
case "$THERMAL_SCONFIG" in
  default)
    log "--- Thermal sconfig = 0 (default) ---"
    write_val "/sys/devices/virtual/thermal/thermal_message/sconfig" "0"
    ;;
  gaming)
    log "--- Thermal sconfig = 10 (gaming) ---"
    write_val "/sys/devices/virtual/thermal/thermal_message/sconfig" "10"
    ;;
  *)
    log "THERMAL_SCONFIG=auto (gestion termica stock intacta)"
    ;;
esac

# --- 5. Phantom Process Killer & Cached Apps Freezer ---
if [ "$DISABLE_PHANTOM_PROCS" = "1" ]; then
  log "--- Tuning Phantom Process Killer / Freezer ---"
  settings put global settings_enable_monitor_phantom_procs false 2>/dev/null && log "APPLIED: settings_enable_monitor_phantom_procs=false"
  device_config set_sync_disabled_for_tests persistent 2>/dev/null && log "APPLIED: device_config sync_disabled=persistent"
  device_config put activity_manager max_phantom_processes 2147483647 2>/dev/null && log "APPLIED: max_phantom_processes=2147483647"
  settings put global cached_apps_freezer enabled 2>/dev/null && log "APPLIED: cached_apps_freezer=enabled"
fi

# --- 6. Doze limpio (reposo profundo rapido sin retrasar FCM) ---
if [ "$TUNE_DOZE" = "1" ]; then
  log "--- Tuning Doze constants ---"
  DOZE_VAL="light_after_inactive_to=60000,light_pre_idle_to=60000,light_idle_to=300000,inactive_to=300000,sensing_to=0,locating_to=0,location_accuracy=20.0,motion_inactive_to=0,idle_after_inactive_to=0"
  settings put global device_idle_constants "$DOZE_VAL" 2>/dev/null && log "APPLIED: device_idle_constants"
fi

# --- 7. Tasa de refresco (no pisa is_smart_fps=1 ni 90Hz cuando FORCE_120HZ=0) ---
if [ "$FORCE_120HZ" = "1" ]; then
  settings put system min_refresh_rate 120.0 2>/dev/null
  settings put system peak_refresh_rate 120.0 2>/dev/null
  settings put system user_refresh_rate 120 2>/dev/null
  log "APPLIED: 120Hz fijado"
else
  _cur_min=$(settings get system min_refresh_rate 2>/dev/null)
  if [ "$_cur_min" = "120.0" ] || [ "$_cur_min" = "120" ]; then
    settings delete system min_refresh_rate 2>/dev/null
    settings delete system peak_refresh_rate 2>/dev/null
    settings delete system user_refresh_rate 2>/dev/null
    log "CLEARED: overrides 120Hz eliminados (is_smart_fps=1 y 90Hz intactos)"
  else
    log "REFRESH_RATE: FORCE_120HZ=0 (is_smart_fps=1 y 90Hz intactos)"
  fi
fi

log "=== OptiHyperOS 4 v2.3 finalizado correctamente ==="
exit 0
