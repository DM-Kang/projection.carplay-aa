#!/system/bin/sh
# Keeps the projection credentials equal to the external USB hotspot's when it is the projection AP.
# Option A: iAP2 keeps reading WifiManager; EWF's NemAp changes ConnectivitySSID/PSK and the softap entry.
# Switch projection_net: 0 Auto (built-in if wlan0 exists, else external), 1 Built-in, 2 External.
#   extnet.sh        keep (the service)
#   extnet.sh once   one check, then exit
R=${EXTNET_ROOT:-}
S=$R/data/nemesis/epp/settings
ST=$R/data/nemesis/epp/state
APP=${APP_PROCESS:-/system/bin/app_process}
EWF=${EXTNET_EWF:-}
[ -n "$EWF" ] || for f in "$R/data/nemesis/apps/wireless.projection/bin/nemap.jar" \
    "$R/data/nemesis/packages/wireless.projection/bin/nemap.jar"; do
    [ -f "$f" ] && { EWF=$f; break; }
done
IFD=${EXTNET_IFDIR:-/sys/class/net}
SOFTAP=$R/data/misc/wifi/softap.conf
CONF1=$R/data/nemesis/apps/usbwifi.hotspot/config/hotspot.conf
CONF2=$R/data/nemesis/packages/usbwifi.hotspot/config/hotspot.conf

# one line as it is: mksh's echo would turn a backslash in a PSK into an escape
putline() { print -r -- "$1"; }
say() { echo "$(date '+%m-%d %H:%M:%S') $*"; }
# the same line again (a check every 10 s) is not logged again
say1() { [ "$*" = "$LAST" ] && return 0; LAST=$*; say "$@"; }

# toolbox md5 (the host test puts one on PATH)
sum() {
    local v
    v=$(md5 "$1" 2>/dev/null) || return 0
    echo "${v%% *}"
}

# V = the last "key=" line of a file, read by the shell: the unit's toolbox has no text tools.
# These helpers set a variable rather than print: $(...) around a function costs mksh a process, every 10 s.
kv() {
    local l
    V=
    [ -f "$2" ] || return 0
    while IFS= read -r l || [ -n "$l" ]; do
        case $l in "$1="*) V=${l#"$1="} ;; esac
    done < "$2"
}

mode() { # M = the switch: 0 Auto, 1 Built-in, 2 External adapter
    kv projection_net "$S"
    case $V in 1|2) M=$V ;; *) M=0 ;; esac
}

conf() {
    if [ -f "$CONF1" ]; then echo "$CONF1"
    elif [ -f "$CONF2" ]; then echo "$CONF2"
    fi
}

unquote() {
    local v=$1
    case $v in
        \"*\") v=${v#\"}; v=${v%\"} ;;
        \'*\') v=${v#\'}; v=${v%\'} ;;
    esac
    putline "$v"
}

iface() { # m: I = the external interface when the selected mode uses one
    local i
    I=
    case $1 in
        1) return 1 ;;
        2) for i in rtwlan0 rtwlan1; do
               [ -d "$IFD/$i" ] && { I=$i; return 0; }
           done
           return 1 ;;
    esac
    # Auto: the built-in module wins when it is there; the EPP switch overrides it
    [ -d "$IFD/wlan0" ] && return 1
    for i in rtwlan0 rtwlan1; do
        [ -d "$IFD/$i" ] && { I=$i; return 0; }
    done
    return 1
}

restore_native() { # put the built-in AP's credentials back after external projection ends
    [ -d "$IFD/wlan0" ] || return 0
    [ -f "$EWF" ] || return 0
    CLASSPATH=$EWF "$APP" /system/bin NemAp native >/dev/null 2>&1
}

