#!/system/bin/sh
# HyperOS 4 Flagship Visual Unlock (rodin) v2.0.1 - WebUI Configurable

DEV="$(getprop ro.product.device)"
SDK="$(getprop ro.build.version.sdk)"
CONF_FILE="/data/adb/hos4_visual_unlock/config.conf"
HAD_CONF=0
[ -f "$CONF_FILE" ] && HAD_CONF=1

ui_print "===================================================="
ui_print " HyperOS 4 Flagship Visual Unlock (rodin) v2.0.1"
ui_print " WebUI Configurable + Perfil Recomendado"
ui_print "===================================================="
ui_print "- Device: ${DEV:-unknown} | SDK: ${SDK:-unknown}"

if [ -n "$SDK" ] && [ "$SDK" -lt 36 ] 2>/dev/null; then
  ui_print "! Warning: designed for HyperOS 4 (Android 17)."
fi

set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/visualctl.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
set_perm_recursive "$MODPATH/webroot" 0 0 0755 0644

sh "$MODPATH/visualctl.sh" ensure >/dev/null 2>&1 || true

ui_print ""
if [ "$HAD_CONF" = "1" ]; then
  ui_print "- Configuracion previa conservada en:"
else
  ui_print "- Configuracion inicial (5/8 Perfil Recomendado) creada en:"
fi
ui_print "  $CONF_FILE"
ui_print ""
ui_print "[Activadas por defecto — Motor Visual Flagship]"
ui_print "  1. Texturas avanzadas en tiempo real"
ui_print "  2. Vidrio Liquido / Bionic Material"
ui_print "  3. Efectos visuales HyperOS 4 (Gen 5/6)"
ui_print "  4. Computility V1 HIGH (5/5 · AGSL Music Shader)"
ui_print "  5. Computility V2 Visual HIGH_V2 (3/3 · Recientes Apilados)"
ui_print ""
ui_print "[Opcionales — Desactivadas por defecto (Stock)]"
ui_print "  6. Computility V2 CPU Nivel 3 (RAM/ZRAM Ultra)"
ui_print "  7. Sombras HWUI en ventanas flotantes"
ui_print "  8. Esquinas redondeadas HWUI en ventanas flotantes"
ui_print ""
ui_print "- Abre la tarjeta del modulo -> WebUI en KernelSU Next"
ui_print "  para activar o desactivar cualquier funcion."
ui_print "- Reinicia para aplicar los cambios."
