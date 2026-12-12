#!/bin/bash
# Host only: svc/extnet.sh against a fake external hotspot and app_process.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
SH=${EXTNET_SH:-bash}
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT

export EXTNET_ROOT=$W/root
export EXTNET_IFDIR=$W/net
export APP_PROCESS=$W/app_process
export EXTNET_EWF=$W/nemap.jar
mkdir -p "$EXTNET_ROOT/data/nemesis/epp/state" \
    "$EXTNET_ROOT/data/nemesis/apps/usbwifi.hotspot/config" \
    "$EXTNET_IFDIR"

printf '#!/bin/sh\necho "$3 $4" >> %s/app.log\n[ -n "$FAKE_FAIL" ] && { echo "boom"; exit 1; }\necho "projection network set"\nexit 0\n' "$W" > "$APP_PROCESS"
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

reset
mkdir "$EXTNET_IFDIR/wlan0" "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=1' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
run
check "Built-in: the native credentials are restored" 'grep -q "^sync $" "$W/app.log"'
run
check "Built-in: the restore runs once" '[ "$(grep -c "^sync $" "$W/app.log")" = 1 ]'

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=1' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
run
check "Built-in: no external sync" '[ ! -e "$W/app.log" ]'
check "Built-in: the external marker is removed" '[ ! -e "$STATE/projection_net" ]'

reset
echo 'projection_net=2' > "$SETTINGS"
echo "external rtwlan0 old" > "$STATE/projection_net"
run
check "External selected, no rtwlan0: no sync" '[ ! -e "$W/app.log" ]'
check "External selected, no rtwlan0: the old marker is removed" '[ ! -e "$STATE/projection_net" ]'

reset
mkdir "$EXTNET_IFDIR/rtwlan0"
echo 'projection_net=2' > "$SETTINGS"
run
check "External selected: sync even with wlan0 absent" 'grep -q "^extsync " "$W/app.log"'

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
FAKE_FAIL= run
check "NemAp recovers on the next run" 'grep -q "^extsync " "$W/app.log" && [ -e "$STATE/ext-ap.conf" ]'

EPP=$W/epp
EPP_ROOT=$EPP $SH "$ROOT/scripts/post.sh"
check "post.sh registers the projection_net switch" 'grep -qx "choices=Auto|Built-in|External adapter" "$EPP/switches/projection_net" && grep -qx "package=projection.carplay-aa" "$EPP/switches/projection_net"'
mkdir -p "$EPP/state" "$EXTNET_IFDIR/wlan0"
echo "external rtwlan0 old" > "$EPP/state/projection_net"
echo "ssid=old" > "$EPP/state/ext-ap.conf"
: > "$W/app.log"
EPP_ROOT=$EPP EXTNET_IFDIR=$EXTNET_IFDIR APP_PROCESS=$APP_PROCESS $SH "$ROOT/scripts/postun.sh"
check "postun.sh removes the switch and state" '[ ! -e "$EPP/switches/projection_net" ] && [ ! -e "$EPP/state/projection_net" ] && [ ! -e "$EPP/state/ext-ap.conf" ]'
check "postun.sh restores the native credentials" 'grep -q "^sync $" "$W/app.log"'

[ $fail = 0 ] && echo "extnet_test: PASS" || { echo "extnet_test: FAIL"; exit 1; }
