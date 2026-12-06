#!/system/bin/sh
# Controlador de configuracion, propiedades y estado para HyperOS 4 Flagship Visual Unlock (rodin) v2.0

CONF_DIR="/data/adb/hos4_visual_unlock"
CONF_FILE="$CONF_DIR/config.conf"
MODDIR="${0%/*}"
[ "$MODDIR" = "$0" ] && MODDIR="."

find_resetprop() {
  for candidate in /data/adb/ksu/bin/resetprop /data/adb/ksu/bin/ksud /data/adb/ap/bin/resetprop /sbin/resetprop /system/bin/resetprop; do
    if [ -x "$candidate" ]; then
      if [ "${candidate##*/}" = "ksud" ]; then
        echo "$candidate resetprop"
      else
        echo "$candidate"
      fi
      return 0
    fi
  done
  command -v resetprop 2>/dev/null || true
}

RP="$(find_resetprop)"

rp_run() {
  [ -n "$RP" ] || return 1
  # shellcheck disable=SC2086
  $RP "$@"
}

reset_defaults() {
  BLUR=1
  LIQUID_GLASS=1
  VISUAL_GEN5=1
  COMPUTILITY_V1=1
  COMPUTILITY_V2_VISUAL=1
  COMPUTILITY_V2_CPU=0
  FREEFORM_SHADOW=0
  FREEFORM_CORNER=0
}

sanitize_bool() {
  case "$1" in
    0|1) echo "$1" ;;
    *) echo "$2" ;;
  esac
}

load_config() {
  reset_defaults
  if [ -f "$CONF_FILE" ]; then
    while IFS='=' read -r c_key c_val || [ -n "$c_key" ]; do
      c_val="$(printf '%s' "$c_val" | tr -d ' \t\r\n')"
      case "$c_key" in
        BLUR) BLUR="$(sanitize_bool "$c_val" 1)" ;;
        LIQUID_GLASS) LIQUID_GLASS="$(sanitize_bool "$c_val" 1)" ;;
        VISUAL_GEN5) VISUAL_GEN5="$(sanitize_bool "$c_val" 1)" ;;
        COMPUTILITY_V1) COMPUTILITY_V1="$(sanitize_bool "$c_val" 1)" ;;
        COMPUTILITY_V2_VISUAL) COMPUTILITY_V2_VISUAL="$(sanitize_bool "$c_val" 1)" ;;
        COMPUTILITY_V2_CPU) COMPUTILITY_V2_CPU="$(sanitize_bool "$c_val" 0)" ;;
        FREEFORM_SHADOW) FREEFORM_SHADOW="$(sanitize_bool "$c_val" 0)" ;;
        FREEFORM_CORNER) FREEFORM_CORNER="$(sanitize_bool "$c_val" 0)" ;;
      esac
    done < "$CONF_FILE"
  fi
}

write_config() {
  mkdir -p "$CONF_DIR" 2>/dev/null || true
  chmod 0755 "$CONF_DIR" 2>/dev/null || true
  tmp="$CONF_FILE.tmp.$$"
  cat > "$tmp" << EOF
BLUR=$BLUR
LIQUID_GLASS=$LIQUID_GLASS
VISUAL_GEN5=$VISUAL_GEN5
COMPUTILITY_V1=$COMPUTILITY_V1
COMPUTILITY_V2_VISUAL=$COMPUTILITY_V2_VISUAL
COMPUTILITY_V2_CPU=$COMPUTILITY_V2_CPU
FREEFORM_SHADOW=$FREEFORM_SHADOW
FREEFORM_CORNER=$FREEFORM_CORNER
EOF
  chmod 0644 "$tmp" 2>/dev/null || true
  mv -f "$tmp" "$CONF_FILE"
}

ensure_config() {
  load_config
  write_config
}

