#!/system/bin/sh
# HyperOS 4 Sorry Google Placeholders + Anti-PAI (v1.1 - rushiranpise/sorry-google v6.7)
# 1) com.google.android.verifier   -> /product/priv-app/AndroidDeveloperVerifier (systemless OverlayFS + whiteout oat/ | bind fallback)
# 2) com.google.android.safetycore -> /data/app (desinstala Google + instala placeholder v6.7)
# 3) com.google.android.contactkeys -> /data/app (desinstala Google + instala placeholder v6.7)
# 4) android.autoinstalls.config.Xiaomi.model -> oculta /product/app/PlayAutoInstallStubApp (whiteout .remove / c 0 0 | bind fallback)

SKIPUNZIP=0

VERIFIER_SYS_DIR="/product/priv-app/AndroidDeveloperVerifier"
VERIFIER_MOD_DIR="$MODPATH/system/product/priv-app/AndroidDeveloperVerifier"
VERIFIER_OAT_MOD="$VERIFIER_MOD_DIR/oat"
VERIFIER_APK="$VERIFIER_MOD_DIR/AndroidDeveloperVerifier.apk"
PAI_SYS_DIR="/product/app/PlayAutoInstallStubApp"
PAI_MOD_DIR="$MODPATH/system/product/app/PlayAutoInstallStubApp"
PAI_PKG="android.autoinstalls.config.Xiaomi.model"
SAFETYCORE_APK="$MODPATH/apks/safetycore-release.apk"
CONTACTKEYS_APK="$MODPATH/apks/contactkeys-release.apk"

IS_HYBRID_MOUNT=0
if [ -d /data/adb/modules/hybrid_mount ] && [ ! -f /data/adb/modules/hybrid_mount/disable ] && [ ! -f /data/adb/modules/hybrid_mount/remove ]; then
  IS_HYBRID_MOUNT=1
fi

ui_print "===================================================="
ui_print "  HyperOS 4 Sorry Google Placeholders + Anti-PAI v1.1"
ui_print "  Placeholders: rushiranpise/sorry-google v6.7"
ui_print "===================================================="

for f in "$VERIFIER_APK" "$SAFETYCORE_APK" "$CONTACTKEYS_APK"; do
  if [ ! -f "$f" ]; then
    abort "! Error: falta APK interno del modulo: $f"
  fi
done

# Permisos y contexto SELinux base del modulo (antes de crear cualquier mknod whiteout)
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
chcon -R u:object_r:system_file:s0 "$MODPATH/system" 2>/dev/null || true

# ------------------------------------------------------------------
# 1. Android Developer Verifier (app de sistema en /product/priv-app)
# ------------------------------------------------------------------
ui_print ""
ui_print "[1/4] Android Developer Verifier (com.google.android.verifier)"
if [ -d "$VERIFIER_SYS_DIR" ]; then
  if [ "$IS_HYBRID_MOUNT" -eq 1 ]; then
    rm -rf "$VERIFIER_OAT_MOD"
    mkdir -p "$VERIFIER_OAT_MOD"
    : > "$VERIFIER_OAT_MOD/.remove"
    set_perm "$VERIFIER_OAT_MOD" 0 0 0755
    set_perm "$VERIFIER_OAT_MOD/.remove" 0 0 0644
    chcon -R u:object_r:system_file:s0 "$VERIFIER_OAT_MOD" 2>/dev/null || true
    ui_print "  * Metodo: OverlayFS via Hybrid Mount (+ whiteout oat/.remove)"
  elif [ -e /data/adb/metamodule ] || [ -d /data/adb/magisk ]; then
    rm -rf "$VERIFIER_OAT_MOD"
    mknod "$VERIFIER_OAT_MOD" c 0 0
    chmod 0000 "$VERIFIER_OAT_MOD"
    chown 0:0 "$VERIFIER_OAT_MOD"
    chcon u:object_r:system_file:s0 "$VERIFIER_OAT_MOD" 2>/dev/null || true
    ui_print "  * Metodo: OverlayFS (+ whiteout oat c 0 0)"
  else
    rm -rf "$VERIFIER_OAT_MOD"
    ui_print "  * Metodo: bind-mount en post-fs-data.sh (sin metamodulo detectado)"
  fi

  if [ "$(getprop sys.boot_completed)" = "1" ] && command -v cmd >/dev/null 2>&1; then
    cur_vpath="$(pm path com.google.android.verifier 2>/dev/null | head -n 1 | sed 's/^package://')"
    case "$cur_vpath" in
      /data/app/*)
        ui_print "  * Quitando actualizacion de Google Play en /data/app..."
        cmd package uninstall-system-updates com.google.android.verifier >/dev/null 2>&1 || \
          pm uninstall-system-updates com.google.android.verifier >/dev/null 2>&1 || true
        ;;
      *)
        ui_print "  * Sin actualizacion previa en /data/app"
        ;;
    esac
    pm clear com.google.android.verifier >/dev/null 2>&1 || true
  fi

  rm -rf /data/system/package_cache/*/*AndroidDeveloperVerifier* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*AndroidDeveloperVerifier* 2>/dev/null || true
  ui_print "  * Cache de PackageManager/Dalvik limpiada (se activara al reiniciar)"
