#!/bin/bash
# Compiles native/bluetooth/src against android.jar and the stubs, then writes the smali of the classes to <out>.
# Usage: native/bluetooth/build.sh <out dir>   (ANDROID_HOME, and BAKSMALI_CP: the baksmali class path)
set -euo pipefail
D=$(cd "$(dirname "$0")" && pwd)
OUT=${1:?out dir}
SDK=${ANDROID_HOME:-$HOME/Library/Android/sdk}
AJ=$(ls -d "$SDK"/platforms/android-*/android.jar | tail -1)
D8=$(ls -d "$SDK"/build-tools/*/d8 | tail -1)
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
mkdir -p "$W/stubs" "$W/cls" "$W/dex"
javac -nowarn -source 8 -target 8 -bootclasspath "$AJ" -d "$W/stubs" $(find "$D/stubs" -name '*.java')
javac -nowarn -source 8 -target 8 -bootclasspath "$AJ" -cp "$W/stubs" -d "$W/cls" $(find "$D/src" -name '*.java')
"$D8" --min-api 17 --release --lib "$AJ" --classpath "$W/stubs" --output "$W/dex" $(find "$W/cls" -name '*.class')
java -cp "${BAKSMALI_CP:?baksmali class path}" org.jf.baksmali.Main d -a 17 -o "$OUT" "$W/dex/classes.dex"
