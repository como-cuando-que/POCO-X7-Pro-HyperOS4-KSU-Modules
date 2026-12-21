#!/system/bin/sh
# Ejecuta antes de Zygote / PackageManagerService.
# 1) Limpia caches y datos obsoletos de AndroidDeveloperVerifier y PlayAutoInstallStubApp una sola vez.
# 2) Si NO hay metamodulo (Hybrid Mount) ni Magisk, hace bind-mount de respaldo de ambos directorios.

MODDIR="${0%/*}"
SRC_DIR="$MODDIR/system/product/priv-app/AndroidDeveloperVerifier"
DST_DIR="/product/priv-app/AndroidDeveloperVerifier"
PAI_SRC_DIR="$MODDIR/system/product/app/PlayAutoInstallStubApp"
PAI_DST_DIR="/product/app/PlayAutoInstallStubApp"
MARKER="$MODDIR/.first_boot_done_v11_wo"
LOG="/data/local/tmp/sorry_google_placeholders.log"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') [post-fs-data] $1" >> "$LOG"
}

: > "$LOG"

# Limpieza inicial de caches y datos obsoletos en el primer arranque tras instalar v1.1
if [ ! -f "$MARKER" ]; then
  rm -rf /data/system/package_cache/*/*AndroidDeveloperVerifier* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*AndroidDeveloperVerifier* 2>/dev/null || true
  rm -rf /data/data/com.google.android.verifier /data/user_de/0/com.google.android.verifier 2>/dev/null || true

  rm -rf /data/system/package_cache/*/*PlayAutoInstallStubApp* 2>/dev/null || true
  rm -rf /data/dalvik-cache/arm64/*PlayAutoInstallStubApp* 2>/dev/null || true
  rm -rf /data/data/android.autoinstalls.config.Xiaomi.model /data/user_de/0/android.autoinstalls.config.Xiaomi.model 2>/dev/null || true
  rm -rf /data/app/*/*android.autoinstalls.config.Xiaomi.model* 2>/dev/null || true
  rm -f /data/miui/pai/pre_install.appsflyer 2>/dev/null || true

  touch "$MARKER"
  log "Limpieza inicial de verifier y PlayAutoInstallStubApp (incl. /data/app residual) completada."
fi

# Fallback solo para KernelSU sin metamodulo (cuando Hybrid Mount / Magisk no estan presentes)
if [ ! -e /data/adb/metamodule ] && [ ! -d /data/adb/magisk ]; then
  if [ -d "$SRC_DIR" ] && [ -f "$SRC_DIR/AndroidDeveloperVerifier.apk" ] && [ -d "$DST_DIR" ]; then
    chown -R 0:0 "$SRC_DIR" 2>/dev/null || true
    chmod 0755 "$SRC_DIR" 2>/dev/null || true
    chmod 0644 "$SRC_DIR/AndroidDeveloperVerifier.apk" 2>/dev/null || true
    /system/bin/chcon -R u:object_r:system_file:s0 "$SRC_DIR" 2>/dev/null || true
    if /system/bin/mount --bind "$SRC_DIR" "$DST_DIR" >> "$LOG" 2>&1; then
      /system/bin/mount -o remount,ro,bind "$DST_DIR" 2>/dev/null || true
      log "Fallback bind-mount aplicado sobre $DST_DIR (sin metamodulo)."
    else
      log "ERROR: fallo bind-mount de respaldo sobre $DST_DIR."
    fi
  fi

  if [ -d "$PAI_SRC_DIR" ] && [ -d "$PAI_DST_DIR" ]; then
    chown -R 0:0 "$PAI_SRC_DIR" 2>/dev/null || true
    chmod 0755 "$PAI_SRC_DIR" 2>/dev/null || true
    /system/bin/chcon -R u:object_r:system_file:s0 "$PAI_SRC_DIR" 2>/dev/null || true
    if /system/bin/mount --bind "$PAI_SRC_DIR" "$PAI_DST_DIR" >> "$LOG" 2>&1; then
      /system/bin/mount -o remount,ro,bind "$PAI_DST_DIR" 2>/dev/null || true
      log "Fallback bind-mount aplicado sobre $PAI_DST_DIR (oculta PlayAutoInstallStubApp)."
    else
      log "ERROR: fallo bind-mount de respaldo sobre $PAI_DST_DIR."
    fi
  fi
else
  log "Metamodulo / Magisk detectado: montaje OverlayFS / whiteout delegado limpiamente."
fi

exit 0