else
  ui_print "  ! Aviso: $VERIFIER_SYS_DIR no existe en esta ROM; se omitira montaje de sistema."
fi

# Funcion auxiliar para reemplazar apps de usuario (SafetyCore y ContactKeys)
install_user_placeholder() {
  pkg="$1"
  apk="$2"
  label="$3"

  ui_print ""
  ui_print "$label ($pkg)"

  if [ "$(getprop sys.boot_completed)" != "1" ] || ! command -v pm >/dev/null 2>&1; then
    ui_print "  * Entorno sin PackageManager activo: service.sh lo instalara al iniciar"
    return 0
  fi

  exp_sha="$(sha256sum "$apk" 2>/dev/null | awk '{print $1}')"
  cur_path="$(pm path "$pkg" 2>/dev/null | head -n 1 | sed 's/^package://')"
  cur_sha=""
  if [ -n "$cur_path" ] && [ -f "$cur_path" ]; then
    cur_sha="$(sha256sum "$cur_path" 2>/dev/null | awk '{print $1}')"
  fi

  if [ -n "$exp_sha" ] && [ "$cur_sha" = "$exp_sha" ] && \
     pm list packages --user 0 2>/dev/null | grep -q "^package:${pkg}$"; then
    ui_print "  * Placeholder v6.7 ya instalado y verificado (SHA-256 identico)"
    return 0
  fi

  if pm list packages -u 2>/dev/null | grep -q "^package:${pkg}$"; then
    ui_print "  * Eliminando version existente de $pkg..."
    cmd package uninstall-system-updates "$pkg" >/dev/null 2>&1 || true
    if ! cmd package uninstall "$pkg" >/dev/null 2>&1; then
      pm uninstall "$pkg" >/dev/null 2>&1 || pm uninstall --user 0 "$pkg" >/dev/null 2>&1 || true
    fi
  fi

  apk_size="$(stat -c '%s' "$apk" 2>/dev/null)"
  ui_print "  * Instalando placeholder v6.7 (versionCode 99999)..."
  if [ -n "$apk_size" ] && cmd package install -r -S "$apk_size" - < "$apk" >/dev/null 2>&1; then
    ui_print "  * OK: placeholder instalado correctamente"
    return 0
  fi

  tmp_apk="/data/local/tmp/sg_${pkg}.apk"
  cp -f "$apk" "$tmp_apk" 2>/dev/null
  chmod 0644 "$tmp_apk" 2>/dev/null
  if pm install -r "$tmp_apk" >/dev/null 2>&1; then
    rm -f "$tmp_apk" 2>/dev/null
    ui_print "  * OK: placeholder instalado correctamente (fallback tmp)"
  else
    rm -f "$tmp_apk" 2>/dev/null
    ui_print "  ! Aviso: fallo instalacion inmediata; service.sh reintentara tras reiniciar"
  fi
}

