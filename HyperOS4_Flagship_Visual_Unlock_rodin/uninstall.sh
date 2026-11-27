#!/system/bin/sh
# Clean uninstall:
# 1) Remove any persistent entries created by the system/launcher for the Nivel 1 keys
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

# 2) Drop a self-deleting one-shot script to clear Secure settings on next full boot
mkdir -p /data/adb/service.d 2>/dev/null || true
cat << 'CLEANEOF' > /data/adb/service.d/cleanup_hos4_visual_once.sh
#!/system/bin/sh
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 3
settings delete secure background_blur_enable >/dev/null 2>&1 || true
settings delete secure material_style >/dev/null 2>&1 || true
settings delete secure material_style_selected >/dev/null 2>&1 || true
rm -f /data/adb/service.d/cleanup_hos4_visual_once.sh
CLEANEOF
chmod 0755 /data/adb/service.d/cleanup_hos4_visual_once.sh 2>/dev/null || true
