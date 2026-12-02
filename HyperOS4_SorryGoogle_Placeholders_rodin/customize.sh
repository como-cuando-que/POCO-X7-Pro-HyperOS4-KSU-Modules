#!/system/bin/sh
# HyperOS 4 Sorry Google Placeholders (v1.0 - rushiranpise/sorry-google v6.7)
# 1) com.google.android.verifier   -> /product/priv-app/AndroidDeveloperVerifier (systemless OverlayFS / bind fallback)
# 2) com.google.android.safetycore -> /data/app (desinstala Google + instala placeholder v6.7)
# 3) com.google.android.contactkeys -> /data/app (desinstala Google + instala placeholder v6.7)

SKIPUNZIP=0

# Opaque replace en OverlayFS (Hybrid Mount / Magisk) para ocultar tambien oat/arm64/*.odex|vdex de Google
REPLACE="
/system/product/priv-app/AndroidDeveloperVerifier
"

VERIFIER_SYS_DIR="/product/priv-app/AndroidDeveloperVerifier"
VERIFIER_MOD_DIR="$MODPATH/system/product/priv-app/AndroidDeveloperVerifier"
VERIFIER_APK="$VERIFIER_MOD_DIR/AndroidDeveloperVerifier.apk"
SAFETYCORE_APK="$MODPATH/apks/safetycore-release.apk"
CONTACTKEYS_APK="$MODPATH/apks/contactkeys-release.apk"

ui_print "===================================================="
ui_print "  HyperOS 4 Sorry Google Placeholders (v1.0)"
ui_print "  Placeholders: rushiranpise/sorry-google v6.7"
ui_print "===================================================="

for f in "$VERIFIER_APK" "$SAFETYCORE_APK" "$CONTACTKEYS_APK"; do
  if [ ! -f "$f" ]; then
    abort "! Error: falta APK interno del modulo: $f"
  fi
done

# Permisos y contexto SELinux del modulo
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
chcon -R u:object_r:system_file:s0 "$MODPATH/system" 2>/dev/null || true

# Marcar directorio AndroidDeveloperVerifier como opaco en OverlayFS (oculta oat/ stock)
if command -v setfattr >/dev/null 2>&1; then
  setfattr -n trusted.overlay.opaque -v y "$VERIFIER_MOD_DIR" 2>/dev/null || true
fi

# ------------------------------------------------------------------
# 1. Android Developer Verifier (app de sistema en /product/priv-app)
# ------------------------------------------------------------------
ui_print ""
ui_print "[1/3] Android Developer Verifier (com.google.android.verifier)"
if [ -d "$VERIFIER_SYS_DIR" ]; then
  if [ -e /data/adb/metamodule ] || [ -d /data/adb/magisk ]; then
    ui_print "  * Metodo: OverlayFS opaco via Hybrid Mount / Magisk (oculta APK y oat/ stock)"
  else
    ui_print "  * Metodo: bind-mount en post-fs-data.sh (sin metamodulo detectado)"
  fi

  # Si el sistema esta arrancado, eliminar cualquier actualizacion de Google Play en /data/app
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

  # Limpiar cache de PackageManager y dalvik para escaneo limpio del nuevo certificado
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

  # Quitar cualquier version previa (Google real u otra firma)
  if pm list packages -u 2>/dev/null | grep -q "^package:${pkg}$"; then
    ui_print "  * Eliminando version existente de $pkg..."
    cmd package uninstall-system-updates "$pkg" >/dev/null 2>&1 || true
    if ! cmd package uninstall "$pkg" >/dev/null 2>&1; then
      pm uninstall "$pkg" >/dev/null 2>&1 || pm uninstall --user 0 "$pkg" >/dev/null 2>&1 || true
    fi
  fi

  # Instalar placeholder v6.7 (stdin con -S para evitar problemas de SELinux; fallback a /data/local/tmp)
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
install_user_placeholder "com.google.android.safetycore" "$SAFETYCORE_APK" "[2/3] Android System SafetyCore"
install_user_placeholder "com.google.android.contactkeys" "$CONTACTKEYS_APK" "[3/3] Android System Key Verifier"

ui_print ""
ui_print "===================================================="
ui_print "- Reinicia para activar Android Developer Verifier"
ui_print "  placeholder en /product/priv-app."
ui_print "- Desinstalar el modulo restaura todo limpiamente."
ui_print "===================================================="