# ------------------------------------------------------------------
# 2 y 3. SafetyCore y Key Verifier (apps de usuario en /data/app)
# ------------------------------------------------------------------
install_user_placeholder "com.google.android.safetycore" "$SAFETYCORE_APK" "[2/4] Android System SafetyCore"
install_user_placeholder "com.google.android.contactkeys" "$CONTACTKEYS_APK" "[3/4] Android System Key Verifier"

# ------------------------------------------------------------------
# 4. Play Auto Installs (oculta /product/app/PlayAutoInstallStubApp)
# ------------------------------------------------------------------
ui_print ""
ui_print "[4/4] Play Auto Installs ($PAI_PKG)"
if [ -d "$PAI_SYS_DIR" ]; then
  rm -rf "$PAI_MOD_DIR"
  mkdir -p "$MODPATH/system/product/app"
  if [ "$IS_HYBRID_MOUNT" -eq 1 ]; then
    mkdir -p "$PAI_MOD_DIR"
    : > "$PAI_MOD_DIR/.remove"
    set_perm "$MODPATH/system/product/app" 0 0 0755
    set_perm "$PAI_MOD_DIR" 0 0 0755
    set_perm "$PAI_MOD_DIR/.remove" 0 0 0644
    chcon -R u:object_r:system_file:s0 "$MODPATH/system/product/app" 2>/dev/null || true
    ui_print "  * Whiteout Hybrid Mount creado: PlayAutoInstallStubApp/.remove"
  elif [ -e /data/adb/metamodule ] || [ -d /data/adb/magisk ]; then
    set_perm "$MODPATH/system/product/app" 0 0 0755
    mknod "$PAI_MOD_DIR" c 0 0
    chmod 0000 "$PAI_MOD_DIR"
    chown 0:0 "$PAI_MOD_DIR"
    chcon -R u:object_r:system_file:s0 "$MODPATH/system/product/app" 2>/dev/null || true
    ui_print "  * Whiteout OverlayFS creado: mknod c 0 0 en PlayAutoInstallStubApp"
  else
    mkdir -p "$PAI_MOD_DIR"
    set_perm "$MODPATH/system/product/app" 0 0 0755
    set_perm "$PAI_MOD_DIR" 0 0 0755
    chcon -R u:object_r:system_file:s0 "$MODPATH/system/product/app" 2>/dev/null || true
    ui_print "  * Respaldo bind-mount preparado para PlayAutoInstallStubApp"
  fi
  if [ "$(getprop sys.boot_completed)" = "1" ] && command -v cmd >/dev/null 2>&1; then
    cmd package uninstall-system-updates "$PAI_PKG" >/dev/null 2>&1 || \
      pm uninstall-system-updates "$PAI_PKG" >/dev/null 2>&1 || true
    pm uninstall --user 0 "$PAI_PKG" >/dev/null 2>&1 || true
    settings put secure pai_selection_page_complete 1 >/dev/null 2>&1 || true
  fi
  rm -f /data/miui/pai/pre_install.appsflyer 2>/dev/null || true
  rm -rf /data/system/package_cache/*/*PlayAutoInstallStubApp* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*PlayAutoInstallStubApp* 2>/dev/null || true
  ui_print "  * OK: PlayAutoInstallStubApp marcado para whiteout permanente"
else
  ui_print "  * $PAI_SYS_DIR no existe en esta ROM; omitido."
fi

ui_print ""
ui_print "===================================================="
ui_print "- Reinicia para activar Android Developer Verifier"
ui_print "  y el bloqueo permanente de Play Auto Installs."
ui_print "- Desinstalar el modulo restaura todo limpiamente."
ui_print "===================================================="
