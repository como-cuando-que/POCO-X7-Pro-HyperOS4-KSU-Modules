#!/system/bin/sh
# Asegura el rol HOME para com.miui.home tras arrancar si el launcher oficial monto correctamente.

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 6

if pm path com.miui.home >/dev/null 2>&1; then
  if ! cmd role get-role-holders --user 0 android.app.role.HOME 2>/dev/null | grep -q "^com\.miui\.home$"; then
    cmd role add-role-holder --user 0 android.app.role.HOME com.miui.home >/dev/null 2>&1 || true
  fi
fi

exit 0
