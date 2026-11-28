#!/system/bin/sh
# On uninstall, if 90Hz was selected, cleanly restore 120Hz on next full boot
# so Settings does not reference a hidden refresh rate option.

mkdir -p /data/adb/service.d 2>/dev/null || true
cat << 'CLEANEOF' > /data/adb/service.d/restore_90hz_unlock_once.sh
#!/system/bin/sh
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 5

# Cancel if the module was reinstalled
if [ -d /data/adb/modules/hos4_90hz_unlock_rodin ] && [ ! -f /data/adb/modules/hos4_90hz_unlock_rodin/disable ] && [ ! -f /data/adb/modules/hos4_90hz_unlock_rodin/remove ]; then
  rm -f "$0"
  exit 0
fi

if [ "$(settings get secure user_refresh_rate 2>/dev/null)" = "90" ]; then
  settings put secure user_refresh_rate 120 >/dev/null 2>&1 || true
fi
if [ "$(settings get secure miui_refresh_rate 2>/dev/null)" = "90" ]; then
  settings put secure miui_refresh_rate 120 >/dev/null 2>&1 || true
fi

rm -f "$0"
exit 0
CLEANEOF
chmod 0755 /data/adb/service.d/restore_90hz_unlock_once.sh 2>/dev/null || true
exit 0
