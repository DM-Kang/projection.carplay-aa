#!/bin/bash
# Host only: svc/extnet.sh against a fake external hotspot and app_process.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
SH=${EXTNET_SH:-mksh} # the unit's shell: the scripts use print
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
# the unit's toolbox md5 ("<hash>  <file>"), from coreutils
mkdir -p "$W/bin"
printf '#!/bin/sh\nexec md5sum "$@"\n' > "$W/bin/md5"
printf '#!/bin/sh\necho "${BOOT-1}"\n' > "$W/bin/getprop"
chmod +x "$W/bin/md5" "$W/bin/getprop"
export PATH=$W/bin:$PATH

export EXTNET_ROOT=$W/root
export EXTNET_IFDIR=$W/net
export APP_PROCESS=$W/app_process
export EXTNET_EWF=$W/nemap.jar
mkdir -p "$EXTNET_ROOT/data/nemesis/epp/state" "$EXTNET_IFDIR"

printf '#!/bin/sh\necho "$3 $4" >> %s/app.log\n[ "$3" = extsync ] && ! grep -qx "external-pending" "%s/root/data/nemesis/epp/state/projection_net" && { echo "pending marker missing"; exit 1; }\n[ -n "$FAKE_FAIL_NATIVE" ] && [ "$3" = native ] && { echo "native fail"; exit 1; }\n[ -n "$FAKE_FAIL" ] && { echo "boom"; exit 1; }\necho "projection network set"\nexit 0\n' "$W" "$W" > "$APP_PROCESS"
chmod +x "$APP_PROCESS"
: > "$EXTNET_EWF"

APCONF=$EXTNET_ROOT/data/nemesis/epp/external-ap
SETTINGS=$EXTNET_ROOT/data/nemesis/epp/settings
STATE=$EXTNET_ROOT/data/nemesis/epp/state

