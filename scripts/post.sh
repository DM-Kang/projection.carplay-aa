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
# carplay_scale and aa_scale: index 0..10 is 50%..150%. 5 is 100%. ui=scale is one EPP row.
# scale_mode=0 uses scale_global for both. epp/CarPlayScale and epp/AaScale read them.
t="name=CarPlay Scale
summary=How large CarPlay draws on a wide screen.
default=5
choices=50%|60%|70%|80%|90%|100%|110%|120%|130%|140%|150%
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
default=5
choices=50%|60%|70%|80%|90%|100%|110%|120%|130%|140%|150%
ui=scale
role=android
package=projection.carplay-aa
applies=restart"
print -r -- "$t" > "$D/switches/aa_scale.new"
[ -s "$D/switches/aa_scale.new" ] || exit 1
chmod 644 "$D/switches/aa_scale.new" || exit 1
mv "$D/switches/aa_scale.new" "$D/switches/aa_scale"
# Up to 1.0.24 the stops were 70%..130%, index 0..6. A saved index moves up two so it keeps its percent.
# scale_stops=11 marks that done, in the same file and the same rename. EPP keeps lines it does not know.
# Last, so a failed install leaves the old version's file as it was.
S=$D/settings
if ! grep -q '^scale_stops=' "$S" 2>/dev/null; then
    : > "$S.new" || exit 1
    if [ -f "$S" ]; then
        while IFS= read -r l || [ -n "$l" ]; do
            case $l in
            carplay_scale=[0-6] | aa_scale=[0-6] | scale_global=[0-6]) l=${l%=*}=$((${l#*=} + 2)) ;;
            esac
            print -r -- "$l"
        done < "$S" >> "$S.new" || exit 1
    fi
    print -r -- "scale_stops=11" >> "$S.new" || exit 1
    chmod 644 "$S.new" || exit 1
    mv "$S.new" "$S" || exit 1
fi
