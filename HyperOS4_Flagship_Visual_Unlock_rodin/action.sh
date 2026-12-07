#!/system/bin/sh
# Muestra el resumen actual en la consola de KernelSU Next.

MODDIR="${0%/*}"
[ "$MODDIR" = "$0" ] && MODDIR="."
CONF_FILE="/data/adb/hos4_visual_unlock/config.conf"

sh "$MODDIR/visualctl.sh" ensure >/dev/null 2>&1 || true

echo "===================================================="
echo " HyperOS 4 Flagship Visual Unlock (rodin) v2.0.1"
echo "===================================================="
if [ -f "$CONF_FILE" ]; then
  echo "--- Configuracion guardada ($CONF_FILE) ---"
  cat "$CONF_FILE"
fi
echo ""
echo "--- Propiedades activas en el sistema ---"
echo "background_blur_supported=$(getprop persist.sys.background_blur_supported)"
echo "bionic_material_supported=$(getprop persist.sys.bionic_material_supported)"
echo "advanced_visual_release=$(getprop persist.sys.advanced_visual_release)"
echo "computility.cpulevel=$(getprop persist.sys.computility.cpulevel) / gpulevel=$(getprop persist.sys.computility.gpulevel)"
echo "computilityV2.gpulevel=$(getprop persist.sys.computilityV2.gpulevel) / devicelevel=$(getprop persist.sys.computilityV2.devicelevel) / cpulevel=$(getprop persist.sys.computilityV2.cpulevel)"
echo "freeform_hwui_shadow_supported=$(getprop persist.sys.device.freeform_hwui_shadow_supported)"
echo "freeform_hwui_corner_supported=$(getprop persist.sys.device.freeform_hwui_corner_supported)"
echo ""
echo "Usa el boton WebUI en la tarjeta del modulo dentro de KernelSU Next"
echo "para activar o desactivar cada funcion con su detalle completo."
