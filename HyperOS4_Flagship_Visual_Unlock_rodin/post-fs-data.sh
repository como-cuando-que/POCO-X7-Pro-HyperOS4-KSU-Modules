#!/system/bin/sh
# Runs synchronously in post-fs-data BEFORE Zygote / SurfaceFlinger / system_server start.
# Uses resetprop -n (--skip-svc) so NOTHING is written to /data/property/persistent_properties.

RP=""
for candidate in /data/adb/ksu/bin/resetprop /data/adb/ap/bin/resetprop /sbin/resetprop /system/bin/resetprop; do
  if [ -x "$candidate" ]; then
    RP="$candidate"
    break
  fi
done
[ -z "$RP" ] && RP="$(command -v resetprop 2>/dev/null)"
[ -z "$RP" ] && exit 0

# --- Nivel 1: HyperOS 4 Advanced Textures + Liquid Glass (Bionic Material) ---
"$RP" -n persist.sys.background_blur_supported true
"$RP" -n persist.sys.background_blur_status_default true
"$RP" -n persist.sys.advanced_visual_release 5
"$RP" -n persist.sys.bionic_material_supported true

# --- Nivel 2 seguro: Flagship Computility visual/animation tier ---
# Note: persist.sys.computilityV2.cpulevel stays stock (2) so UnifiedMemoryUtils (RAM/ZRAM)
# remains 100% untouched. Freeform HWUI shadows are intentionally kept stock (false).
"$RP" -n persist.sys.computility.cpulevel 5
"$RP" -n persist.sys.computility.gpulevel 5
"$RP" -n persist.sys.computilityV2.gpulevel 3
"$RP" -n persist.sys.computilityV2.devicelevel 3
