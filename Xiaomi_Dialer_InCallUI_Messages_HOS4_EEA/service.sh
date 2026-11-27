#!/system/bin/sh
# Espera a que Android termine de iniciar por completo
until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 8

# Guarda de seguridad: solo retira Google Telefono/Mensajes/Contactos si las 3 apps Xiaomi montaron bien
for xpkg in com.android.contacts com.android.incallui com.android.mms; do
  if ! pm path "$xpkg" >/dev/null 2>&1; then
    exit 0
  fi
done

# Retira las apps de telefonia de Google y el overlay MIUI que fuerza el dialer de Google
for gpkg in   com.google.android.dialer   com.google.android.apps.messaging   com.google.android.contacts   com.android.phone.cust.overlay.miui
do
  if pm list packages --user 0 2>/dev/null | grep -q "^package:${gpkg}$"; then
    pm uninstall --user 0 "$gpkg" >/dev/null 2>&1
  fi
done

# Fija los roles predeterminados DIALER y SMS a Xiaomi si aun no estan asignados
if ! cmd role get-role-holders --user 0 android.app.role.DIALER 2>/dev/null | grep -q "^com\.android\.contacts$"; then
  cmd role add-role-holder --user 0 android.app.role.DIALER com.android.contacts >/dev/null 2>&1
fi
if ! cmd role get-role-holders --user 0 android.app.role.SMS 2>/dev/null | grep -q "^com\.android\.mms$"; then
  cmd role add-role-holder --user 0 android.app.role.SMS com.android.mms >/dev/null 2>&1
fi

exit 0
