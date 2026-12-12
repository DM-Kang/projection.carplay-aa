#!/system/bin/sh
# Keeps the projection credentials equal to the external USB hotspot's when it is the projection AP.
# Option A: iAP2 keeps reading WifiManager; this only changes ConnectivitySSID/PSK through EWF's NemAp.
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
CONF1=$R/data/nemesis/apps/usbwifi.hotspot/config/hotspot.conf
CONF2=$R/data/nemesis/packages/usbwifi.hotspot/config/hotspot.conf

say() { echo "$(date '+%m-%d %H:%M:%S') $*"; }

mode() {
    local m
    m=$(sed -n 's/^projection_net=//p' "$S" 2>/dev/null | tail -n 1)
    case $m in 1|2) echo "$m" ;; *) echo 0 ;; esac
}

conf() {
    if [ -f "$CONF1" ]; then echo "$CONF1"
    elif [ -f "$CONF2" ]; then echo "$CONF2"
    fi
}

kv() { sed -n "s/^$1=//p" "$2" 2>/dev/null | tail -n 1; }

unquote() {
    local v=$1
    case $v in
        \"*\") v=${v#\"}; v=${v%\"} ;;
        \'*\') v=${v#\'}; v=${v%\'} ;;
    esac
    echo "$v"
}

iface() { # m: print the external interface when the selected mode uses one
    local i
    case $1 in
        1) return 1 ;;
        2) for i in rtwlan0 rtwlan1; do
               [ -d "$IFD/$i" ] && { echo "$i"; return 0; }
           done
           return 1 ;;
    esac
    # Auto: the built-in module wins when it is there; the EPP switch overrides it
    [ -d "$IFD/wlan0" ] && return 1
    for i in rtwlan0 rtwlan1; do
        [ -d "$IFD/$i" ] && { echo "$i"; return 0; }
    done
    return 1
}

restore_native() { # put the built-in AP's credentials back after external projection ends
    [ -d "$IFD/wlan0" ] || return 0
    [ -f "$EWF" ] || return 0
    CLASSPATH=$EWF "$APP" /system/bin NemAp sync >/dev/null 2>&1
}

leave_external() { # drop the marker once, then let the native path take over
    [ -e "$ST/projection_net" ] || return 0
    rm -f "$ST/projection_net"
    restore_native
}

once() {
    local m i f ssid psk cur new out
    m=$(mode)
    i=$(iface "$m") || { leave_external; return 0; }
    f=$(conf)
    [ -f "$f" ] || { leave_external; say "no external hotspot config"; return 0; }
    [ -f "$EWF" ] || { leave_external; say "no EWF nemap.jar"; return 0; }
    [ "$(unquote "$(kv WIFI_MODE "$f")")" = ap ] || { leave_external; return 0; }
    ssid=$(unquote "$(kv AP_SSID "$f")")
    psk=$(unquote "$(kv AP_PASS "$f")")
    if [ -z "$ssid" ] || [ ${#psk} -lt 8 ]; then
        leave_external
        say "external hotspot is not WPA2: ssid=${ssid:-<empty>}"
        return 0
    fi
    new="ssid=$ssid
psk=$psk"
    cur=$(cat "$ST/ext-ap.conf" 2>/dev/null)
    [ "$cur" = "$new" ] && return 0
    mkdir -p "$ST" || return 0
    umask 077
    echo "$new" > "$ST/ext-ap.conf.tmp" || return 0
    if out=$(CLASSPATH=$EWF "$APP" /system/bin NemAp extsync "$ST/ext-ap.conf.tmp" 2>&1); then
        mv "$ST/ext-ap.conf.tmp" "$ST/ext-ap.conf"
        echo "external $i $ssid" > "$ST/projection_net"
        [ -n "$out" ] && say "$out"
    else
        rm -f "$ST/ext-ap.conf.tmp"
        leave_external
        say "external sync failed: $out"
    fi
}

if [ "$1" = once ]; then once; exit 0; fi
while :; do
    once
    sleep 10
done
