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
chmod +x "$W/bin/md5"
export PATH=$W/bin:$PATH

export EXTNET_ROOT=$W/root
export EXTNET_IFDIR=$W/net
export APP_PROCESS=$W/app_process
export EXTNET_EWF=$W/nemap.jar
mkdir -p "$EXTNET_ROOT/data/nemesis/epp/state" \
    "$EXTNET_ROOT/data/nemesis/apps/usbwifi.hotspot/config" \
    "$EXTNET_IFDIR"

printf '#!/bin/sh\necho "$3 $4" >> %s/app.log\n[ "$3" = extsync ] && ! grep -Eq "^external [^ ]+ " "%s/root/data/nemesis/epp/state/projection_net" && { echo "active marker missing"; exit 1; }\n[ -n "$FAKE_FAIL" ] && { echo "boom"; exit 1; }\necho "projection network set"\nexit 0\n' "$W" "$W" > "$APP_PROCESS"
chmod +x "$APP_PROCESS"
: > "$EXTNET_EWF"

CONF=$EXTNET_ROOT/data/nemesis/apps/usbwifi.hotspot/config/hotspot.conf
SETTINGS=$EXTNET_ROOT/data/nemesis/epp/settings
STATE=$EXTNET_ROOT/data/nemesis/epp/state

