#!/system/bin/sh
# Rollback limpio al desinstalar el modulo desde KernelSU Next:
# 1) Limpia caches y datos de AndroidDeveloperVerifier y PlayAutoInstallStubApp para que
#    ambos APKs originales de /product se reescaneen limpiamente al reiniciar.
# 2) Programa limpieza unica en el siguiente arranque para retirar los placeholders de usuario
#    (safetycore y contactkeys) SOLO si siguen siendo los APK de sorry-google v6.7.

rm -rf /data/system/package_cache/*/*AndroidDeveloperVerifier* 2>/dev/null || true
rm -rf /data/dalvik-cache/arm64/*AndroidDeveloperVerifier* 2>/dev/null || true
rm -rf /data/data/com.google.android.verifier /data/user_de/0/com.google.android.verifier 2>/dev/null || true

rm -rf /data/system/package_cache/*/*PlayAutoInstallStubApp* 2>/dev/null || true
rm -rf /data/dalvik-cache/arm64/*PlayAutoInstallStubApp* 2>/dev/null || true
rm -rf /data/data/android.autoinstalls.config.Xiaomi.model /data/user_de/0/android.autoinstalls.config.Xiaomi.model 2>/dev/null || true

rm -f /data/local/tmp/sorry_google_placeholders.log 2>/dev/null || true

mkdir -p /data/adb/service.d
cat <<'EOF' > /data/adb/service.d/cleanup_sorry_google_once.sh
#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 3
done
sleep 8

# Si el modulo fue reinstalado, cancelar la limpieza
if [ -d /data/adb/modules/hos4_sorry_google_placeholders ] && \
   [ ! -f /data/adb/modules/hos4_sorry_google_placeholders/disable ] && \
   [ ! -f /data/adb/modules/hos4_sorry_google_placeholders/remove ]; then
  rm -f "$0"
  exit 0
fi

# Asegurar que AndroidDeveloperVerifier original de sistema quede habilitado
cmd package install-existing --user 0 com.google.android.verifier >/dev/null 2>&1 || true

# Retirar placeholders de usuario solo si su SHA-256 corresponde a sorry-google v6.7
remove_if_placeholder() {
  pkg="$1"
  ph_sha="$2"
  cur_path="$(pm path "$pkg" 2>/dev/null | head -n 1 | sed 's/^package://')"
  if [ -n "$cur_path" ] && [ -f "$cur_path" ]; then
    cur_sha="$(sha256sum "$cur_path" 2>/dev/null | awk '{print $1}')"
    if [ "$cur_sha" = "$ph_sha" ]; then
      cmd package uninstall "$pkg" >/dev/null 2>&1 || pm uninstall "$pkg" >/dev/null 2>&1 || true
    fi
  fi
}

remove_if_placeholder "com.google.android.safetycore" "439437150a6dd294c0b041f8f8d7b02e768bcfeb662d714a9cb629a88601010f"
remove_if_placeholder "com.google.android.contactkeys" "36aca128d93ea9ef13bd4ba4250caf7b8fa411c53445c15928d2fde3a02739d8"

rm -f "$0"
exit 0
EOF
chmod 0755 /data/adb/service.d/cleanup_sorry_google_once.sh
exit 0
