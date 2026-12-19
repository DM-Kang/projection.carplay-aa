#!/bin/bash
# CarPlayScale.from: 100% and anything unknown stay on the stock (double) 0.67f bits.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
javac --release 8 -d "$W" "$ROOT/native/scale/CarPlayScale.java"
cat > "$W/T.java" << 'END'
package epp;
public class T {
    public static void main(String[] args) {
        double s = CarPlayScale.STOCK;
        if (Double.doubleToRawLongBits(s) != 0x3fe570a3e0000000L)
            throw new AssertionError("stock bits");
        eq(null, s);
        eq("3", s);
        eq("", s);
        eq("9", s);
        eq("0", s * 100.0 / 70);
        eq("1", s * 100.0 / 80);
        eq("2", s * 100.0 / 90);
        eq("4", s * 100.0 / 110);
        eq("5", s * 100.0 / 120);
        eq("6", s * 100.0 / 130);
        if (!"6".equals(CarPlayScale.chosen("0", "6", "1"))) throw new AssertionError("global");
        if (!"1".equals(CarPlayScale.chosen("1", "6", "1"))) throw new AssertionError("each");
        if (!"1".equals(CarPlayScale.chosen(null, "6", "1"))) throw new AssertionError("unset");
        if (!"1".equals(CarPlayScale.chosen("0", null, "1"))) throw new AssertionError("no global");
        System.out.println("ok");
    }
    static void eq(String v, double want) {
        double g = CarPlayScale.from(v);
        if (Double.doubleToRawLongBits(g) != Double.doubleToRawLongBits(want))
            throw new AssertionError(v + " -> " + g + " != " + want);
    }
}
END
javac --release 8 -cp "$W" -d "$W" "$W/T.java"
java -cp "$W" epp.T
# The unit runs the packed smali, not this Java. 100% must take the stock return, every other stop the scale.
python - "$ROOT/files/porter/delta/HKMC_DiPO.delta" << 'PY'
import sys
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
n = next(i for i, l in enumerate(lines) if l.startswith("N Lepp/CarPlayScale;"))
count = int(lines[n].split()[-1])
body = lines[n + 1:n + 1 + count]
if not lines[n + 1 + count].startswith("C "):
    raise SystemExit("CarPlayScale record length %s does not reach the next class" % count)
text = "\n".join(body)
start = text.index(".method static from")
end = text.index(".end method", start)
method = text[start:end]
if "if-ne v4, v0, :scaled" not in method or "if-eq v4, v0, :scaled" in method:
    raise SystemExit("packed from() does not keep 100% on the stock bits")
print("smali ok")
PY
