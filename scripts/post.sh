#!/system/bin/sh
# The EPP switch for the projection network. EPP 4.1 shows the choices and stores the index in
# /data/nemesis/epp/settings; svc/extnet.sh reads it (0 Auto, 1 Built-in, 2 External adapter).
D=${EPP_ROOT:-/data/nemesis/epp}
umask 022
mkdir -p "$D/switches" "$D/state" || exit 1
if [ -z "$EPP_ROOT" ]; then
    chmod 755 /data/nemesis "$D" "$D/switches" || exit 1
fi
cat > "$D/switches/projection_net.new" <<'EOF'
name=Projection Network
summary=Which hotspot the car uses for wireless projection.
default=0
choices=Auto|Built-in|External adapter
package=projection.carplay-aa
applies=restart
status=/data/nemesis/apps/projection.carplay-aa/bin/extnet-status.sh
EOF
[ -s "$D/switches/projection_net.new" ] || exit 1
chmod 644 "$D/switches/projection_net.new" || exit 1
mv "$D/switches/projection_net.new" "$D/switches/projection_net"
