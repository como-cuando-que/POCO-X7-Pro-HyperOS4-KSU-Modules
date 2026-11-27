#!/system/bin/sh
# Limpia cache de escaneo de las 3 apps Xiaomi montadas
for f in /data/system/package_cache/*/*; do
  case "$f" in
    *MiuiContacts*|*MiuiInCallUI*|*MiuiMms*) rm -f "$f" ;;
  esac
done

# Programa restauracion automatica de Telefono/Mensajes/Contactos de Google al completar el arranque
mkdir -p /data/adb/service.d
cat <<'EOF' > /data/adb/service.d/restore_google_telephony_once.sh
#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 8

# Si el modulo fue reinstalado, cancelar restauracion
if [ -d /data/adb/modules/xiaomi_dialer_mms_hos4_eea ] && [ ! -f /data/adb/modules/xiaomi_dialer_mms_hos4_eea/disable ] && [ ! -f /data/adb/modules/xiaomi_dialer_mms_hos4_eea/remove ]; then
  rm -f "$0"
  exit 0
fi

for gpkg in   com.google.android.dialer   com.google.android.apps.messaging   com.google.android.contacts   com.android.phone.cust.overlay.miui
do
  cmd package install-existing --user 0 "$gpkg" >/dev/null 2>&1
done

cmd role add-role-holder --user 0 android.app.role.DIALER com.google.android.dialer >/dev/null 2>&1
cmd role add-role-holder --user 0 android.app.role.SMS com.google.android.apps.messaging >/dev/null 2>&1

rm -f "$0"
exit 0
EOF
chmod 0755 /data/adb/service.d/restore_google_telephony_once.sh
exit 0
