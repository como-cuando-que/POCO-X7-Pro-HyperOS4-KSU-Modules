#!/system/bin/sh
# Runs synchronously in post-fs-data BEFORE Zygote / SurfaceFlinger / system_server start.
# Reads /data/adb/hos4_visual_unlock/config.conf and applies active switches cleanly.

CONF_FILE="/data/adb/hos4_visual_unlock/config.conf"

RP=""
for candidate in /data/adb/ksu/bin/resetprop /data/adb/ksu/bin/ksud /data/adb/ap/bin/resetprop /sbin/resetprop /system/bin/resetprop; do
  if [ -x "$candidate" ]; then
    if [ "${candidate##*/}" = "ksud" ]; then
      RP="$candidate resetprop"
    else
      RP="$candidate"
    fi
    break
  fi
done
[ -z "$RP" ] && RP="$(command -v resetprop 2>/dev/null)"
[ -z "$RP" ] && exit 0

rp() {
  # shellcheck disable=SC2086
  $RP "$@"
}

BLUR=1
LIQUID_GLASS=1
VISUAL_GEN5=1
COMPUTILITY_V1=1
COMPUTILITY_V2_VISUAL=1
COMPUTILITY_V2_CPU=0
FREEFORM_SHADOW=0
FREEFORM_CORNER=0

if [ -f "$CONF_FILE" ]; then
  while IFS='=' read -r key val || [ -n "$key" ]; do
    val="$(printf '%s' "$val" | tr -d ' \t\r\n')"
    case "$val" in
      0|1) ;;
      *) continue ;;
    esac
    case "$key" in
      BLUR) BLUR="$val" ;;
      LIQUID_GLASS) LIQUID_GLASS="$val" ;;
      VISUAL_GEN5) VISUAL_GEN5="$val" ;;
      COMPUTILITY_V1) COMPUTILITY_V1="$val" ;;
      COMPUTILITY_V2_VISUAL) COMPUTILITY_V2_VISUAL="$val" ;;
      COMPUTILITY_V2_CPU) COMPUTILITY_V2_CPU="$val" ;;
      FREEFORM_SHADOW) FREEFORM_SHADOW="$val" ;;
      FREEFORM_CORNER) FREEFORM_CORNER="$val" ;;
    esac
  done < "$CONF_FILE"
fi

# 1. Texturas avanzadas (desenfoque en tiempo real)
if [ "$BLUR" = "1" ]; then
  rp -n persist.sys.background_blur_supported true
  rp -n persist.sys.background_blur_status_default true
else
  rp -p -d persist.sys.background_blur_supported 2>/dev/null || true
  rp -p -d persist.sys.background_blur_status_default 2>/dev/null || true
  rp -p -d persist.sys.background_blur_setting 2>/dev/null || true
  rp -n persist.sys.background_blur_supported false
  rp -n persist.sys.background_blur_status_default false
fi

# 2. Vidrio Liquido / Bionic Material
if [ "$LIQUID_GLASS" = "1" ]; then
  rp -n persist.sys.bionic_material_supported true
else
  rp -p -d persist.sys.bionic_material_supported 2>/dev/null || true
  rp -n persist.sys.bionic_material_supported false
fi

# 3. Efectos visuales HyperOS 4 Gen 5/6
if [ "$VISUAL_GEN5" = "1" ]; then
  rp -n persist.sys.advanced_visual_release 5
else
  rp -p -d persist.sys.advanced_visual_release 2>/dev/null || true
  rp --delete persist.sys.advanced_visual_release 2>/dev/null || true
fi

# 4. Computility V1 HIGH (5/5)
if [ "$COMPUTILITY_V1" = "1" ]; then
  rp -n persist.sys.computility.cpulevel 5
  rp -n persist.sys.computility.gpulevel 5
else
  rp -n persist.sys.computility.cpulevel 4
  rp -n persist.sys.computility.gpulevel 4
fi

# 5. Computility V2 Visual HIGH_V2 (3/3)
if [ "$COMPUTILITY_V2_VISUAL" = "1" ]; then
  rp -n persist.sys.computilityV2.gpulevel 3
  rp -n persist.sys.computilityV2.devicelevel 3
else
  rp -n persist.sys.computilityV2.gpulevel 2
  rp -n persist.sys.computilityV2.devicelevel 2
fi

# 6. Computility V2 CPU Nivel 3 (opcional - UnifiedMemoryUtils RAM/ZRAM)
if [ "$COMPUTILITY_V2_CPU" = "1" ]; then
  rp -n persist.sys.computilityV2.cpulevel 3
else
  rp -n persist.sys.computilityV2.cpulevel 2
fi

# 7. Sombras HWUI en ventanas flotantes (opcional)
if [ "$FREEFORM_SHADOW" = "1" ]; then
  rp -n persist.sys.device.freeform_hwui_shadow_supported true
else
  rp -n persist.sys.device.freeform_hwui_shadow_supported false
fi

# 8. Esquinas redondeadas HWUI en ventanas flotantes (opcional)
if [ "$FREEFORM_CORNER" = "1" ]; then
  rp -n persist.sys.device.freeform_hwui_corner_supported true
else
  rp -n persist.sys.device.freeform_hwui_corner_supported false
fi
