#!/system/bin/sh
# uninstall.sh - Revertir ajustes de eficiencia de OptiHyperOS 4 v2.3

MODDIR=${0%/*}
if [ -f "$MODDIR/apply_profile.sh" ]; then
  sh "$MODDIR/apply_profile.sh" --restore-all >/dev/null 2>&1 || true
else
  settings delete global device_idle_constants 2>/dev/null
  settings put global settings_enable_monitor_phantom_procs true 2>/dev/null
fi

rm -f /data/local/tmp/opti_hyperos.log 2>/dev/null
rm -f /data/local/tmp/opti_hyperos_disable 2>/dev/null
exit 0
