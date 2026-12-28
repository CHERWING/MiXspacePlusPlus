#!/system/bin/sh
# Invoked by inotifyd on registry-directory events:
#   inotifyd PROG FILE:MASK   ->   PROG EVENTS FILE [DIRFILE]
# $1 = event codes, $2 = watched dir, $3 = changed file inside the dir.
# CloneRegistry.write() atomically replaces clones.properties via a temp file
# + rename, generating n/m/y events. Only react to that file, never to
# hook.status or the lock file, to avoid needless refreshes.
[ "$3" = "clones.properties" ] || [ "$3" = "clones.properties.new" ] || exit 0
MODDIR=${0%/*}
LOG=/data/local/tmp/miapp-sync.log
# Debounce the burst of events from one atomic write into a single refresh.
exec 9> "$MODDIR/sync-refresh.lock"
/system/bin/flock -n 9 9>&9 || exit 0
# Let the rename settle so sync-names reads a consistent registry.
sleep 0.4
"$MODDIR/bin/miapp" sync-names > "$LOG" 2>&1
for tsv in /data/user_de/0/com.miui.home/files/miapp-owner-labels.tsv /data/user_de/0/com.miui.home/files/miapp-custom-names.tsv; do [ -f "$tsv" ] && chmod 0644 "$tsv" 2>/dev/null && restorecon "$tsv" 2>/dev/null; done
/system/bin/am force-stop com.miui.home >/dev/null 2>&1
echo "refreshed $(date +%H:%M:%S)" >> "$LOG"
