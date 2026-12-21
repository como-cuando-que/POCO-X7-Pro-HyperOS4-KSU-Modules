#!/system/bin/sh
# Verificacion y autorreparacion tras completar el arranque de Android.
# Garantiza que los 3 placeholders de rushiranpise/sorry-google v6.7 sigan activos
# y que Play Auto Installs (/product/app/PlayAutoInstallStubApp) siga oculto.

MODDIR="${0%/*}"
LOG="/data/local/tmp/sorry_google_placeholders.log"
VERIFIER_MOD_APK="$MODDIR/system/product/priv-app/AndroidDeveloperVerifier/AndroidDeveloperVerifier.apk"
VERIFIER_SYS_APK="/product/priv-app/AndroidDeveloperVerifier/AndroidDeveloperVerifier.apk"
PAI_SYS_APK="/product/app/PlayAutoInstallStubApp/PlayAutoInstallStubApp.apk"
PAI_PKG="android.autoinstalls.config.Xiaomi.model"
SAFETYCORE_APK="$MODDIR/apks/safetycore-release.apk"
CONTACTKEYS_APK="$MODDIR/apks/contactkeys-release.apk"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') [service] $1" >> "$LOG"
}

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 8

# ------------------------------------------------------------------
# 1. Verificar Android Developer Verifier (/product/priv-app)
# ------------------------------------------------------------------
exp_vsha="$(sha256sum "$VERIFIER_MOD_APK" 2>/dev/null | awk '{print $1}')"
sys_vsha="$(sha256sum "$VERIFIER_SYS_APK" 2>/dev/null | awk '{print $1}')"

if [ -n "$exp_vsha" ] && [ "$sys_vsha" = "$exp_vsha" ]; then
  log "OK: $VERIFIER_SYS_APK montado con placeholder v6.7 (SHA-256 verificado)."

  if [ ! -d "/product/priv-app/AndroidDeveloperVerifier/oat" ]; then
    log "OK: /product/priv-app/AndroidDeveloperVerifier/oat oculto via whiteout."
  fi

  if ! pm list packages --user 0 2>/dev/null | grep -q "^package:com\.google\.android\.verifier$"; then
    cmd package install-existing --user 0 com.google.android.verifier >/dev/null 2>&1 || true
    log "Rehabilitado placeholder com.google.android.verifier para user 0."
  fi

  cur_vpath="$(pm path com.google.android.verifier 2>/dev/null | head -n 1 | sed 's/^package://')"
  case "$cur_vpath" in
    /data/app/*)
      log "Detectada actualizacion residual de verifier en /data/app; retirando..."
      cmd package uninstall-system-updates com.google.android.verifier >/dev/null 2>&1 || \
        pm uninstall-system-updates com.google.android.verifier >/dev/null 2>&1 || true
      ;;
  esac
else
  log "AVISO: $VERIFIER_SYS_APK no coincide con placeholder (sys=$sys_vsha, exp=$exp_vsha)."
fi

# ------------------------------------------------------------------
# 2 y 3. Verificar / instalar SafetyCore y ContactKeys (/data/app)
# ------------------------------------------------------------------
ensure_user_placeholder() {
  pkg="$1"
  apk="$2"

  [ -f "$apk" ] || return 0
  exp_sha="$(sha256sum "$apk" 2>/dev/null | awk '{print $1}')"
  cur_path="$(pm path "$pkg" 2>/dev/null | head -n 1 | sed 's/^package://')"
  cur_sha=""
  if [ -n "$cur_path" ] && [ -f "$cur_path" ]; then
    cur_sha="$(sha256sum "$cur_path" 2>/dev/null | awk '{print $1}')"
  fi

  if [ -n "$exp_sha" ] && [ "$cur_sha" = "$exp_sha" ] && \
     pm list packages --user 0 2>/dev/null | grep -q "^package:${pkg}$"; then
    log "OK: $pkg activo con placeholder v6.7."
    return 0
  fi

  log "Reinstalando placeholder v6.7 para $pkg (actual: ${cur_path:-ausente})..."
  if pm list packages -u 2>/dev/null | grep -q "^package:${pkg}$"; then
    cmd package uninstall-system-updates "$pkg" >/dev/null 2>&1 || true
    if ! cmd package uninstall "$pkg" >/dev/null 2>&1; then
      pm uninstall "$pkg" >/dev/null 2>&1 || pm uninstall --user 0 "$pkg" >/dev/null 2>&1 || true
    fi
  fi

  apk_size="$(stat -c '%s' "$apk" 2>/dev/null)"
  if [ -n "$apk_size" ] && cmd package install -r -S "$apk_size" - < "$apk" >/dev/null 2>&1; then
    log "OK: $pkg instalado con placeholder v6.7."
    return 0
  fi

  tmp_apk="/data/local/tmp/sg_${pkg}.apk"
  cp -f "$apk" "$tmp_apk" 2>/dev/null
  chmod 0644 "$tmp_apk" 2>/dev/null
  if pm install -r "$tmp_apk" >/dev/null 2>&1; then
    log "OK: $pkg instalado con placeholder v6.7 (fallback tmp)."
  else
    log "ERROR: no se pudo instalar placeholder para $pkg."
  fi
  rm -f "$tmp_apk" 2>/dev/null
}

ensure_user_placeholder "com.google.android.safetycore" "$SAFETYCORE_APK"
ensure_user_placeholder "com.google.android.contactkeys" "$CONTACTKEYS_APK"

# ------------------------------------------------------------------
# 4. Verificar bloqueo permanente de Play Auto Installs (PAI)
# ------------------------------------------------------------------
settings put secure pai_selection_page_complete 1 >/dev/null 2>&1 || true
rm -f /data/miui/pai/pre_install.appsflyer 2>/dev/null || true

if [ ! -d "/product/app/PlayAutoInstallStubApp" ]; then
  log "OK: /product/app/PlayAutoInstallStubApp eliminado via whiteout."
elif [ ! -f "$PAI_SYS_APK" ]; then
  log "OK: $PAI_SYS_APK oculto por bind-mount."
else
  log "AVISO: $PAI_SYS_APK sigue visible (verifica Hybrid Mount / bind fallback)."
fi

if pm path "$PAI_PKG" >/dev/null 2>&1; then
  log "Detectado $PAI_PKG residual; retirando..."
  cmd package uninstall-system-updates "$PAI_PKG" >/dev/null 2>&1 || \
    pm uninstall-system-updates "$PAI_PKG" >/dev/null 2>&1 || true
  pm uninstall --user 0 "$PAI_PKG" >/dev/null 2>&1 || true
fi

# Resumen final en log
for p in com.google.android.verifier com.google.android.safetycore com.google.android.contactkeys "$PAI_PKG"; do
  info="$(dumpsys package "$p" 2>/dev/null | grep -E "versionCode=|versionName=|codePath=" | head -n 3 | tr '\n' ' ')"
  log "STATE $p: ${info:-ausente}"
done

exit 0