sync_persistent_props() {
  if [ "$FREEFORM_SHADOW" = "1" ]; then
    setprop persist.sys.device.freeform_hwui_shadow_supported true 2>/dev/null || true
    [ "$(getprop persist.sys.device.freeform_hwui_shadow_supported)" != "true" ] && rp_run persist.sys.device.freeform_hwui_shadow_supported true 2>/dev/null || true
  else
    setprop persist.sys.device.freeform_hwui_shadow_supported false 2>/dev/null || true
    [ "$(getprop persist.sys.device.freeform_hwui_shadow_supported)" != "false" ] && rp_run persist.sys.device.freeform_hwui_shadow_supported false 2>/dev/null || true
  fi

  if [ "$FREEFORM_CORNER" = "1" ]; then
    setprop persist.sys.device.freeform_hwui_corner_supported true 2>/dev/null || true
    [ "$(getprop persist.sys.device.freeform_hwui_corner_supported)" != "true" ] && rp_run persist.sys.device.freeform_hwui_corner_supported true 2>/dev/null || true
  else
    setprop persist.sys.device.freeform_hwui_corner_supported false 2>/dev/null || true
    [ "$(getprop persist.sys.device.freeform_hwui_corner_supported)" != "false" ] && rp_run persist.sys.device.freeform_hwui_corner_supported false 2>/dev/null || true
  fi

  if [ "$BLUR" = "0" ]; then
    rp_run -p -d persist.sys.background_blur_supported 2>/dev/null || true
    rp_run -p -d persist.sys.background_blur_status_default 2>/dev/null || true
    rp_run -p -d persist.sys.background_blur_setting 2>/dev/null || true
  fi
  if [ "$LIQUID_GLASS" = "0" ]; then
    rp_run -p -d persist.sys.bionic_material_supported 2>/dev/null || true
  fi
  if [ "$VISUAL_GEN5" = "0" ]; then
    rp_run -p -d persist.sys.advanced_visual_release 2>/dev/null || true
  fi
}

update_module_description() {
  active=$((BLUR + LIQUID_GLASS + VISUAL_GEN5 + COMPUTILITY_V1 + COMPUTILITY_V2_VISUAL + COMPUTILITY_V2_CPU + FREEFORM_SHADOW + FREEFORM_CORNER))
  if [ "$BLUR" = "1" ] && [ "$LIQUID_GLASS" = "1" ] && [ "$VISUAL_GEN5" = "1" ] && [ "$COMPUTILITY_V1" = "1" ] && [ "$COMPUTILITY_V2_VISUAL" = "1" ] && [ "$COMPUTILITY_V2_CPU" = "0" ] && [ "$FREEFORM_SHADOW" = "0" ] && [ "$FREEFORM_CORNER" = "0" ]; then
    label="Perfil Recomendado"
  elif [ "$active" = "8" ]; then
    label="Desbloqueo Total"
  elif [ "$active" = "0" ]; then
    label="Todo en Stock"
  else
    label="Personalizado"
  fi
  desc="description=[${active}/8 activas · ${label}] Motor visual Flagship HyperOS 4 con interfaz WebUI configurable (abre WebUI en KernelSU Next para elegir funciones)."

  for propf in "$MODDIR/module.prop" /data/adb/modules/hos4_flagship_visual_rodin/module.prop /data/adb/modules_update/hos4_flagship_visual_rodin/module.prop; do
    [ -f "$propf" ] || continue
    tmp="${propf}.tmp.$$"
    awk -v newdesc="$desc" '
      BEGIN { done=0 }
      /^description=/ { print newdesc; done=1; next }
      { print }
      END { if (!done) print newdesc }
    ' "$propf" > "$tmp" && cat "$tmp" > "$propf"
    rm -f "$tmp"
    chmod 0644 "$propf" 2>/dev/null || true
  done
}

clean_prop() {
  getprop "$1" 2>/dev/null | tr -d '\r\n"\\'
}