leave_external() { # drop the cache once, then let the native path take over
    local had=0
    # nothing cached, as on every check of a car using its built-in Wi-Fi: no rm
    [ -e "$ST/projection_net" ] || [ -e "$ST/ext-ap.conf" ] || [ -e "$ST/softap.md5" ] || return 0
    [ -e "$ST/projection_net" ] && had=1
    rm -f "$ST/projection_net" "$ST/ext-ap.conf" "$ST/softap.md5"
    [ "$had" = 1 ] && restore_native
}

write_marker() {
    local line=$1 tmp=$ST/projection_net.tmp current=
    if [ -f "$ST/projection_net" ] && [ -r "$ST/projection_net" ]; then
        IFS= read -r current < "$ST/projection_net"
    fi
    [ "$current" = "$line" ] && return 0
    umask 077
    if putline "$line" > "$tmp" && mv "$tmp" "$ST/projection_net"; then return 0; fi
    rm -f "$tmp"
    say1 "cannot write projection network marker"
    return 1
}

external_failed() { # Explicit External avoids native restore; other modes keep the native path.
    [ "$M" = 2 ] || { leave_external; return 0; }
    if [ -e "$ST/ext-ap.conf" ] || [ -e "$ST/ext-ap.conf.tmp" ] || \
            [ -e "$ST/softap.md5" ] || [ -e "$ST/projection_net.tmp" ]; then
        rm -f "$ST/ext-ap.conf" "$ST/ext-ap.conf.tmp" "$ST/softap.md5" "$ST/projection_net.tmp"
    fi
    if [ ! -d "$ST" ]; then
        mkdir -p "$ST" || { say1 "cannot write projection network state"; return 0; }
    fi
    write_marker "external-unavailable $1"
}

once() {
    local i f ssid psk cur new out hash
    mode
    iface "$M" || { external_failed adapter; return 0; }
    i=$I
    f=$(conf)
    [ -f "$f" ] || { external_failed config; say1 "no external hotspot config"; return 0; }
    [ -f "$EWF" ] || { external_failed config; say1 "no EWF nemap.jar"; return 0; }
    kv WIFI_MODE "$f"
    [ "$(unquote "$V")" = ap ] || {
        external_failed config; say1 "external hotspot is not in AP mode"; return 0; }
    kv AP_SSID "$f"
    ssid=$(unquote "$V")
    kv AP_PASS "$f"
    psk=$(unquote "$V")
    if [ -z "$ssid" ] || [ ${#psk} -lt 8 ]; then
        external_failed config
        say1 "external hotspot is not WPA2: ssid=${ssid:-<empty>}"
        return 0
    fi
    new="ssid=$ssid
psk=$psk"
    cur=$(cat "$ST/ext-ap.conf" 2>/dev/null)
    hash=$(sum "$SOFTAP")
    if [ "$cur" = "$new" ] && [ "$(cat "$ST/softap.md5" 2>/dev/null)" = "$hash" ]; then
        write_marker "external $i $ssid" || external_failed sync
        return 0
    fi
    mkdir -p "$ST" || { external_failed sync; return 0; }
    umask 077
    putline "$new" > "$ST/ext-ap.conf.tmp" || {
        external_failed sync; say1 "cannot write external hotspot cache"; return 0; }
    # Write the marker before EWF's apsync can undo the sync.
    write_marker "external $i $ssid" || {
        rm -f "$ST/ext-ap.conf.tmp"; external_failed sync; return 0; }
    if out=$(CLASSPATH=$EWF "$APP" /system/bin NemAp extsync "$ST/ext-ap.conf.tmp" 2>&1) \
            && mv "$ST/ext-ap.conf.tmp" "$ST/ext-ap.conf" \
            && sum "$SOFTAP" > "$ST/softap.md5"; then
        [ -n "$out" ] && say1 "$out"
    else
        rm -f "$ST/ext-ap.conf.tmp"
        external_failed sync
        say1 "external sync failed: $out"
    fi
}

if [ "$1" = once ]; then once; exit 0; fi
while :; do
    once
    sleep 10
done
