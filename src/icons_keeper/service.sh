#!/system/bin/sh
MODDIR=${0%/*}
SRC="$MODDIR/icons"
T=/data/system/theme/icons
LOG="$MODDIR/keeper.log"
[ -f "$SRC" ] || exit 0
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 3; done
sleep 20
apply() {
  rm -f "$T" 2>/dev/null
  [ -f "$T" ] && mv -f "$T" "$T.reset" 2>/dev/null
  cp "$SRC" "$T" && chmod 755 "$T"
  am force-stop com.miui.home
  echo "$(date) applied" >> "$LOG"
}
WANT=$(stat -c %s "$SRC")
while true; do
  HAVE=$(stat -c %s "$T" 2>/dev/null)
  [ "$HAVE" != "$WANT" ] && apply
  sleep 60
done
