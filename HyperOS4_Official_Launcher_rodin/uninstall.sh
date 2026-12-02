#!/system/bin/sh
# Limpia cache de escaneo de PackageManager al desinstalar para restaurar POCO Launcher limpiamente.
for f in /data/system/package_cache/*/*; do
  case "$f" in
    *MiuiHome*|*MiLauncherGlobal*)
      rm -f "$f" 2>/dev/null || true
      ;;
  esac
done

# Programa restauracion del rol HOME a POCO Launcher en el siguiente arranque (autolimpiable)
mkdir -p /data/adb/service.d
cat <<'EOF' > /data/adb/service.d/restore_poco_launcher_once.sh
#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 6

# Si el modulo fue reinstalado, cancelar restauracion
if [ -d /data/adb/modules/hos4_official_launcher_rodin ] && \
   [ ! -f /data/adb/modules/hos4_official_launcher_rodin/disable ] && \
   [ ! -f /data/adb/modules/hos4_official_launcher_rodin/remove ]; then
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
