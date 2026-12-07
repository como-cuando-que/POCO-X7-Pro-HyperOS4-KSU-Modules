#!/system/bin/sh
# Desinstalacion sin rastros:
# 1) Borra la configuracion persistente del modulo
rm -rf /data/adb/hos4_visual_unlock 2>/dev/null || true

# 2) Script one-shot autolimpiable para devolver propiedades persistentes y Settings.Secure al estado stock via setprop nativo
mkdir -p /data/adb/service.d 2>/dev/null || true
cat << 'CLEANEOF' > /data/adb/service.d/cleanup_hos4_visual_once.sh
#!/system/bin/sh
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 3
setprop persist.sys.background_blur_supported false >/dev/null 2>&1 || true
setprop persist.sys.background_blur_status_default false >/dev/null 2>&1 || true
setprop persist.sys.background_blur_setting 0 >/dev/null 2>&1 || true
setprop persist.sys.bionic_material_supported false >/dev/null 2>&1 || true
setprop persist.sys.advanced_visual_release 0 >/dev/null 2>&1 || true
setprop persist.sys.device.freeform_hwui_shadow_supported false >/dev/null 2>&1 || true
setprop persist.sys.device.freeform_hwui_corner_supported false >/dev/null 2>&1 || true
settings delete secure background_blur_enable >/dev/null 2>&1 || true
settings delete secure material_style >/dev/null 2>&1 || true
settings delete secure material_style_selected >/dev/null 2>&1 || true
rm -f /data/adb/service.d/cleanup_hos4_visual_once.sh
CLEANEOF
chmod 0755 /data/adb/service.d/cleanup_hos4_visual_once.sh 2>/dev/null || true
