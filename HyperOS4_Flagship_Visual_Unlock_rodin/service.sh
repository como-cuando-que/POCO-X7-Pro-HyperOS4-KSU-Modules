#!/system/bin/sh
# Sincroniza propiedades persistentes y limpia Settings.Secure tras arrancar segun config.conf.

MODDIR="${0%/*}"
[ "$MODDIR" = "$0" ] && MODDIR="."

i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$i" -lt 60 ]; do
  sleep 2
  i=$((i + 1))
done
sleep 3

sh "$MODDIR/visualctl.sh" sync-boot >/dev/null 2>&1 || true
exit 0
