#!/usr/bin/env bash
# Called by projection-tools' ci/build.sh before packaging: files/libCarPlayConverter.so, which is not kept
# in git, from native/converter.c (NDK r27d, API 21, both hash styles for the 4.4 linker), then
# native/livepatch/strip_gnu_dynamic.py. Fails unless the library exports the five CarPlayConverter
# functions and needs nothing past libc, libdl and liblog.
set -euo pipefail
: "${NDK_R27D:?NDK r27d (projection-tools ci/setup.sh)}"
BIN=$NDK_R27D/toolchains/llvm/prebuilt/linux-x86_64/bin
OUT=files/libCarPlayConverter.so
"$BIN/armv7a-linux-androideabi21-clang" -O2 -fPIC -shared -Wall -Wextra \
    -Wl,-soname,libCarPlayConverter.so -Wl,--hash-style=both \
    -o "$OUT" native/converter.c -ldl -llog
"$BIN/llvm-strip" --strip-unneeded "$OUT"
python3 native/livepatch/strip_gnu_dynamic.py "$OUT"

R=$BIN/llvm-readelf
want="CarPlayConverterDispose CarPlayConverterFillComplexBuffer CarPlayConverterNew CarPlayConverterReset CarPlayConverterSetProperty"
got=$("$R" --dyn-syms "$OUT" | awk '$5 == "GLOBAL" && $7 != "UND" && $4 == "FUNC" {print $8}' | sort | tr '\n' ' ' | sed 's/ $//')
[ "$got" = "$want" ] || { echo "::error::$OUT exports [$got], wanted [$want]"; exit 1; }
for lib in $("$R" -d "$OUT" | sed -n 's/.*Shared library: \[\(.*\)\]/\1/p'); do
    case "$lib" in libc.so|libdl.so|liblog.so) ;; *) echo "::error::$OUT needs $lib"; exit 1 ;; esac
done
SECTIONS=$("$R" -S "$OUT")
grep -q ' \.hash ' <<< "$SECTIONS" || { echo "::error::$OUT has no .hash (the 4.4 linker needs it)"; exit 1; }
echo "built $OUT ($(wc -c < "$OUT") bytes): exports $got"
