#!/system/bin/sh
# HyperOS 4 Official Launcher for POCO (rodin) v1.1
# Monta com.miui.home oficial (RELEASE-8.01.03.1383-261207-12101349-R) en /product/priv-app/MiuiHome,
# oculta /product/priv-app/MiLauncherGlobal via whiteout no destructivo y fija ro.miui.product.home=com.miui.home.

SKIPUNZIP=0

APK_SRC="$MODPATH/system/product/priv-app/MiuiHome/MiuiHome.apk"
XML_SRC="$MODPATH/system/product/etc/permissions/privapp-permissions-com.miui.home.xml"
WO_TARGET="$MODPATH/system/product/priv-app/MiLauncherGlobal"

ui_print "===================================================="
ui_print "  HyperOS 4 Official Launcher for POCO (v1.1)"
ui_print "  APK: com.miui.home RELEASE-8.01.03.1383 (oficial)"
ui_print "===================================================="

# 1. Verificar archivos internos del modulo
if [ ! -f "$APK_SRC" ] || [ ! -f "$XML_SRC" ]; then
  abort "! Error: faltan archivos internos del modulo (MiuiHome.apk o XML privapp)."
fi

# 2. Verificar entorno HyperOS 4 (runtime Rust v5 obligatorio para 8.01.03.1383)
if [ ! -f /system_ext/framework/hyperos.rustruntime.jar ] && ! pm list libraries 2>/dev/null | grep -q "hyperos\.rustruntime\.v5"; then
  abort "! Error: no se detecto hyperos.rustruntime.v5. Este launcher requiere HyperOS 4."
fi

# 3. Evitar conflicto con otros modulos de launcher activos
for conflict in hyperos_rust_launcher_mod miui_launcher_mod; do
  if [ -d "/data/adb/modules/$conflict" ] && [ ! -f "/data/adb/modules/$conflict/disable" ] && [ ! -f "/data/adb/modules/$conflict/remove" ]; then
    abort "! Error: desactiva o desinstala primero el modulo '$conflict' para evitar conflictos de launcher."
  fi
done

# 4. Verificar metamodulo de montaje en KernelSU (Hybrid Mount) si aplica
if [ -d /data/adb/ksu ] && [ ! -e /data/adb/metamodule ] && [ ! -d /data/adb/magisk ]; then
  ui_print "! AVISO: No se detecto Hybrid Mount / metamodulo en KernelSU."
  ui_print "  Instala Hybrid Mount y desactiva 'Desmontar modulos por defecto' para montar /product."
fi

# 5. Permisos y contexto SELinux
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
chcon -R u:object_r:system_file:s0 "$MODPATH/system" 2>/dev/null || true

# 6. Ocultar /product/priv-app/MiLauncherGlobal via whiteout (no destructivo)
if [ -d /product/priv-app/MiLauncherGlobal ]; then
  rm -rf "$WO_TARGET"
  if [ -d /data/adb/modules/hybrid_mount ] && [ ! -f /data/adb/modules/hybrid_mount/disable ] && [ ! -f /data/adb/modules/hybrid_mount/remove ]; then
    mkdir -p "$WO_TARGET"
    : > "$WO_TARGET/.remove"
    set_perm "$WO_TARGET" 0 0 0755
    set_perm "$WO_TARGET/.remove" 0 0 0644
    chcon -R u:object_r:system_file:s0 "$WO_TARGET" 2>/dev/null || true
    ui_print "- Whiteout Hybrid Mount creado: MiLauncherGlobal/.remove"
  else
    mknod "$WO_TARGET" c 0 0
    chmod 0000 "$WO_TARGET"
    chown 0:0 "$WO_TARGET"
    chcon u:object_r:system_file:s0 "$WO_TARGET" 2>/dev/null || true
    ui_print "- Whiteout OverlayFS creado: mknod c 0 0 en MiLauncherGlobal"
  fi
else
  ui_print "- /product/priv-app/MiLauncherGlobal no presente; omitiendo whiteout"
fi

# 7. Si POCO Launcher tenia una actualizacion previa en /data/app, retirarla para evitar conflicto de providers
if [ "$(getprop sys.boot_completed)" = "1" ] && command -v cmd >/dev/null 2>&1; then
  cur_poco="$(pm path com.mi.android.globallauncher 2>/dev/null | head -n 1 | sed 's/^package://')"
  case "$cur_poco" in
    /data/app/*)
      ui_print "- Retirando actualizacion previa de POCO Launcher en /data/app..."
      cmd package uninstall-system-updates com.mi.android.globallauncher >/dev/null 2>&1 || \
        pm uninstall-system-updates com.mi.android.globallauncher >/dev/null 2>&1 || true
      ;;
  esac
fi

# 8. Limpiar cache de escaneo de PackageManager y Dalvik/ART para MiuiHome y MiLauncherGlobal
cleared=0
for f in /data/system/package_cache/*/*; do
  case "$f" in
    *MiuiHome*|*MiLauncherGlobal*)
      rm -f "$f" 2>/dev/null && cleared=$((cleared + 1))
      ;;
  esac
done
rm -rf /data/dalvik-cache/arm64/*MiuiHome* 2>/dev/null || true

ui_print "- Propiedad: ro.miui.product.home=com.miui.home (system.prop)"
ui_print "- Permisos : 42 privapp-permissions para Android 17 (enforce)"
ui_print "- Firma    : oficial Xiaomi plataforma (no requiere DisableApkVerification)"
ui_print "- Cache PM : $cleared archivo(s) limpiado(s)"
ui_print "- Reinicia para activar HyperOS 4 Launcher."
ui_print "- Desactivar o desinstalar este modulo restaura POCO Launcher."
ui_print "===================================================="
