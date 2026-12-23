#!/system/bin/sh
# The switches go; the settings lines stay, so the choices come back with the package.
E=${EPP_ROOT:-/data/nemesis/epp}
used=
[ -e "$E/state/projection_net" ] || [ -e "$E/state/ext-ap.conf" ] || [ -e "$E/state/softap.md5" ] || [ -e "$E/state/ext-applied" ] && used=1
rm -f "$E/switches/projection_net" "$E/switches/carplay_scale" "$E/switches/aa_scale" "$E/state/projection_net" "$E/state/projection_net.tmp" "$E/state/ext-ap.conf" "$E/state/ext-ap.conf.tmp" "$E/state/softap.md5" "$E/state/ext-applied"
# Put the projection credentials back, on a unit with the built-in module or where external mode was in use.
# No service is left to retry it, so three tries here.
[ -n "$used" ] || [ -d "${EXTNET_IFDIR:-/sys/class/net}/wlan0" ] || exit 0
JARS=${EXTNET_EWF:-/data/nemesis/apps/wireless.projection/bin/nemap.jar /data/nemesis/packages/wireless.projection/bin/nemap.jar}
for j in $JARS; do
    [ -f "$j" ] || continue
    for _ in 1 2 3; do
        CLASSPATH=$j "${APP_PROCESS:-/system/bin/app_process}" /system/bin NemAp native >/dev/null 2>&1 && exit 0
        sleep 2
    done
    echo "could not restore the built-in projection network"
    break
done
