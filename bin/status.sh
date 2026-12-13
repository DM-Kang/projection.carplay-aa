#!/system/bin/sh
echo "id=projection.carplay-aa"
# the last projection_net= line, read by the shell: the unit's toolbox has no text tools
m=
[ -f /data/nemesis/epp/settings ] && while IFS= read -r l || [ -n "$l" ]; do
    case $l in projection_net=*) m=${l#projection_net=} ;; esac
done < /data/nemesis/epp/settings
echo "projection_net=$m"
echo "persist.sys.iap2.wifi=$(getprop persist.sys.iap2.wifi)"
echo "persist.sys.iap2.btconnection=$(getprop persist.sys.iap2.btconnection)"
sh "${0%/*}/extnet-status.sh" 2>/dev/null
/system/xbin/nemesis livepatch status
