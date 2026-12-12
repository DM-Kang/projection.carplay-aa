#!/system/bin/sh
R=${EXTNET_ROOT:-}
S=$R/data/nemesis/epp/settings
IFD=${EXTNET_IFDIR:-/sys/class/net}
m=$(sed -n 's/^projection_net=//p' "$S" 2>/dev/null | tail -n 1)
ext=
for i in rtwlan0 rtwlan1; do
    [ -d "$IFD/$i" ] && { ext=$i; break; }
done
case $m in
    1) echo "ok Projection Network|Built-in" ;;
    2) if [ -n "$ext" ]; then
           echo "ok Projection Network|External adapter ($ext)"
       else
           echo "bad Projection Network|External adapter selected, but rtwlan0/rtwlan1 is absent"
       fi ;;
    *)
        if [ -d "$IFD/wlan0" ]; then
            echo "ok Projection Network|Auto: built-in"
        elif [ -n "$ext" ]; then
            echo "ok Projection Network|Auto: external adapter ($ext)"
        else
            echo "warn Projection Network|Auto: no Wi-Fi interface found"
        fi ;;
esac
