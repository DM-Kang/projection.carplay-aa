"""view_test.py: CarPlay Scale's view area (native/livepatch/view_area.c, the core kind of livepatch).

python3 -I native/tests/view_test.py    what the code adds to /info, on a PC (view_area_test.c); with UNIVERSAL set, also the
                                        patch on each stock library
"""
import glob
import os
import struct
import subprocess
import tempfile

LP = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "livepatch")


def loads(b):
    off, n = struct.unpack_from("<I", b, 28)[0], struct.unpack_from("<H", b, 44)[0]
    return [p for p in (struct.unpack_from("<8I", b, off + 32 * i) for i in range(n)) if p[0] == 1]


def library(tool, path, w):
    out = os.path.join(w, "out.so")
    r = subprocess.run([tool, "apply", path, out, "core"], capture_output=True, text=True)
    assert r.returncode == 0 and "without" not in r.stderr, (path, r)
    site, at = (int(x, 16) for x in r.stdout.split("view area ")[1].split(" fn")[0].split(" -> "))
    a, b = open(path, "rb").read(), open(out, "rb").read()
    la, lb = loads(a), loads(b)
    assert len(a) == len(b) and len(la) == len(lb) == 2 and la[1] == lb[1], "a segment was added or moved"
    size = lb[0][4] - at
    assert lb[0][4] == lb[0][5] <= la[1][1] and lb[0][5] <= la[1][2] & ~0xFFF
    diff = [i for i in range(len(a)) if a[i] != b[i] and not at <= i < at + size and not site <= i < site + 4]
    assert len(diff) <= 4 + 10 + 8, "changed outside the gate, the wait, the site, the code and its segment size: %r" % diff
    assert subprocess.run([tool, "check", out, "core"]).returncode == 10
    # occupied room: the other core patches still go in, without the view area
    busy = os.path.join(w, "busy.so")
    open(busy, "wb").write(a[:at + 64] + b"x" + a[at + 65:])
    r = subprocess.run([tool, "apply", busy, out, "core"], capture_output=True, text=True)
    assert r.returncode == 0 and "without CarPlay Scale's view area" in r.stderr, r
    b = open(out, "rb").read()
    assert b[site:site + 4] == a[site:site + 4] and loads(b) == la


with tempfile.TemporaryDirectory() as w:
    subprocess.check_call(["cc", "-O1", "-no-pie", "-fno-pie", "-Wall", "-Wextra", "-o", w + "/view", LP + "/view_area.c",
                           os.path.join(os.path.dirname(LP), "tests/view_area_test.c")])
    subprocess.check_call([w + "/view"])
    libs = sorted(glob.glob(os.path.join(os.environ.get("UNIVERSAL", "/nonexistent"), "tgt/*/system/lib/libCarPlayCore.so")))
    if libs:
        subprocess.check_call(["cc", "-O2", "-o", w + "/livepatch", LP + "/livepatch.c", LP + "/navtest.c", "-ldl"])
        for p in libs:
            library(w + "/livepatch", p, w)
    print("libraries ok:", len(libs), "" if libs else "(UNIVERSAL is not set)")
