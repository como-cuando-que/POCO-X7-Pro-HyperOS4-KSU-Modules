#!/system/bin/sh
# post-fs-data.sh - Minimo y rapido, nunca bloquea el arranque.

LOGFILE="/data/local/tmp/opti_hyperos.log"
mkdir -p /data/local/tmp 2>/dev/null
{
  echo "=== OptiHyperOS 4 - Inicio post-fs-data ==="
  echo "Fecha: $(date 2>/dev/null)"
  echo "Dispositivo: $(getprop ro.product.device) ($(getprop ro.product.model))"
} > "$LOGFILE" 2>/dev/null
chmod 0644 "$LOGFILE" 2>/dev/null
exit 0
