#!/bin/bash
# AaScale: 100% and anything unknown keep the offered density. A higher step raises it.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
javac --release 8 -d "$W" "$ROOT/native/scale/AaScale.java"
cat > "$W/T.java" << 'END'
package epp;
public class T {
    static void eq(String name, double g, double want) {
        if (Double.doubleToRawLongBits(g) != Double.doubleToRawLongBits(want))
            throw new AssertionError(name + " -> " + g + " != " + want);
    }
    static void ei(String name, int g, int want) {
        if (g != want) throw new AssertionError(name + " -> " + g + " != " + want);
    }
    public static void main(String[] args) {
        eq("stock", AaScale.from(null), 1.0);
        eq("5", AaScale.from("5"), 1.0);
        eq("11", AaScale.from("11"), 1.0);
        eq("x", AaScale.from("x"), 1.0);
        eq("0", AaScale.from("0"), 0.50);
        eq("2", AaScale.from("2"), 0.70);
        eq("3", AaScale.from("3"), 0.80);
        eq("4", AaScale.from("4"), 0.90);
        eq("6", AaScale.from("6"), 1.10);
        eq("7", AaScale.from("7"), 1.20);
        eq("8", AaScale.from("8"), 1.30);
        eq("10", AaScale.from("10"), 1.50);
        ei("240 stock", AaScale.apply(240, 1.0), 240);
        ei("167 stock", AaScale.apply(167, 1.0), 167);
        ei("240 at 130", AaScale.apply(240, 1.30), 312);
        ei("167 at 130", AaScale.apply(167, 1.30), 217);
        ei("240 at 70", AaScale.apply(240, 0.70), 168);
        ei("240 at 50", AaScale.apply(240, 0.50), 120);
        ei("240 at 150", AaScale.apply(240, 1.50), 360);
        ei("floor", AaScale.apply(1, 0.70), 1);
        if (!"4".equals(AaScale.chosen("0", "4", "0"))) throw new AssertionError("global");
        if (!"0".equals(AaScale.chosen("1", "4", "0"))) throw new AssertionError("each");
        System.out.println("ok");
    }
}
END
javac --release 8 -cp "$W" -d "$W" "$W/T.java"
java -cp "$W" epp.T
# The unit runs the packed smali. percent() reads PCT, so the field and its eleven stops must be in the class.
python - "$ROOT/files/porter/delta/HKMC_GPM.delta" << 'PY'
import sys
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
n = next(i for i, l in enumerate(lines) if l.startswith("N Lepp/AaScale;"))
count = int(lines[n].split()[-1])
body = lines[n + 1:n + 1 + count]
if not lines[n + 1 + count][:2] in ("C ", "N ", "D ", "R "):
    raise SystemExit("AaScale record length %s does not reach the next record" % count)
text = "\n".join(body)
if ".field static final PCT:[I" not in text or "sget-object" not in text or "Lepp/AaScale;->PCT:[I" not in text:
    raise SystemExit("packed AaScale percent() has no PCT field")
if "const/16 v0, 0xb" not in text or "0x32" not in text or "0x96" not in text:
    raise SystemExit("packed PCT is not the eleven stops 50..150")
if "Lepp/AaScale;->density(I)I" not in "\n".join(lines[:n]):
    raise SystemExit("nothing in GPM calls AaScale.density")
if ".method public static density(I)I" not in text:
    raise SystemExit("the packed AaScale lacks density(I)I")
print("smali ok")
PY
