#!/system/bin/sh
# Desinstalacion sin rastros:
# 1) Borra la configuracion persistente del modulo
rm -rf /data/adb/hos4_visual_unlock 2>/dev/null || true

# 2) Elimina las entradas persistentes creadas por el sistema/launcher para Nivel 1
RP=""
for candidate in /data/adb/ksu/bin/resetprop /data/adb/ap/bin/resetprop /sbin/resetprop /system/bin/resetprop; do
  if [ -x "$candidate" ]; then
    RP="$candidate"
    break
  fi
done
[ -z "$RP" ] && RP="$(command -v resetprop 2>/dev/null)"

if [ -n "$RP" ]; then
  "$RP" -p -d persist.sys.background_blur_supported 2>/dev/null || true
  "$RP" -p -d persist.sys.background_blur_status_default 2>/dev/null || true
  "$RP" -p -d persist.sys.advanced_visual_release 2>/dev/null || true
  "$RP" -p -d persist.sys.bionic_material_supported 2>/dev/null || true
  "$RP" -p -d persist.sys.background_blur_setting 2>/dev/null || true
fi

# 3) Script one-shot autolimpiable para devolver propiedades persistentes freeform y Settings.Secure al estado stock
mkdir -p /data/adb/service.d 2>/dev/null || true
cat << 'CLEANEOF' > /data/adb/service.d/cleanup_hos4_visual_once.sh
#!/system/bin/sh
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 3
setprop persist.sys.device.freeform_hwui_shadow_supported false >/dev/null 2>&1 || true
setprop persist.sys.device.freeform_hwui_corner_supported false >/dev/null 2>&1 || true
settings delete secure background_blur_enable >/dev/null 2>&1 || true
settings delete secure material_style >/dev/null 2>&1 || true
settings delete secure material_style_selected >/dev/null 2>&1 || true
rm -f /data/adb/service.d/cleanup_hos4_visual_once.sh
CLEANEOF
chmod 0755 /data/adb/service.d/cleanup_hos4_visual_once.sh 2>/dev/null || true
