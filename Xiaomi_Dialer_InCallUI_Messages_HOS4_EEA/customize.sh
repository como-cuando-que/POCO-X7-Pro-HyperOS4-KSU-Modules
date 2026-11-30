#!/system/bin/sh
ui_print "****************************************************"
ui_print "  Xiaomi Dialer, InCallUI & Messages (HyperOS 4 EEA)"
ui_print "  Version: v1.2-HOS4"
ui_print "****************************************************"
ui_print "- Instalando en /system_ext/priv-app:"
ui_print "  * com.android.contacts (18.30.00.75)"
ui_print "  * com.android.incallui (40.01.64 + CallRecorder)"
ui_print "  * com.android.mms (18.0.0.54-gl)"
ui_print "- Aplicando privapp-permissions completos para Android 17 (enforce)"
ui_print "- Limpiando cache previa de escaneo de PackageManager (upgrade limpio)"
for f in /data/system/package_cache/*/*; do
  case "$f" in
    *MiuiContacts*|*MiuiInCallUI*|*MiuiMms*) rm -f "$f" 2>/dev/null || true ;;
  esac
done
ui_print "- Al reiniciar (tras verificar el montaje de las 3 apps Xiaomi):"
ui_print "  * Eliminara automaticamente Telefono, Mensajes, Contactos de Google"
ui_print "    y el overlay MIUI (com.android.phone.cust.overlay.miui)."
ui_print "  * Asignara roles DIALER (com.android.contacts) y SMS (com.android.mms)."
ui_print "- Si desinstalas este modulo en KernelSU Next, restaurara las apps de Google."

set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
