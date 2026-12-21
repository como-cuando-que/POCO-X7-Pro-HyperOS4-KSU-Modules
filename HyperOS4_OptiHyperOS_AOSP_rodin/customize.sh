#!/system/bin/sh
# customize.sh - OptiHyperOS 4 v2.3 (AOSP-Clean Efficiency)

DEVICE=$(getprop ro.product.device)
VDEVICE=$(getprop ro.product.vendor.device)
MODEL=$(getprop ro.product.model)
HYPEROS=$(getprop ro.miui.ui.version.name)
ANDROID=$(getprop ro.build.version.release)

ui_print "**************************************************"
ui_print " OptiHyperOS 4 v2.3 - AOSP-Clean Efficiency"
ui_print " WebUI KernelSU Next | Cero montajes (SUSFS-safe)"
ui_print " Sin solapamiento con Debloat-Optimize v1.4.1"
ui_print "**************************************************"
ui_print "- Dispositivo: $MODEL ($DEVICE / $VDEVICE)"
ui_print "- Android: $ANDROID | UI: $HYPEROS"

if [ "$DEVICE" != "rodin" ] && [ "$VDEVICE" != "rodin" ]; then
  ui_print "! Aviso: modulo calibrado para 'rodin' (POCO X7 Pro)."
  ui_print "! Dispositivo detectado: '$DEVICE'. Continuando de forma segura."
fi

# Conservar solo las 8 claves validas de v2.3 si existia profile.conf previo
OLD_CONF="/data/adb/modules/opti_hyperos_rodin/config/profile.conf"
NEW_CONF="$MODPATH/config/profile.conf"
if [ -f "$OLD_CONF" ]; then
  ui_print "- Migrando config/profile.conf existente a v2.3"
  mkdir -p "$MODPATH/config"
  TMP_CONF="$MODPATH/config/profile.conf.merged"
  cp -f "$NEW_CONF" "$TMP_CONF"
  for _k in PROFILE TUNE_VM_ZRAM TUNE_IO TUNE_UCLAMP TUNE_DOZE DISABLE_PHANTOM_PROCS FORCE_120HZ THERMAL_SCONFIG; do
    _val=$(grep "^${_k}=" "$OLD_CONF" 2>/dev/null | head -n 1 | cut -d'=' -f2 | tr -d ' \t\r"')
    if [ -n "$_val" ]; then
      sed -i "s|^${_k}=.*|${_k}=${_val}|" "$TMP_CONF" 2>/dev/null || true
    fi
  done
  mv -f "$TMP_CONF" "$NEW_CONF"
fi

# Permisos
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/apply_profile.sh" 0 0 0755
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755

ui_print "- Abre la WebUI en KernelSU Next para elegir perfil"
ui_print "  (balanced / battery / gaming), 120Hz y sconfig."
ui_print "- Killswitch: touch /data/local/tmp/opti_hyperos_disable"
ui_print "- Instalacion v2.3.0 completada."
