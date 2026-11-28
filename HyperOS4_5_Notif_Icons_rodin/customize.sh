#!/system/bin/sh
# HyperOS 4 5 Notification Icons (rodin) - v1.0
# Installs a lightweight static RRO overlay targeting com.android.settings
# to replace the 3 notification icon count options (0/1/3) with (1/3/5).

SKIPUNZIP=0

ui_print "*********************************************"
ui_print "  HyperOS 4 5 Notification Icons (rodin)"
ui_print "  Version: v1.0"
ui_print "*********************************************"

DEV="$(getprop ro.product.device)"
[ -z "$DEV" ] && DEV="$(getprop ro.product.vendor.device)"
SDK="$(getprop ro.build.version.sdk)"
ui_print "- Device: ${DEV:-unknown} | SDK: ${SDK:-unknown}"

if [ ! -f /system_ext/priv-app/Settings/Settings.apk ] && [ ! -f /system/priv-app/Settings/Settings.apk ]; then
  abort "! Settings.apk not found on this ROM."
fi

APK_PATH="$MODPATH/system/product/overlay/HyperOS4NotifIcons5Overlay.apk"
if [ ! -f "$APK_PATH" ]; then
  abort "! Missing RRO overlay APK inside module."
fi

set_perm "$APK_PATH" 0 0 0644 u:object_r:system_file:s0

# Clean any previous package_cache entry for this overlay so PackageManager scans cleanly
for f in /data/system/package_cache/*/*HyperOS4NotifIcons5Overlay*; do
  [ -e "$f" ] && rm -f "$f" 2>/dev/null || true
done

ui_print "- Static RRO installed: /product/overlay/HyperOS4NotifIcons5Overlay.apk"
ui_print "- Options in Settings: 1 icon / 3 icons / 5 icons (77 locales)"
ui_print "- Reboot and go to:"
ui_print "  Settings -> Notifications & status bar -> Customize icon display"
