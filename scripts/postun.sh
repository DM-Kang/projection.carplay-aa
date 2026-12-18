#!/system/bin/sh
# The switch goes; projection_net stays in /data/nemesis/epp/settings, so the choice comes back with the package.
E=${EPP_ROOT:-/data/nemesis/epp}
# remove the marker writer's temporary file too
rm -f "$E/switches/projection_net" "$E/state/projection_net" "$E/state/projection_net.tmp" "$E/state/ext-ap.conf" "$E/state/ext-ap.conf.tmp" "$E/state/softap.md5"
# On a unit with the built-in module, put its projection credentials back once.
[ -d "${EXTNET_IFDIR:-/sys/class/net}/wlan0" ] || exit 0
JARS=${EXTNET_EWF:-/data/nemesis/apps/wireless.projection/bin/nemap.jar /data/nemesis/packages/wireless.projection/bin/nemap.jar}
for j in $JARS; do
    [ -f "$j" ] || continue
    CLASSPATH=$j "${APP_PROCESS:-/system/bin/app_process}" /system/bin NemAp native >/dev/null 2>&1
    break
done
