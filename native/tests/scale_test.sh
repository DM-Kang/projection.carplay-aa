#!/bin/bash
# CarPlayScale.mm: 100% and anything unknown leave a size alone; every other stop reports it times 100 / percent.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
javac --release 8 -d "$W" "$ROOT/native/scale/CarPlayScale.java"
cat > "$W/T.java" << 'END'
package epp;
public class T {
    public static void main(String[] args) {
        // a 10.25 inch panel is 243 x 92 mm, 163 mm wide in split screen
        eq(243, "5", 243);
        eq(92, null, 92);
        eq(163, "", 163);
        eq(243, "11", 243);
        eq(243, "-1", 243);
        eq(243, "x", 243);
        eq(243, "0", 486);
        eq(92, "0", 184);
        eq(243, "2", 347);
        eq(243, "4", 270);
        eq(243, "6", 221);
        eq(163, "6", 148);
        eq(243, "8", 187);
        eq(243, "10", 162);
        eq(92, "10", 61);
        eq(1, "10", 1);
        // this machine has no settings file: the size DiPO stores is the stock one
        if (CarPlayScale.mm(243) != 243) throw new AssertionError("no settings");
        if (!"6".equals(CarPlayScale.chosen("0", "6", "1"))) throw new AssertionError("global");
        if (!"1".equals(CarPlayScale.chosen("1", "6", "1"))) throw new AssertionError("each");
        if (!"1".equals(CarPlayScale.chosen(null, "6", "1"))) throw new AssertionError("unset");
        if (!"1".equals(CarPlayScale.chosen("0", null, "1"))) throw new AssertionError("no global");
        System.out.println("ok");
    }
    static void eq(int mm, String index, int want) {
        int g = CarPlayScale.mm(mm, CarPlayScale.percent(index));
        if (g != want) throw new AssertionError(mm + " mm at index " + index + " -> " + g + " != " + want);
    }
}
END
javac --release 8 -cp "$W" -d "$W" "$W/T.java"
java -cp "$W" epp.T
# The unit runs the packed smali, not this Java. A call into a method the packed class lacks ends DiPO.
python - "$ROOT/files/porter/delta/HKMC_DiPO.delta" << 'PY'
import re, sys
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
n = next(i for i, l in enumerate(lines) if l.startswith("N Lepp/CarPlayScale;"))
count = int(lines[n].split()[-1])
body = lines[n + 1:n + 1 + count]
if not lines[n + 1 + count].startswith("C "):
    raise SystemExit("CarPlayScale record length %s does not reach the next class" % count)
have = set(l.split()[-1] for l in body if l.startswith(".method"))
calls = set(re.findall(r"Lepp/CarPlayScale;->(\S+\(\S*\)\S+)", "\n".join(lines[:n] + lines[n + 1 + count:])))
if not calls:
    raise SystemExit("nothing in DiPO calls CarPlayScale")
if calls - have:
    raise SystemExit("the packed CarPlayScale lacks %s" % ", ".join(sorted(calls - have)))
print("smali ok")
PY
