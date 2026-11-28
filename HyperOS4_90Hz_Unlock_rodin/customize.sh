#!/system/bin/sh
# HyperOS 4 90Hz Refresh Rate Unlock (rodin) v1.0
# Dynamically patches the device's live rodin.xml so future HyperOS 4 updates stay compatible.

DEV="$(getprop ro.product.device)"
SDK="$(getprop ro.build.version.sdk)"

ui_print "=============================================="
ui_print " HyperOS 4 90Hz Refresh Rate Unlock (rodin) v1.0"
ui_print " Authors: como-cuando-que & Antigravity"
ui_print "=============================================="
ui_print "- Device: ${DEV:-unknown} | SDK: ${SDK:-unknown}"

SRC="/product/etc/device_features/${DEV}.xml"
if [ ! -f "$SRC" ]; then
  SRC="/product/etc/device_features/rodin.xml"
fi
[ -f "$SRC" ] || abort "! Error: device_features XML not found ($SRC)."

XML_NAME="$(basename "$SRC")"
DST_DIR="$MODPATH/system/product/etc/device_features"
DST="$DST_DIR/$XML_NAME"
mkdir -p "$DST_DIR" || abort "! Error: could not create $DST_DIR."

ui_print "- Source XML: $SRC"

# Pass 1: inspect fpsList
has_fpslist=0
in_fps=0
has_90=0
while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in
    *'name="fpsList"'*)
      has_fpslist=1
      in_fps=1
      ;;
    *'</integer-array>'*)
      in_fps=0
      ;;
    *'<item>90</item>'*)
      [ "$in_fps" -eq 1 ] && has_90=1
      ;;
  esac
done < "$SRC"

[ "$has_fpslist" -eq 1 ] || abort "! Error: fpsList array not found in $SRC."

# Pass 2: write patched XML cleanly (idempotent if 90 is already present)
in_fps=0
inserted=0
: > "$DST"
while IFS= read -r line || [ -n "$line" ]; do
  printf '%s
' "$line" >> "$DST"
  case "$line" in
    *'name="fpsList"'*)
      in_fps=1
      ;;
    *'</integer-array>'*)
      in_fps=0
      ;;
    *'<item>120</item>'*)
      if [ "$in_fps" -eq 1 ] && [ "$has_90" -eq 0 ] && [ "$inserted" -eq 0 ]; then
        printf '        <item>90</item>
' >> "$DST"
        inserted=1
      fi
      ;;
  esac
done < "$SRC"

# Sanity verification
ORIG_LINES="$(wc -l < "$SRC")"
NEW_LINES="$(wc -l < "$DST")"
if [ "$has_90" -eq 1 ]; then
  ui_print "- 90Hz entry already present in fpsList; preserved cleanly ($NEW_LINES lines)."
else
  [ "$inserted" -eq 1 ] || abort "! Error: failed to insert <item>90</item> inside fpsList."
  [ "$NEW_LINES" -eq $((ORIG_LINES + 1)) ] || abort "! Error: unexpected line count ($ORIG_LINES -> $NEW_LINES)."
  ui_print "- Added <item>90</item> to fpsList (120 / 90 / 60 Hz) [$ORIG_LINES -> $NEW_LINES lines]."
fi

set_perm_recursive "$MODPATH/system" 0 0 0755 0644
set_perm "$MODPATH/uninstall.sh" 0 0 0755

ui_print ""
ui_print "- Requirement: Hybrid Mount active & Unmount modules by default OFF."
ui_print "- Does NOT require DisableApkVerification."
ui_print "- Reboot, then open: Settings > Display & brightness > Refresh rate > Custom."
