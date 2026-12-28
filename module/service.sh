#!/system/bin/sh
MODDIR=${0%/*}
exec 9> "$MODDIR/service.lock"
/system/bin/flock -n 9 9>&9 || exit 0
. "$MODDIR/status-description.sh"
until [ "$(/system/bin/getprop sys.boot_completed)" = 1 ]; do sleep 2; done
/system/bin/timeout -k 2 15 "$MODDIR/bin/miapp" status > "$MODDIR/status.log" 2>&1
# Badge/icon cache: clear launcher cache once per module version so folder
# preview badges re-render after an update.
VER=$(grep '^versionCode=' "$MODDIR/module.prop" | cut -d= -f2)
if [ "$(cat /data/system/miapp_xspace/badge_cache_ver 2>/dev/null)" != "$VER" ]; then
  mkdir -p /data/system/miapp_xspace
  # Async + delayed: let boot settle and Dart badge patch install first,
  # then clear launcher icon cache and restart it once so previews
  # re-render with badges. Never block boot, never clear app data.
  ( sleep 60
    # pm cache-only clear drops the whole icon cache incl. stale unbadged
    # 999 icons cached before the Dart badge patch was ready (1.2.70).
    /system/bin/pm clear --cache-only com.miui.home >/dev/null 2>&1
    rm -rf /data/user_de/0/com.miui.home/cache/* /data/data/com.miui.home/cache/* /data/user_de/0/com.miui.home/code_cache/* 2>/dev/null
    /system/bin/am force-stop com.miui.home >/dev/null 2>&1
    echo "$VER" > /data/system/miapp_xspace/badge_cache_ver ) &
fi
/system/bin/timeout -k 2 20 "$MODDIR/bin/miapp" boot-spaces > "$MODDIR/boot-spaces.log" 2>&1
# Custom clone names are event-driven: inotifyd watches the registry directory
# and runs sync-refresh.sh on each clones.properties replacement, which rebuilds
# the launcher TSV; titles are numbered in-process, no launcher restart.
# No polling: an idle device does no name-sync work at all.
# Watch the same registry directory Java uses (legacy installs keep miapp_instances).
DATA_DIR=/data/system/miapp_xspace
[ -d /data/system/miapp_instances ] && DATA_DIR=/data/system/miapp_instances
mkdir -p "$DATA_DIR"
/system/bin/pkill -f 'sync-refresh.sh' 2>/dev/null
/system/bin/inotifyd "$MODDIR/sync-refresh.sh" "$DATA_DIR:nmy" > /data/local/tmp/miapp-inotifyd.log 2>&1 &
# Regenerate only after package/locale changes. Boot: run once,
# then seed baselines. Loop triggers only
# when a new value is stable for two consecutive rounds and at least 300s
# passed since the last run (packages.xml mtime churn caused refresh storms).
labels_sig() { echo "$(stat -c '%Y:%i:%s' /data/system/packages.xml 2>/dev/null):$(getprop persist.sys.locale)"; }
state_sig() { stat -c '%n:%Y:%i:%s' /data/system/users/userlist.xml /data/system/users/*.xml /data/system/users/*/package-restrictions.xml /data/system/packages.xml 2>/dev/null; }
( /system/bin/timeout -k 2 30 "$MODDIR/bin/miapp" refresh-titles > "$MODDIR/titles.log" 2>&1
  for tsv in /data/user_de/0/com.miui.home/files/miapp-owner-labels.tsv /data/user_de/0/com.miui.home/files/miapp-custom-names.tsv; do
    [ -f "$tsv" ] && chmod 0644 "$tsv" 2>/dev/null && restorecon "$tsv" 2>/dev/null
  done
  sleep 20; /system/bin/timeout -k 2 20 "$MODDIR/bin/miapp" repair-launcher > "$MODDIR/launcher-repair.log" 2>&1 ) &
last_labels="$(labels_sig)"; last_state="$(state_sig)"
pend_labels=; pend_state=; last_run=$(date +%s); health_tick=0
while [ -d "$MODDIR" ] && [ ! -f "$MODDIR/disable" ] && [ ! -f "$MODDIR/remove" ]; do
  health_tick=$((health_tick + 1))
  if [ $((health_tick % 32)) -eq 1 ]; then
    if ! /system/bin/timeout -k 2 12 "$MODDIR/bin/miapp" health "$MODDIR" > "$MODDIR/health.log" 2>&1; then
      miapp_description "状态检查失败或超时：查看 health.log"
    fi
  fi
  now=$(date +%s)
  cur="$(labels_sig)"
  if [ "$cur" != "$last_labels" ] && [ "$cur" = "$pend_labels" ] && [ $((now - last_run)) -ge 300 ]; then
    if /system/bin/timeout -k 2 30 "$MODDIR/bin/miapp" refresh-titles > "$MODDIR/titles.log" 2>&1; then last_labels="$cur"; last_run=$now; fi
  fi
  pend_labels="$cur"
  cur="$(state_sig)"
  if [ "$cur" != "$last_state" ] && [ "$cur" = "$pend_state" ] && [ $((now - last_run)) -ge 300 ]; then
    if /system/bin/timeout -k 2 20 "$MODDIR/bin/miapp" repair-launcher > "$MODDIR/launcher-repair.log" 2>&1; then last_state="$cur"; last_run=$now; fi
  fi
  pend_state="$cur"
  sleep 15
done
if [ -d "$MODDIR" ]; then miapp_description "已禁用/待卸载：重启后生效"; fi
