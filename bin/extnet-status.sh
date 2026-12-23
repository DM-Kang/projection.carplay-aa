#!/system/bin/sh
R=${EXTNET_ROOT:-}
S=$R/data/nemesis/epp/settings
ST=$R/data/nemesis/epp/state
IFD=${EXTNET_IFDIR:-/sys/class/net}
# the last projection_net= line, read without external tools: the unit's toolbox has none
m=
[ -f "$S" ] && while IFS= read -r l || [ -n "$l" ]; do
    case $l in projection_net=*) m=${l#projection_net=} ;; esac
done < "$S"
c=
h=
p=
valid=0
F=$R/data/nemesis/epp/external-ap
if [ -f "$F" ]; then
    while IFS= read -r l || [ -n "$l" ]; do
        case $l in
            connection=*) c=${l#connection=} ;;
            hotspot=*) h=${l#hotspot=} ;;
            password=*) p=${l#password=} ;;
        esac
    done < "$F"
    case $c in
        \"*\") c=${c#\"}; c=${c%\"} ;;
        \'*\') c=${c#\'}; c=${c%\'} ;;
    esac
    case $h in
        \"*\") h=${h#\"}; h=${h%\"} ;;
        \'*\') h=${h#\'}; h=${h%\'} ;;
    esac
    case $p in
        \"*\") p=${p#\"}; p=${p%\"} ;;
        \'*\') p=${p#\'}; p=${p%\'} ;;
    esac
    if [ "$c" = tether ] && [ -n "$h" ] && [ ${#p} -ge 8 ]; then
        valid=1
    fi
fi
ext=
[ -d "$IFD/tether" ] && ext=tether
case $m in
    1) echo "ok Projection Network|Built-in" ;;
    2) marker=
       if [ -f "$ST/projection_net" ] && [ -r "$ST/projection_net" ]; then
           IFS= read -r marker < "$ST/projection_net"
       fi
       case $marker in
           external-unavailable\ config)
               echo "bad Projection Network|External hotspot configuration invalid; settings were left unchanged" ;;
           external-unavailable\ sync)
               echo "bad Projection Network|External synchronization failed; retrying" ;;
           external-unavailable\ *)
               echo "bad Projection Network|External adapter unavailable; settings were left unchanged" ;;
           external\ *)
               rest=${marker#external }
               ext=${rest%% *}
               if [ -z "$ext" ] || [ "$rest" = "$ext" ]; then
                   echo "warn Projection Network|External adapter waiting for initial sync"
               elif [ -d "$IFD/$ext" ]; then
                   echo "ok Projection Network|External adapter active: $ext"
               else
                   echo "bad Projection Network|External adapter failed: $ext is absent; settings were left unchanged"
               fi ;;
           *)
               echo "warn Projection Network|External adapter waiting for initial sync" ;;
       esac ;;
    *)
        if [ -d "$IFD/wlan0" ]; then
            echo "ok Projection Network|Auto: built-in"
        elif [ -n "$ext" ]; then
            if [ $valid = 1 ]; then
                echo "ok Projection Network|Auto: external adapter (tether)"
            else
                echo "bad Projection Network|Auto: external adapter configuration missing or invalid"
            fi
        else
            echo "warn Projection Network|Auto: no Wi-Fi interface found"
        fi ;;
esac
