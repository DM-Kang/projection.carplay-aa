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
AP_FILE=$R/data/nemesis/epp/external-ap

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

unquote() { # U = the value without one pair of surrounding quotes
    local v=$1
    case $v in
        \"*\") v=${v#\"}; v=${v%\"} ;;
        \'*\') v=${v#\'}; v=${v%\'} ;;
    esac
    U=$v
}

booted() { # Android is up, asked until it is: NEMESIS clears the property for a moment around every pm install
    [ -n "$BOOTED" ] && return 0
    [ "$(getprop sys.boot_completed)" = 1 ] || return 1
    BOOTED=1
}

iface() { # m: I = the external interface when the selected mode uses one; 2 = invalid connection, 3 = too early to say
    I=
    [ "$1" = 1 ] && return 1
    # Auto: the built-in module wins when it is there; the EPP switch overrides it
    [ "$1" != 2 ] && [ -d "$IFD/wlan0" ] && return 1
    if [ -f "$AP_FILE" ]; then
        # at startup tether can be there before the built-in module's wlan0
        [ "$1" = 2 ] || booted || return 3
        kv connection "$AP_FILE"
        unquote "$V"
        [ "$U" = tether ] || return 2
    elif [ "$1" != 2 ]; then
        return 1 # Auto without an adapter package: a tether interface is then the car's own
    fi
    [ -d "$IFD/tether" ] || return 1
    I=tether
    return 0
}

restore_native() { # put the built-in AP's credentials back after external projection ends
    [ -f "$EWF" ] || return 1 # not restored: leave_external keeps the state for a later check
    CLASSPATH=$EWF "$APP" /system/bin NemAp native >/dev/null 2>&1
}

leave_external() { # drop the cache, then let the native path take over; retried while an adapter's credentials may be in
    # nothing cached, as on every check of a car using its built-in Wi-Fi: no rm (nor any other program)
    [ -e "$ST/projection_net" ] || [ -e "$ST/ext-ap.conf" ] || [ -e "$ST/softap.md5" ] || [ -e "$ST/ext-applied" ] || return 0
    # never applied (External picked without an adapter): one try, as a marker left here stops EWF's own sync
    if restore_native || { [ ! -e "$ST/ext-applied" ] && [ ! -e "$ST/ext-ap.conf" ]; }; then
        rm -f "$ST/projection_net" "$ST/projection_net.tmp" "$ST/ext-ap.conf" "$ST/ext-ap.conf.tmp" "$ST/softap.md5" "$ST/ext-applied"
    else
        # A restore can fail partway. Force a fresh sync if external mode is selected again.
        rm -f "$ST/softap.md5"
        write_marker "external-unavailable restore"
    fi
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
    keep_failed "$1"
}

keep_failed() { # leave the credentials alone and say why; the next check tries again
    if [ -e "$ST/ext-ap.conf" ] || [ -e "$ST/ext-ap.conf.tmp" ] || \
            [ -e "$ST/softap.md5" ] || [ -e "$ST/projection_net.tmp" ]; then
        # the cache goes, what it put in stays (a cache from before 1.0.24 has no ext-applied yet)
        [ -e "$ST/ext-ap.conf" ] && putline 1 > "$ST/ext-applied"
        rm -f "$ST/ext-ap.conf" "$ST/ext-ap.conf.tmp" "$ST/softap.md5" "$ST/projection_net.tmp"
    fi
    if [ ! -d "$ST" ]; then
        mkdir -p "$ST" || { say1 "cannot write projection network state"; return 0; }
    fi
    write_marker "external-unavailable $1"
}

once() {
    local i f ssid psk cur new out hash rc
    mode
    iface "$M"; rc=$?
    [ "$rc" = 3 ] && return 0
    if [ "$rc" = 2 ]; then
        external_failed config; say1 "invalid external hotspot config"; return 0
    elif [ "$rc" != 0 ]; then
        external_failed adapter; return 0
    fi
    i=$I
    f=$AP_FILE
    [ -f "$f" ] || { external_failed config; say1 "no external hotspot config"; return 0; }
    [ -f "$EWF" ] || { external_failed config; say1 "no EWF nemap.jar"; return 0; }
    kv hotspot "$f"
    unquote "$V"
    ssid=$U
    kv password "$f"
    unquote "$V"
    psk=$U
    if [ -z "$ssid" ] || [ ${#psk} -lt 8 ]; then
        external_failed config
        say1 "external hotspot is not WPA2: ssid=${ssid:-<empty>}"
        return 0
    fi
    new="ssid=$ssid
psk=$psk"
    cur=$(cat "$ST/ext-ap.conf" 2>/dev/null)
    hash=$(sum "$SOFTAP")
    if [ "$cur" = "$new" ] && [ -f "$ST/softap.md5" ] && [ "$(cat "$ST/softap.md5" 2>/dev/null)" = "$hash" ]; then
        write_marker "external $i $ssid" || external_failed sync
        return 0
    fi
    chmod 600 "$f" || { external_failed config; say1 "cannot protect the external hotspot config"; return 0; }
    mkdir -p "$ST" || { external_failed sync; return 0; }
    umask 077
    putline "$new" > "$ST/ext-ap.conf.tmp" || {
        external_failed sync; say1 "cannot write external hotspot cache"; return 0; }
    # EWF pauses apsync for any external* marker. Publish readiness only after committing the sync.
    # ext-applied stays until a restore has worked, even if the helper was interrupted.
    putline 1 > "$ST/ext-applied" && write_marker "external-pending" || {
        rm -f "$ST/ext-ap.conf.tmp"; external_failed sync; return 0; }
    if out=$(CLASSPATH=$EWF "$APP" /system/bin NemAp extsync "$ST/ext-ap.conf.tmp" 2>&1) \
            && mv "$ST/ext-ap.conf.tmp" "$ST/ext-ap.conf" \
            && sum "$SOFTAP" > "$ST/softap.md5" \
            && write_marker "external $i $ssid"; then
        [ -n "$out" ] && say1 "$out"
    else
        # in Auto too: a restore here would undo and redo the network every 10 s, and hide the failure from the status
        keep_failed sync
        say1 "external sync failed: $out"
    fi
}

if [ "$1" = once ]; then once; exit 0; fi
while :; do
    once
    sleep 10
done
