#!/system/bin/sh
# service.sh - Arranca apply_profile.sh tras completar el boot (POSIX sh puro).

MODDIR=${0%/*}
LOGFILE="/data/local/tmp/opti_hyperos.log"
KILLSWITCH="/data/local/tmp/opti_hyperos_disable"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)] $1" >> "$LOGFILE" 2>/dev/null
}

if [ -f "$KILLSWITCH" ]; then
  log "KILLSWITCH detectado ($KILLSWITCH). Saliendo sin aplicar ajustes."
  exit 0
fi

# Esperar boot completo (timeout maximo 180s)
_waited=0
while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
  _waited=$((_waited + 2))
  if [ "$_waited" -ge 180 ]; then
    log "TIMEOUT esperando sys.boot_completed tras 180s. Saliendo."
    exit 0
  fi
done

# Dar margen para que init de HyperOS y demonios MediaTek terminen de estabilizarse
sleep 20

if [ -f "$MODDIR/apply_profile.sh" ]; then
  sh "$MODDIR/apply_profile.sh"
fi

exit 0