print_status_json() {
  rom="$(clean_prop ro.mi.os.version.incremental)"
  device="$(clean_prop ro.product.mod_device)"
  [ -z "$device" ] && device="$(clean_prop ro.product.device)"
  cat << EOF
{"rom":"$rom","device":"$device","config":{"BLUR":$BLUR,"LIQUID_GLASS":$LIQUID_GLASS,"VISUAL_GEN5":$VISUAL_GEN5,"COMPUTILITY_V1":$COMPUTILITY_V1,"COMPUTILITY_V2_VISUAL":$COMPUTILITY_V2_VISUAL,"COMPUTILITY_V2_CPU":$COMPUTILITY_V2_CPU,"FREEFORM_SHADOW":$FREEFORM_SHADOW,"FREEFORM_CORNER":$FREEFORM_CORNER},"live":{"background_blur_supported":"$(clean_prop persist.sys.background_blur_supported)","background_blur_status_default":"$(clean_prop persist.sys.background_blur_status_default)","bionic_material_supported":"$(clean_prop persist.sys.bionic_material_supported)","advanced_visual_release":"$(clean_prop persist.sys.advanced_visual_release)","computility_cpulevel":"$(clean_prop persist.sys.computility.cpulevel)","computility_gpulevel":"$(clean_prop persist.sys.computility.gpulevel)","computilityV2_gpulevel":"$(clean_prop persist.sys.computilityV2.gpulevel)","computilityV2_devicelevel":"$(clean_prop persist.sys.computilityV2.devicelevel)","computilityV2_cpulevel":"$(clean_prop persist.sys.computilityV2.cpulevel)","freeform_hwui_shadow_supported":"$(clean_prop persist.sys.device.freeform_hwui_shadow_supported)","freeform_hwui_corner_supported":"$(clean_prop persist.sys.device.freeform_hwui_corner_supported)"}}
EOF
}

cmd="$1"
case "$cmd" in
  ensure|init)
    ensure_config
    sync_persistent_props
    update_module_description
    ;;
  status|"")
    ensure_config
    print_status_json
    ;;
  set)
    req_key="$2"
    req_val="$3"
    case "$req_val" in
      0|1) ;;
      *) echo '{"error":"invalid_value"}'; exit 1 ;;
    esac
    ensure_config
    case "$req_key" in
      BLUR) BLUR="$req_val" ;;
      LIQUID_GLASS) LIQUID_GLASS="$req_val" ;;
      VISUAL_GEN5) VISUAL_GEN5="$req_val" ;;
      COMPUTILITY_V1) COMPUTILITY_V1="$req_val" ;;
      COMPUTILITY_V2_VISUAL) COMPUTILITY_V2_VISUAL="$req_val" ;;
      COMPUTILITY_V2_CPU) COMPUTILITY_V2_CPU="$req_val" ;;
      FREEFORM_SHADOW) FREEFORM_SHADOW="$req_val" ;;
      FREEFORM_CORNER) FREEFORM_CORNER="$req_val" ;;
      *) echo '{"error":"invalid_key"}'; exit 1 ;;
    esac
    write_config
    sync_persistent_props
    update_module_description
    print_status_json
    ;;
  preset)
    mode="$2"
    ensure_config
    case "$mode" in
      recommended)
        reset_defaults
        ;;
      all)
        BLUR=1; LIQUID_GLASS=1; VISUAL_GEN5=1; COMPUTILITY_V1=1; COMPUTILITY_V2_VISUAL=1
        COMPUTILITY_V2_CPU=1; FREEFORM_SHADOW=1; FREEFORM_CORNER=1
        ;;
      stock)
        BLUR=0; LIQUID_GLASS=0; VISUAL_GEN5=0; COMPUTILITY_V1=0; COMPUTILITY_V2_VISUAL=0
        COMPUTILITY_V2_CPU=0; FREEFORM_SHADOW=0; FREEFORM_CORNER=0
        ;;
      *)
        echo '{"error":"invalid_preset"}'
        exit 1
        ;;
    esac
    write_config
    sync_persistent_props
    update_module_description
    print_status_json
    ;;
  sync-boot)
    ensure_config
    sync_persistent_props
    if [ "$BLUR" = "0" ]; then
      settings delete secure background_blur_enable >/dev/null 2>&1 || true
    fi
    if [ "$LIQUID_GLASS" = "0" ]; then
      settings delete secure material_style >/dev/null 2>&1 || true
      settings delete secure material_style_selected >/dev/null 2>&1 || true
    fi
    update_module_description
    ;;
  reboot)
    svc power reboot >/dev/null 2>&1 || /system/bin/reboot
    ;;
  *)
    echo '{"error":"unknown_command"}'
    exit 1
    ;;
esac
