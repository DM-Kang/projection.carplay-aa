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
# print, as projection.turn-by-turn's post.sh does; no heredoc temp file
t="name=Projection Network
summary=Which hotspot the car uses for wireless projection.
default=0
choices=Auto|Built-in|External adapter
package=projection.carplay-aa
applies=restart
status=$P/bin/extnet-status.sh"
print -r -- "$t" > "$D/switches/projection_net.new"
[ -s "$D/switches/projection_net.new" ] || exit 1
chmod 644 "$D/switches/projection_net.new" || exit 1
mv "$D/switches/projection_net.new" "$D/switches/projection_net"
# carplay_scale and aa_scale: index 0..6 is 70%..130%. 3 is 100%. ui=scale is one EPP row.
# scale_mode=0 uses scale_global for both. epp/CarPlayScale and epp/AaScale read them.
t="name=CarPlay Scale
summary=How large CarPlay draws on a wide screen.
default=3
choices=70%|80%|90%|100%|110%|120%|130%
ui=scale
role=apple
package=projection.carplay-aa
applies=restart"
print -r -- "$t" > "$D/switches/carplay_scale.new"
[ -s "$D/switches/carplay_scale.new" ] || exit 1
chmod 644 "$D/switches/carplay_scale.new" || exit 1
mv "$D/switches/carplay_scale.new" "$D/switches/carplay_scale"
t="name=Android Auto Scale
summary=How large Android Auto draws on a wide screen.
default=3
choices=70%|80%|90%|100%|110%|120%|130%
ui=scale
role=android
package=projection.carplay-aa
applies=restart"
print -r -- "$t" > "$D/switches/aa_scale.new"
[ -s "$D/switches/aa_scale.new" ] || exit 1
chmod 644 "$D/switches/aa_scale.new" || exit 1
mv "$D/switches/aa_scale.new" "$D/switches/aa_scale"
