#!/system/bin/sh
# Cleanly remove package_cache entry and restore 3 icons on next boot if 5 was active.

for f in /data/system/package_cache/*/*HyperOS4NotifIcons5Overlay*; do
  [ -e "$f" ] && rm -f "$f" 2>/dev/null || true
done

mkdir -p /data/adb/service.d 2>/dev/null || true
cat << 'CLEANEOF' > /data/adb/service.d/restore_notif_icons_once.sh
#!/system/bin/sh
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 5

# Cancel if the module was reinstalled
if [ -d /data/adb/modules/hos4_5_notif_icons_rodin ] && [ ! -f /data/adb/modules/hos4_5_notif_icons_rodin/disable ] && [ ! -f /data/adb/modules/hos4_5_notif_icons_rodin/remove ]; then
  rm -f "$0"
  exit 0
fi

if [ "$(settings get system status_bar_show_notification_icon 2>/dev/null)" = "5" ]; then
  settings put system status_bar_show_notification_icon 3 >/dev/null 2>&1 || true
fi

rm -f "$0"
exit 0
CLEANEOF
chmod 0755 /data/adb/service.d/restore_notif_icons_once.sh 2>/dev/null || true
exit 0