reset() {
    rm -rf "$STATE" "$EXTNET_IFDIR"/* "$W/app.log"
    mkdir -p "$STATE" "$EXTNET_IFDIR"
    printf 'connection=tether\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF"
    echo 'projection_net=0' > "$SETTINGS"
}

run() { $SH "$ROOT/svc/extnet.sh" once; }
check() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; fail=1; fi; }
fail=0

reset
mkdir "$EXTNET_IFDIR/tether"
run
check "Auto: external tether is synced" 'grep -q "^extsync " "$W/app.log"'
check "Auto: the state file has the hotspot credentials" 'grep -qx "ssid=MyHotspot" "$STATE/ext-ap.conf" && grep -qx "psk=12345678" "$STATE/ext-ap.conf"'
check "Auto: the status line names the interface" 'grep -q "^external tether MyHotspot$" "$STATE/projection_net"'
run
check "Auto: an unchanged config is not synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'

# Status follows the committed credentials, even before the service notices a rotation.
printf 'connection=tether\nhotspot=MyHotspot\npassword=87654321\n' > "$APCONF"
check "Auto: changed password is waiting for sync" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|Auto: external adapter waiting for sync"'
echo 'projection_net=2' > "$SETTINGS"
check "External: changed password is waiting for sync" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
run
check "External: rotated password was committed" 'grep -qx "psk=87654321" "$STATE/ext-ap.conf" && $SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|External adapter active: tether"'

# An interrupted first sync leaves a pending marker and no committed cache.
reset
mkdir "$EXTNET_IFDIR/tether"
echo "external-pending" > "$STATE/projection_net"
echo 1 > "$STATE/ext-applied"
check "Auto: interrupted sync is still pending" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|Auto: external adapter waiting for sync"'
echo 'projection_net=2' > "$SETTINGS"
check "External: interrupted sync is still pending" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
run
check "External: the next check completes an interrupted sync" 'grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ -f "$STATE/softap.md5" ]'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
run
check "Auto: the built-in module wins when wlan0 exists" '[ ! -e "$W/app.log" ]'
# the check every 10 s on such a car, with nothing cached: no rm (nor any other program)
mkdir -p "$W/rmlog"
printf '#!/bin/sh\necho "$*" >> %s/rm.log\nexec %s "$@"\n' "$W" "$(/bin/sh -c 'command -v rm')" > "$W/rmlog/rm"
printf '#!/bin/sh\necho "$*" >> %s/mkdir.log\nexec %s "$@"\n' "$W" "$(/bin/sh -c 'command -v mkdir')" > "$W/rmlog/mkdir"
chmod +x "$W/rmlog/rm" "$W/rmlog/mkdir"
PATH=$W/rmlog:$PATH run
check "Auto, built-in module, nothing cached: no rm or mkdir" '[ ! -e "$W/rm.log" ] && [ ! -e "$W/mkdir.log" ]'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=1' > "$SETTINGS"
echo "external tether old" > "$STATE/projection_net"
run
check "Built-in: the native credentials are restored" 'grep -q "^native $" "$W/app.log"'
run
check "Built-in: the restore runs once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/tether"
echo 'projection_net=1' > "$SETTINGS"
echo "external tether old" > "$STATE/projection_net"
run
check "Built-in without wlan0: no external sync" '! grep -q "^extsync " "$W/app.log"'
check "Built-in without wlan0: the external marker is removed" '[ ! -e "$STATE/projection_net" ]'
check "Built-in without wlan0: native credentials are restored" 'grep -q "^native $" "$W/app.log"'
run
check "Built-in without wlan0: the restore runs once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=2' > "$SETTINGS"
echo "external tether old" > "$STATE/projection_net"
echo "ssid=old" > "$STATE/ext-ap.conf"
echo "oldhash" > "$STATE/softap.md5"
echo "temporary" > "$STATE/ext-ap.conf.tmp"
run
check "External selected, no tether: no sync or native restore" '[ ! -e "$W/app.log" ]'
check "External selected, no tether: adapter failure is retained" '[ "$(cat "$STATE/projection_net")" = "external-unavailable adapter" ]'
check "External selected, no tether: stale cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
inode=$(stat -c %i "$STATE/projection_net")
PATH=$W/rmlog:$PATH run
check "External repeated failure does not rewrite an unchanged marker" '[ "$(stat -c %i "$STATE/projection_net")" = "$inode" ]'
check "External repeated failure spawns no rm or mkdir" '[ ! -e "$W/rm.log" ] && [ ! -e "$W/mkdir.log" ]'
check "status: External adapter failure says settings were left unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External adapter unavailable; settings were left unchanged. The adapter package may need an update"'
mkdir "$EXTNET_IFDIR/tether"
run
check "External recovery replaces the failure marker and syncs" 'grep -q "^extsync " "$W/app.log" && grep -qx "external tether MyHotspot" "$STATE/projection_net" && ! grep -q "^native" "$W/app.log"'

reset
mkdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=2' > "$SETTINGS"
run
check "External adapter failure without a prior marker creates one and never calls native" '[ "$(cat "$STATE/projection_net")" = "external-unavailable adapter" ] && [ ! -e "$W/app.log" ]'
echo 'projection_net=1' > "$SETTINGS"
run
check "Built-in clears External failure and restores native once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ] && [ -z "$(ls "$STATE")" ]'
run
check "Built-in after External failure does not restore native again" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'
echo 'projection_net=2' > "$SETTINGS"
run
: > "$W/app.log"
echo 'projection_net=0' > "$SETTINGS"
run
check "Auto with wlan0 clears External failure and restores native once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ] && [ -z "$(ls "$STATE")" ]'
run
check "Auto after External failure does not restore native again" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/tether"
echo 'projection_net=2' > "$SETTINGS"
run
check "External selected: sync even with wlan0 absent" 'grep -q "^extsync " "$W/app.log"'

# built-in Wi-Fi and a USB adapter both there (a car with wlan0, a stick for the external hotspot): the switch decides
reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=2' > "$SETTINGS"
run
check "Built-in and adapter, External selected: the adapter is synced" 'grep -q "^extsync " "$W/app.log" && grep -q "^external tether MyHotspot$" "$STATE/projection_net"'
check "status: External active reports only the marker interface" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|External adapter active: tether"'
check "status: External active omits the SSID" '! $SH "$ROOT/bin/extnet-status.sh" | grep -q "MyHotspot"'
# a valid cache repairs a missing or wrong marker without rerunning extsync
rm "$STATE/projection_net"
run
check "External valid cache recreates a missing marker without syncing" 'grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
echo "external-unavailable sync" > "$STATE/projection_net"
run
check "External valid cache replaces a failure marker without syncing" 'grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
echo "external other9 Wrong_SSID" > "$STATE/projection_net"
run
check "External valid cache repairs a garbage marker without syncing" 'grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
run
check "Built-in and adapter, External selected: not synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'
echo 'projection_net=0' > "$SETTINGS"
run
check "Built-in and adapter, back to Auto: built-in credentials back, cache gone" 'grep -q "^native $" "$W/app.log" && [ -z "$(ls "$STATE")" ]'
run
check "Built-in and adapter, Auto: nothing more" '[ "$(grep -c . "$W/app.log")" = 2 ]'
echo 'projection_net=2' > "$SETTINGS"
run
check "Built-in and adapter, External again: synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'

reset
mkdir "$EXTNET_IFDIR/tether"
FAKE_FAIL=1 run || true
check "NemAp failure: the state file is not kept" '[ ! -e "$STATE/ext-ap.conf" ]'
check "NemAp failure: the retry marker is kept" '[ "$(cat "$STATE/projection_net")" = "external-unavailable sync" ]'
check "NemAp failure in Auto: no native restore to undo and redo every check" '! grep -q "^native" "$W/app.log"'
check "status: Auto sync failure is shown" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Auto: external synchronization failed; retrying"'
FAKE_FAIL= run
check "NemAp recovers on the next run" 'grep -q "^extsync " "$W/app.log" && [ -e "$STATE/ext-ap.conf" ]'

for kind in missing noconn emptyconn badslash badtether1 badtether2 nohot short ewf; do
    reset
    mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
    echo 'projection_net=2' > "$SETTINGS"
    echo "external tether old" > "$STATE/projection_net"
    echo "ssid=old" > "$STATE/ext-ap.conf"
    echo "oldhash" > "$STATE/softap.md5"
    case $kind in
        missing) rm "$APCONF" ;;
        noconn) printf 'hotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        emptyconn) printf 'connection=\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        badslash) printf 'connection=bad/name\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        badtether1) printf 'connection=tether/1\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        badtether2) printf 'connection=tether2\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        nohot) printf 'connection=tether\npassword=12345678\n' > "$APCONF" ;;
        short) printf 'connection=tether\nhotspot=MyHotspot\npassword=short\n' > "$APCONF" ;;
        ewf) mv "$EXTNET_EWF" "$W/nemap.off" ;;
    esac
    run
    [ "$kind" = ewf ] && mv "$W/nemap.off" "$EXTNET_EWF"
    check "External $kind config failure: marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable config" ] && [ ! -e "$W/app.log" ]'
    check "External $kind config failure: cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/softap.md5" ]'
    [ "$kind" = badtether2 ] && check "status: External non-tether connection is a config failure" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External hotspot configuration invalid; settings were left unchanged"'
done
check "status: External config failure has a fixed message" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External hotspot configuration invalid; settings were left unchanged"'

# no adapter package (no external-ap): nothing new happens, whatever the car has
reset
rm "$APCONF"
mkdir "$EXTNET_IFDIR/tether"
check "no adapter package, a tether interface of the car's own: silent, nothing done" '[ -z "$(run)" ] && [ ! -e "$W/app.log" ] && [ -z "$(ls "$STATE")" ]'
nowifi="warn Projection Network|Auto: no Wi-Fi interface found. With a USB adapter, its package may need an update"
check "status: no adapter package, a tether interface of the car's own" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "$nowifi"'
mkdir "$EXTNET_IFDIR/wlan0"
echo "external-unavailable adapter" > "$STATE/projection_net"
FAKE_FAIL_NATIVE=1 run
FAKE_FAIL_NATIVE=1 run
check "External never applied, restore failing: one try, no marker left to stop EWF's sync" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ] && [ -z "$(ls "$STATE")" ]'

# the adapter's credentials are in, then the adapter and its package's file go: the restore is retried until it works
for old in no yes; do
    reset
    mkdir "$EXTNET_IFDIR/tether"
    echo 'projection_net=2' > "$SETTINGS"
    run
    [ $old = yes ] && rm "$STATE/ext-applied" # state written before 1.0.24
    rmdir "$EXTNET_IFDIR/tether"
    rm "$APCONF"
    run
    echo 'projection_net=1' > "$SETTINGS"
    FAKE_FAIL_NATIVE=1 run
    check "adapter gone, Built-in picked, restore failing (old state: $old): kept for a retry" '[ "$(cat "$STATE/projection_net")" = "external-unavailable restore" ]'
    check "status: adapter gone, restore failing (old state: $old)" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Built-in: restoring its network failed; retrying"'
    run
    check "adapter gone, Built-in picked (old state: $old): restored on the next check" '[ "$(grep -c "^native $" "$W/app.log")" = 2 ] && [ -z "$(ls "$STATE")" ]'
done

# startup on a car with both: tether can be there before wlan0
reset
mkdir "$EXTNET_IFDIR/tether"
BOOT= run
check "Auto before Android is up: nothing decided" '[ ! -e "$W/app.log" ] && [ -z "$(ls "$STATE")" ]'
mkdir "$EXTNET_IFDIR/wlan0"
run
check "Auto, wlan0 there by the time Android is up: the adapter was never applied" '[ ! -e "$W/app.log" ] && [ -z "$(ls "$STATE")" ]'

for kind in badtether2 nohot short ewf; do
    reset
    mkdir "$EXTNET_IFDIR/tether"
    case $kind in
        badtether2) printf 'connection=tether2\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
        nohot) printf 'connection=tether\npassword=12345678\n' > "$APCONF" ;;
        short) printf 'connection=tether\nhotspot=MyHotspot\npassword=short\n' > "$APCONF" ;;
        ewf) mv "$EXTNET_EWF" "$W/nemap.off" ;;
    esac
    run
    check "Auto $kind config failure: no sync, no marker, no native" '[ ! -e "$W/app.log" ] && [ ! -e "$STATE/projection_net" ]'
    check "status: Auto $kind config failure" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Auto: external adapter configuration invalid"'
    [ "$kind" = ewf ] && mv "$W/nemap.off" "$EXTNET_EWF"
done
rmdir "$EXTNET_IFDIR/tether"
check "status: Auto invalid config without tether is no Wi-Fi" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "$nowifi"'

for kind in missing badtether2; do
    reset
    mkdir "$EXTNET_IFDIR/tether"
    run
    case $kind in
        missing) rm "$APCONF" ;;
        badtether2) printf 'connection=tether2\nhotspot=MyHotspot\npassword=12345678\n' > "$APCONF" ;;
    esac
    run
    check "Auto no wlan0, $kind after sync: stale state cleared, native once, no resync" \
        '[ ! -e "$STATE/projection_net" ] && [ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/softap.md5" ] && [ "$(grep -c "^native $" "$W/app.log")" = 1 ] && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'
    want="bad Projection Network|Auto: external adapter configuration invalid"
    [ "$kind" = missing ] && want=$nowifi
    check "status: Auto no wlan0, $kind after sync" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "$want"'
    run
    check "Auto no wlan0, $kind after sync: later runs do not restore or sync again" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ] && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'
done

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=2' > "$SETTINGS"
FAKE_FAIL=1 run || true
check "External sync failure: marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable sync" ] && grep -q "^extsync " "$W/app.log" && ! grep -q "^native" "$W/app.log"'
check "External sync failure: cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
check "status: External sync failure is retrying without an unchanged claim" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External synchronization failed; retrying"'
FAKE_FAIL= run
check "External sync recovery: normal marker and fresh sync" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ] && grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ -e "$STATE/ext-ap.conf" ]'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=2' > "$SETTINGS"
mkdir "$STATE/ext-ap.conf.tmp"
run
rmdir "$STATE/ext-ap.conf.tmp"
check "External local state failure: sync marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable sync" ] && [ ! -e "$W/app.log" ]'
run
check "External local state recovery: normal marker" 'grep -qx "external tether MyHotspot" "$STATE/projection_net" && [ -e "$STATE/ext-ap.conf" ]'

mkdir "$W/failmv"
printf '#!/bin/sh\nexit 1\n' > "$W/failmv/mv"
chmod +x "$W/failmv/mv"
for mode in 2 0; do
    reset
    mkdir "$EXTNET_IFDIR/tether"
    echo "projection_net=$mode" > "$SETTINGS"
    run
    echo "garbage marker" > "$STATE/projection_net"
    out=$(PATH=$W/failmv:$PATH run)
    check "mode $mode cache-hit marker write failure is logged without sync" 'echo "$out" | grep -q "cannot write projection network marker" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'
    if [ "$mode" = 2 ]; then
        check "External cache-hit marker write failure never calls native" '! grep -q "^native" "$W/app.log"'
        check "External cache-hit marker write failure clears cached state" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
    else
        check "Auto cache-hit marker write failure restores native once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'
        check "Auto cache-hit marker write failure clears external state" '[ ! -e "$STATE/projection_net" ] && [ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/softap.md5" ]'
    fi
done
rm -rf "$W/failmv"

reset
mkdir "$EXTNET_IFDIR/tether"
run
mkdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=1' > "$SETTINGS"
run
check "Built-in: the external cache is removed" '[ ! -e "$STATE/ext-ap.conf" ]'
rmdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=2' > "$SETTINGS"
run
check "External after built-in: the sync runs again" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'

reset
mkdir "$EXTNET_IFDIR/tether"
run
mkdir -p "$EXTNET_ROOT/data/misc/wifi"
echo "softap changed" > "$EXTNET_ROOT/data/misc/wifi/softap.conf"
run
check "A changed softap.conf triggers a sync" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'
run
check "An unchanged softap.conf is not synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'

mkdir -p "$W/chlog"
printf '#!/bin/sh\necho "$*" >> %s/chmod.log\nexec %s "$@"\n' "$W" "$(/bin/sh -c 'command -v chmod')" > "$W/chlog/chmod"
chmod +x "$W/chlog/chmod"
reset
mkdir "$EXTNET_IFDIR/tether"
echo 'projection_net=2' > "$SETTINGS"
: > "$W/chmod.log"
PATH=$W/chlog:$PATH run
PATH=${PATH#"$W/chlog:"}
check "External sync enforces the external-ap config mode" 'grep -qx "600 $APCONF" "$W/chmod.log"'
: > "$W/chmod.log"
PATH=$W/chlog:$PATH run
PATH=${PATH#"$W/chlog:"}
check "nothing changed: no chmod, which would write to storage every 10 s" '[ ! -s "$W/chmod.log" ]'
reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=0' > "$SETTINGS"
: > "$W/chmod.log"
PATH=$W/chlog:$PATH run
PATH=${PATH#"$W/chlog:"}
check "Auto with wlan0 never calls chmod" '[ ! -s "$W/chmod.log" ]'

# EWF jar discovery: without EXTNET_EWF the packaged path is found
reset
mkdir "$EXTNET_IFDIR/tether"
mkdir -p "$EXTNET_ROOT/data/nemesis/apps/wireless.projection/bin"
: > "$EXTNET_ROOT/data/nemesis/apps/wireless.projection/bin/nemap.jar"
EXTNET_EWF= run
check "EWF jar discovered at the packaged path" 'grep -q "^extsync " "$W/app.log" && grep -qx "external tether MyHotspot" "$STATE/projection_net"'

# a failed native restore keeps the state and a retry marker, then clears it once the restore succeeds
reset
mkdir "$EXTNET_IFDIR/tether"
run
mkdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=1' > "$SETTINGS"
FAKE_FAIL_NATIVE=1 run
check "native restore failure keeps the state and a retry marker" '[ "$(cat "$STATE/projection_net")" = "external-unavailable restore" ] && [ -e "$STATE/ext-ap.conf" ]'
check "status: Built-in shows the failed restore" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Built-in: restoring its network failed; retrying"'
echo 'projection_net=0' > "$SETTINGS"
check "status: Auto built-in shows the failed restore" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Auto: restoring the built-in network failed; retrying"'
rmdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
check "status: Auto reports failed restore even after both interfaces are gone" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|Auto: restoring the built-in network failed; retrying"'
mv "$EXTNET_EWF" "$W/nemap.off"
EXTNET_EWF=$W/none run
check "no EWF jar: the state is kept, not taken for restored" '[ -e "$STATE/ext-ap.conf" ]'
mv "$W/nemap.off" "$EXTNET_EWF"
FAKE_FAIL_NATIVE= run
check "native restore retries and clears the state" 'grep -q "^native $" "$W/app.log" && [ -z "$(ls "$STATE")" ]'

EPP=$W/epp
EPP_ROOT=$EPP $SH "$ROOT/scripts/post.sh"
check "post.sh registers the projection_net switch" 'grep -qx "choices=Auto|Built-in|External adapter" "$EPP/switches/projection_net" && grep -qx "package=projection.carplay-aa" "$EPP/switches/projection_net"'
STOPS="choices=50%|60%|70%|80%|90%|100%|110%|120%|130%|140%|150%"
check "post.sh registers both scale switches" 'grep -qx "$STOPS" "$EPP/switches/carplay_scale" && grep -qx "ui=scale" "$EPP/switches/carplay_scale" && grep -qx "role=apple" "$EPP/switches/carplay_scale" && grep -qx "default=5" "$EPP/switches/carplay_scale" && grep -qx "$STOPS" "$EPP/switches/aa_scale" && grep -qx "default=5" "$EPP/switches/aa_scale" && grep -qx "role=android" "$EPP/switches/aa_scale"'
check "post.sh, nothing saved: the settings file holds only the stops marker" '[ "$(cat "$EPP/settings")" = "scale_stops=11" ]'
# saved under the seven stops (70%..130%), last line without a newline, as an update from 1.0.24 finds it
printf 'logging=0\nprojection_net=2\ncarplay_scale=3\naa_scale=6\nscale_mode=0\nscale_global=0\ntbt=1' > "$EPP/settings"
EPP_ROOT=$EPP $SH "$ROOT/scripts/post.sh"
MOVED="logging=0
projection_net=2
carplay_scale=5
aa_scale=8
scale_mode=0
scale_global=2
tbt=1
scale_stops=11"
check "post.sh moves saved 70%..130% indexes up two and leaves the other lines" '[ "$(cat "$EPP/settings")" = "$MOVED" ]'
inode=$(stat -c %i "$EPP/settings")
EPP_ROOT=$EPP $SH "$ROOT/scripts/post.sh"
check "post.sh run again moves nothing and does not rewrite the file" '[ "$(cat "$EPP/settings")" = "$MOVED" ] && [ "$(stat -c %i "$EPP/settings")" = "$inode" ] && [ ! -e "$EPP/settings.new" ]'
mkdir -p "$EPP/state" "$EXTNET_IFDIR/wlan0"
echo "external tether old" > "$EPP/state/projection_net"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
echo "oldhash" > "$EPP/state/softap.md5"
: > "$W/app.log"
EPP_ROOT=$EPP $SH "$ROOT/scripts/preun.sh"
EPP_ROOT=$EPP $SH "$ROOT/scripts/postun.sh"
check "uninstall removes the switches and state" '[ ! -e "$EPP/switches/projection_net" ] && [ ! -e "$EPP/switches/carplay_scale" ] && [ ! -e "$EPP/switches/aa_scale" ] && [ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/ext-ap.conf" ] && [ ! -e "$EPP/state/softap.md5" ]'
check "preun.sh restores the native credentials" 'grep -q "^native $" "$W/app.log"'
echo "external-unavailable sync" > "$EPP/state/projection_net"
echo "temporary" > "$EPP/state/projection_net.tmp"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
: > "$W/app.log"
EPP_ROOT=$EPP $SH "$ROOT/scripts/preun.sh"
check "preun.sh removes an External failure marker and its temporary file" '[ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/projection_net.tmp" ] && [ ! -e "$EPP/state/ext-ap.conf" ]'
check "preun.sh restores native after an External failure" 'grep -q "^native $" "$W/app.log"'
rm -rf "$EXTNET_IFDIR"/*
mkdir "$EXTNET_IFDIR/tether"
echo "external tether old" > "$EPP/state/projection_net"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
echo "oldhash" > "$EPP/state/softap.md5"
: > "$W/app.log"
EPP_ROOT=$EPP $SH "$ROOT/scripts/preun.sh"
check "preun.sh without wlan0 removes state and restores native" '[ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/ext-ap.conf" ] && [ ! -e "$EPP/state/softap.md5" ] && grep -q "^native $" "$W/app.log"'
: > "$W/app.log"
EPP_ROOT=$EPP $SH "$ROOT/scripts/preun.sh"
check "preun.sh, no wlan0 and external never used: the credentials are not touched" '[ ! -s "$W/app.log" ]'
echo "external tether old" > "$EPP/state/projection_net"
mkdir "$W/nosleep"
printf '#!/bin/sh\nexit 0\n' > "$W/nosleep/sleep"
chmod +x "$W/nosleep/sleep"
preun() { EPP_ROOT=$EPP $SH "$ROOT/scripts/preun.sh"; }
rc=0
out=$(PATH=$W/nosleep:$PATH FAKE_FAIL_NATIVE=1 preun 2>&1) || rc=$?
check "preun.sh blocks removal after three failed restore attempts" '[ "$rc" = 1 ] && [ "$(grep -c "^native $" "$W/app.log")" = 3 ] && echo "$out" | grep -q "could not restore"'
check "preun.sh preserves recovery evidence on failure" 'grep -qx "external-unavailable restore" "$EPP/state/projection_net" && [ -f "$EPP/state/ext-applied" ]'
: > "$W/app.log"
rc=0
out=$(EXTNET_EWF=$W/missing preun 2>&1) || rc=$?
check "preun.sh blocks removal when the helper is missing" '[ "$rc" = 1 ] && [ ! -s "$W/app.log" ] && echo "$out" | grep -q "could not restore"'
check "preun.sh preserves recovery evidence when the helper is missing" 'grep -qx "external-unavailable restore" "$EPP/state/projection_net" && [ -f "$EPP/state/ext-applied" ]'
preun
check "preun.sh clears recovery state after a successful retry" 'grep -q "^native $" "$W/app.log" && [ -z "$(ls "$EPP/state")" ]'

rm -rf "$EXTNET_IFDIR"/*
mkdir -p "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/tether"
echo 'projection_net=0' > "$SETTINGS"
check "status: Auto built-in is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Auto: built-in"'
rmdir "$EXTNET_IFDIR/wlan0"
check "status: Auto external before a sync is waiting" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|Auto: external adapter waiting for sync"'
rmdir "$EXTNET_IFDIR/tether"
check "status: Auto without Wi-Fi" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "$nowifi"'
# a completed external sync makes Auto report active again
reset
mkdir "$EXTNET_IFDIR/tether"
run
check "status: Auto external after a sync is active" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Auto: external adapter (tether)"'
echo 'projection_net=1' > "$SETTINGS"
check "status: Built-in is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Built-in"'
echo 'projection_net=1' > "$SETTINGS"
echo 'projection_net=2' >> "$SETTINGS"
rm -f "$STATE/projection_net"
check "status: External missing marker is waiting" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
mkdir "$STATE/projection_net"
check "status: External unreadable marker is waiting" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
rmdir "$STATE/projection_net"
mkdir -p "$EXTNET_IFDIR/tether"
echo "external tether MyHotspot" > "$STATE/projection_net"
check "status: the last projection_net line wins and External is active" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|External adapter active: tether"'
rmdir "$EXTNET_IFDIR/tether"
check "status: an active marker with no interface is failed without exposing the SSID" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External adapter failed: tether is absent; settings were left unchanged"'

# Commands the unit lacks are caught by projection-tools' ci/pkgcheck.py (every head-unit script, in CI).

[ $fail = 0 ] && echo "extnet_test: PASS" || { echo "extnet_test: FAIL"; exit 1; }