reset() {
    rm -rf "$STATE" "$EXTNET_IFDIR"/* "$W/app.log"
    mkdir -p "$STATE" "$EXTNET_IFDIR"
    printf 'WIFI_MODE=ap\nAP_SSID=HKG_USB_Hotspot\nAP_PASS=12345678\n' > "$CONF"
    echo 'projection_net=0' > "$SETTINGS"
}

run() { $SH "$ROOT/svc/extnet.sh" once; }
check() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; fail=1; fi; }
fail=0

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
run
check "Auto: external rtwlan0 is synced" 'grep -q "^extsync " "$W/app.log"'
check "Auto: the state file has the hotspot credentials" 'grep -qx "ssid=HKG_USB_Hotspot" "$STATE/ext-ap.conf" && grep -qx "psk=12345678" "$STATE/ext-ap.conf"'
check "Auto: the status line names the interface" 'grep -q "^external rtwlan0 HKG_USB_Hotspot$" "$STATE/projection_net"'
run
check "Auto: an unchanged config is not synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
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
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=1' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
run
check "Built-in: the native credentials are restored" 'grep -q "^native $" "$W/app.log"'
run
check "Built-in: the restore runs once" '[ "$(grep -c "^native $" "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=1' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
run
check "Built-in: no external sync" '[ ! -e "$W/app.log" ]'
check "Built-in: the external marker is removed" '[ ! -e "$STATE/projection_net" ]'

reset
mkdir "$EXTNET_IFDIR/wlan0"
echo 'projection_net=2' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
echo "ssid=old" > "$STATE/ext-ap.conf"
echo "oldhash" > "$STATE/softap.md5"
echo "temporary" > "$STATE/ext-ap.conf.tmp"
run
check "External selected, no rtwlan0: no sync or native restore" '[ ! -e "$W/app.log" ]'
check "External selected, no rtwlan0: adapter failure is retained" '[ "$(cat "$STATE/projection_net")" = "external-unavailable adapter" ]'
check "External selected, no rtwlan0: stale cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
inode=$(stat -c %i "$STATE/projection_net")
PATH=$W/rmlog:$PATH run
check "External repeated failure does not rewrite an unchanged marker" '[ "$(stat -c %i "$STATE/projection_net")" = "$inode" ]'
check "External repeated failure spawns no rm or mkdir" '[ ! -e "$W/rm.log" ] && [ ! -e "$W/mkdir.log" ]'
check "status: External adapter failure says settings were left unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External adapter unavailable; settings were left unchanged"'
mkdir "$EXTNET_IFDIR/rtwlan0"
run
check "External recovery replaces the failure marker and syncs" 'grep -q "^extsync " "$W/app.log" && grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && ! grep -q "^native" "$W/app.log"'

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
mkdir "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=2' > "$SETTINGS"
run
check "External selected: sync even with wlan0 absent" 'grep -q "^extsync " "$W/app.log"'

# built-in Wi-Fi and a USB adapter both there (a car with wlan0, a stick for the external hotspot): the switch decides
reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=2' > "$SETTINGS"
run
check "Built-in and adapter, External selected: the adapter is synced" 'grep -q "^extsync " "$W/app.log" && grep -q "^external rtwlan0 HKG_USB_Hotspot$" "$STATE/projection_net"'
check "status: External active reports only the marker interface" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|External adapter active: rtwlan0"'
check "status: External active omits the SSID" '! $SH "$ROOT/bin/extnet-status.sh" | grep -q "HKG_USB_Hotspot"'
# a valid cache repairs a missing or wrong marker without rerunning extsync
rm "$STATE/projection_net"
run
check "External valid cache recreates a missing marker without syncing" 'grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
echo "external-unavailable sync" > "$STATE/projection_net"
run
check "External valid cache replaces a failure marker without syncing" 'grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
echo "external rtwlan9 Wrong_SSID" > "$STATE/projection_net"
run
check "External valid cache repairs a garbage marker without syncing" 'grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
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
mkdir "$EXTNET_IFDIR/rtwlan0"
printf 'WIFI_MODE=sta\nAP_SSID=HKG_USB_Hotspot\nAP_PASS=12345678\n' > "$CONF"
run
check "STA mode: no sync" '[ ! -e "$W/app.log" ]'

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
printf 'WIFI_MODE=ap\nAP_SSID=HKG_USB_Hotspot\nAP_PASS=short\n' > "$CONF"
out=$(run)
check "short PSK: no sync and a log line" '[ ! -e "$W/app.log" ] && echo "$out" | grep -q "not WPA2"'

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
FAKE_FAIL=1 run || true
check "NemAp failure: the state file is not kept" '[ ! -e "$STATE/ext-ap.conf" ]'
check "NemAp failure: the marker is removed" '[ ! -e "$STATE/projection_net" ]'
FAKE_FAIL= run
check "NemAp recovers on the next run" 'grep -q "^extsync " "$W/app.log" && [ -e "$STATE/ext-ap.conf" ]'

for kind in missing sta psk ewf; do
    reset
    mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
    echo 'projection_net=2' > "$SETTINGS"
    echo "external rtwlan0 old" > "$STATE/projection_net"
    case $kind in
        missing) rm "$CONF" ;;
        sta) printf 'WIFI_MODE=sta\nAP_SSID=HKG_USB_Hotspot\nAP_PASS=12345678\n' > "$CONF" ;;
        psk) printf 'WIFI_MODE=ap\nAP_SSID=HKG_USB_Hotspot\nAP_PASS=short\n' > "$CONF" ;;
        ewf) mv "$EXTNET_EWF" "$W/nemap.off" ;;
    esac
    run
    [ "$kind" = ewf ] && mv "$W/nemap.off" "$EXTNET_EWF"
    check "External $kind config failure: marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable config" ] && [ ! -e "$W/app.log" ]'
    check "External $kind config failure: cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/softap.md5" ]'
done
check "status: External config failure has a fixed message" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External hotspot configuration invalid; settings were left unchanged"'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=2' > "$SETTINGS"
FAKE_FAIL=1 run || true
check "External sync failure: marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable sync" ] && grep -q "^extsync " "$W/app.log" && ! grep -q "^native" "$W/app.log"'
check "External sync failure: cache is cleared" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
check "status: External sync failure is retrying without an unchanged claim" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External synchronization failed; retrying"'
FAKE_FAIL= run
check "External sync recovery: normal marker and fresh sync" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ] && grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && [ -e "$STATE/ext-ap.conf" ]'

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=2' > "$SETTINGS"
mkdir "$STATE/ext-ap.conf.tmp"
run
rmdir "$STATE/ext-ap.conf.tmp"
check "External local state failure: sync marker and no native restore" '[ "$(cat "$STATE/projection_net")" = "external-unavailable sync" ] && [ ! -e "$W/app.log" ]'
run
check "External local state recovery: normal marker" 'grep -qx "external rtwlan0 HKG_USB_Hotspot" "$STATE/projection_net" && [ -e "$STATE/ext-ap.conf" ]'

mkdir "$W/failmv"
printf '#!/bin/sh\nexit 1\n' > "$W/failmv/mv"
chmod +x "$W/failmv/mv"
for mode in 2 0; do
    reset
    mkdir "$EXTNET_IFDIR/rtwlan0"
    echo "projection_net=$mode" > "$SETTINGS"
    run
    echo "garbage marker" > "$STATE/projection_net"
    out=$(PATH=$W/failmv:$PATH run)
    check "mode $mode cache-hit marker write failure is logged without sync or native" 'echo "$out" | grep -q "cannot write projection network marker" && [ "$(grep -c "^extsync " "$W/app.log")" = 1 ] && ! grep -q "^native" "$W/app.log"'
    if [ "$mode" = 2 ]; then
        check "External cache-hit marker write failure clears cached state" '[ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/ext-ap.conf.tmp" ] && [ ! -e "$STATE/softap.md5" ]'
    else
        check "Auto cache-hit marker write failure leaves external state" '[ ! -e "$STATE/projection_net" ] && [ ! -e "$STATE/ext-ap.conf" ] && [ ! -e "$STATE/softap.md5" ]'
    fi
done
rm -rf "$W/failmv"

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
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
mkdir "$EXTNET_IFDIR/rtwlan0"
run
mkdir -p "$EXTNET_ROOT/data/misc/wifi"
echo "softap changed" > "$EXTNET_ROOT/data/misc/wifi/softap.conf"
run
check "A changed softap.conf triggers a sync" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'
run
check "An unchanged softap.conf is not synced again" '[ "$(grep -c "^extsync " "$W/app.log")" = 2 ]'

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
echo "external rtwlan0 old" > "$EPP/state/projection_net"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
echo "oldhash" > "$EPP/state/softap.md5"
: > "$W/app.log"
EPP_ROOT=$EPP EXTNET_IFDIR=$EXTNET_IFDIR APP_PROCESS=$APP_PROCESS $SH "$ROOT/scripts/postun.sh"
check "postun.sh removes the switch and state" '[ ! -e "$EPP/switches/projection_net" ] && [ ! -e "$EPP/switches/carplay_scale" ] && [ ! -e "$EPP/switches/aa_scale" ] && [ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/ext-ap.conf" ] && [ ! -e "$EPP/state/softap.md5" ]'
check "postun.sh restores the native credentials" 'grep -q "^native $" "$W/app.log"'
echo "external-unavailable sync" > "$EPP/state/projection_net"
echo "temporary" > "$EPP/state/projection_net.tmp"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
: > "$W/app.log"
EPP_ROOT=$EPP EXTNET_IFDIR=$EXTNET_IFDIR APP_PROCESS=$APP_PROCESS $SH "$ROOT/scripts/postun.sh"
check "postun.sh removes an External failure marker and its temporary file" '[ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/projection_net.tmp" ] && [ ! -e "$EPP/state/ext-ap.conf" ]'
check "postun.sh restores native after an External failure" 'grep -q "^native $" "$W/app.log"'

rm -rf "$EXTNET_IFDIR"/*
mkdir -p "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan1"
echo 'projection_net=0' > "$SETTINGS"
check "status: Auto built-in is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Auto: built-in"'
rmdir "$EXTNET_IFDIR/wlan0"
check "status: Auto external is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Auto: external adapter (rtwlan1)"'
rmdir "$EXTNET_IFDIR/rtwlan1"
check "status: Auto without Wi-Fi is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|Auto: no Wi-Fi interface found"'
echo 'projection_net=1' > "$SETTINGS"
check "status: Built-in is unchanged" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|Built-in"'
echo 'projection_net=1' > "$SETTINGS"
echo 'projection_net=2' >> "$SETTINGS"
rm -f "$STATE/projection_net"
check "status: External missing marker is waiting" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
mkdir "$STATE/projection_net"
check "status: External unreadable marker is waiting" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "warn Projection Network|External adapter waiting for initial sync"'
rmdir "$STATE/projection_net"
mkdir -p "$EXTNET_IFDIR/rtwlan1"
echo "external rtwlan1 HKG_USB_Hotspot" > "$STATE/projection_net"
check "status: the last projection_net line wins and External is active" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "ok Projection Network|External adapter active: rtwlan1"'
rmdir "$EXTNET_IFDIR/rtwlan1"
check "status: an active marker with no interface is failed without exposing the SSID" '$SH "$ROOT/bin/extnet-status.sh" | grep -qx "bad Projection Network|External adapter failed: rtwlan1 is absent; settings were left unchanged"'

# Commands the unit lacks are caught by projection-tools' ci/pkgcheck.py (every head-unit script, in CI).

[ $fail = 0 ] && echo "extnet_test: PASS" || { echo "extnet_test: FAIL"; exit 1; }
