#!/system/bin/sh
echo "id=projection.carplay-aa"
echo "projection_net=$(sed -n 's/^projection_net=//p' /data/nemesis/epp/settings 2>/dev/null | tail -n 1)"
echo "persist.sys.iap2.wifi=$(getprop persist.sys.iap2.wifi)"
echo "persist.sys.iap2.btconnection=$(getprop persist.sys.iap2.btconnection)"
sh "${0%/*}/extnet-status.sh" 2>/dev/null
/system/xbin/nemesis livepatch status
