#!/system/bin/sh
# The EPP switch for the projection network. EPP 4.1 shows the choices and stores the index in
# /data/nemesis/epp/settings; svc/extnet.sh reads it (0 Auto, 1 Built-in, 2 External adapter).
D=${EPP_ROOT:-/data/nemesis/epp}
P=$(cd "${0%/*}/.." && pwd)
umask 022
mkdir -p "$D/switches" "$D/state" || exit 1
if [ -z "$EPP_ROOT" ]; then
    chmod 755 /data/nemesis "$D" "$D/switches" || exit 1
fi
# print, as projection.turn-by-turn's post.sh does (printf: bash, in the host test); no heredoc temp file
t="name=Projection Network
summary=Which hotspot the car uses for wireless projection.
default=0
choices=Auto|Built-in|External adapter
package=projection.carplay-aa
applies=restart
status=$P/bin/extnet-status.sh"
{ print -r -- "$t" 2>/dev/null || printf '%s\n' "$t"; } > "$D/switches/projection_net.new"
[ -s "$D/switches/projection_net.new" ] || exit 1
chmod 644 "$D/switches/projection_net.new" || exit 1
mv "$D/switches/projection_net.new" "$D/switches/projection_net"
