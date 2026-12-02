#!/system/bin/sh
# Clear cached package scans so the stock launcher (MiuiHome or POCO MiLauncherGlobal) is picked up again on next boot.
for f in /data/system/package_cache/*/*; do
    case "$f" in *[Hh]ome*|*MiLauncherGlobal*|*kashi*) rm -f "$f" 2>/dev/null || true ;; esac
done
# HyperLauncherExt is a normal app installed by the module: remove it with the module
pm uninstall com.miui.home.kashi.ext >/dev/null 2>&1 || true

# Restore HOME role to POCO Launcher on next boot if present (self-deleting one-shot)
mkdir -p /data/adb/service.d
cat <<'EOF' > /data/adb/service.d/restore_poco_launcher_once.sh
#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 3
done
sleep 6
if [ -d /data/adb/modules/hyperos_rust_launcher_mod ] &&    [ ! -f /data/adb/modules/hyperos_rust_launcher_mod/disable ] &&    [ ! -f /data/adb/modules/hyperos_rust_launcher_mod/remove ]; then
    rm -f "$0"
    exit 0
fi
if pm path com.mi.android.globallauncher >/dev/null 2>&1; then
    cmd role add-role-holder --user 0 android.app.role.HOME com.mi.android.globallauncher >/dev/null 2>&1 || true
fi
rm -f "$0"
exit 0
EOF
chmod 0755 /data/adb/service.d/restore_poco_launcher_once.sh
exit 0
