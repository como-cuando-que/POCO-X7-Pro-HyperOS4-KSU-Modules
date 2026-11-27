#!/system/bin/sh
# HyperOS 4 Flagship Visual Unlock (rodin) v1.1 - Nivel 1 + Nivel 2 seguro

DEV="$(getprop ro.product.device)"
SDK="$(getprop ro.build.version.sdk)"

ui_print "=============================================="
ui_print " HyperOS 4 Flagship Visual Unlock (rodin) v1.1"
ui_print " Nivel 1 + Nivel 2 seguro"
ui_print "=============================================="
ui_print "- Device: ${DEV:-unknown} | SDK: ${SDK:-unknown}"

if [ -n "$SDK" ] && [ "$SDK" -lt 36 ] 2>/dev/null; then
  ui_print "! Warning: designed for HyperOS 4 (Android 17)."
fi

ui_print ""
ui_print "[Nivel 1] Texturas Avanzadas + Vidrio Liquido:"
ui_print "  * persist.sys.background_blur_supported=true"
ui_print "  * persist.sys.background_blur_status_default=true"
ui_print "  * persist.sys.advanced_visual_release=5"
ui_print "  * persist.sys.bionic_material_supported=true"
ui_print ""
ui_print "[Nivel 2 seguro] Computility visual/animaciones:"
ui_print "  * persist.sys.computility.cpulevel=5 (HIGH)"
ui_print "  * persist.sys.computility.gpulevel=5 (HIGH)"
ui_print "  * persist.sys.computilityV2.gpulevel=3 (HIGH_V2)"
ui_print "  * persist.sys.computilityV2.devicelevel=3 (HIGH_V2)"
ui_print "  * persist.sys.computilityV2.cpulevel -> stock (2, RAM intacta)"
ui_print "  * freeform HWUI shadows -> stock (sin sombras extra)"
ui_print ""
ui_print "- Zero system files modified (non-persistent resetprop -n)."
ui_print "- Reboot, then open: Settings > Display & brightness > Advanced textures."

set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
