#!/usr/bin/env python3
"""Repeatable host test for nemIdle() single-retry state machine in HKMC_DiPO.delta.

Parses the real packed Smali methods and executes their instructions in a minimal
register-based Dalvik VM so regressions in line counts, field/ref records, retry
counter resets, generation checks, or cancellation paths fail immediately.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DELTA = ROOT / "files" / "porter" / "delta" / "HKMC_DiPO.delta"

CLASS_B = "Lcom/daudio/app/dipo/e/b;"
CLASS_RE = "Lcom/daudio/app/dipo/e/b$Re;"


def parse_delta(path: Path):
    lines = path.read_text(encoding="utf-8").splitlines()
    methods: dict[str, list[str]] = {}
    fields: dict[str, str] = {}
    refs: set[str] = set()
    classes: dict[str, list[str]] = {}

    in_b = False
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.startswith("N "):
            parts = line.split()
            cls, count = parts[1], int(parts[3])
            body = lines[i + 1 : i + 1 + count]
            nxt = lines[i + 1 + count] if i + 1 + count < len(lines) else ""
            assert nxt[:2] in ("C ", "N ", "D ", "R ", "E", ""), (
                f"Record length mismatch for {line}: next={nxt!r}"
            )
            classes[cls] = body
            i += 1 + count
            continue
        if line.startswith("C "):
            in_b = line.split()[1] == CLASS_B
            i += 1
            continue
        if line == "E":
            in_b = False
            i += 1
            continue
        if line.startswith("R "):
            refs.add(line[2:].strip())
            i += 1
            continue
        if in_b and line.startswith("A "):
            parts = line.split()
            sig, count = parts[1], int(parts[2])
            body = lines[i + 1 : i + 1 + count]
            assert body[0].startswith(".method "), f"{sig} missing .method: {body[0]!r}"
            assert body[-1].strip() == ".end method", f"{sig} missing .end method: {body[-1]!r}"
            nxt = lines[i + 1 + count] if i + 1 + count < len(lines) else ""
            assert nxt[:2] in ("A ", "F ", "K ", "E"), (
                f"Method record length mismatch for {line}: next={nxt!r}"
            )
            methods[sig] = body
            i += 1 + count
            continue
        if in_b and line.startswith("F "):
            parts = line.split()
            sig, count = parts[1], int(parts[2])
            body = lines[i + 1 : i + 1 + count]
            assert count == 1 and body[0].startswith(".field "), f"Bad field {line}"
            fields[sig] = body[0]
            i += 1 + count
            continue
        i += 1

    return methods, fields, refs, classes


def parse_method_body(lines: list[str]):
    m = re.match(r"^\.registers\s+(\d+)$", lines[1].strip())
    assert m, f"Expected .registers directive, got {lines[1]!r}"
    total_regs = int(m.group(1))
    insns: list[str] = []
    labels: dict[str, int] = {}
    for raw in lines[2:-1]:
        s = raw.strip()
        if not s or s.startswith("#"):
            continue
        if s.startswith(":") and not s.startswith(":try_") and not s.startswith(":catch_"):
            labels[s] = len(insns)
            continue
        if s.startswith(":try_") or s.startswith(":catch_") or s.startswith(".catch"):
            if s.startswith(":catch_"):
                labels[s] = len(insns)
            continue
        insns.append(s)
    return total_regs, insns, labels


class DiPOState:
    def __init__(self, methods: dict[str, list[str]]):
        self.methods = {sig: parse_method_body(body) for sig, body in methods.items()}
        self.fields = {
            "LOG_TAG:Ljava/lang/String;": "CarPlay_",
            "nemStopped:Z": 0,
            "nemSess:Z": 0,
            "nemGen:I": 0,
            "nemWait:Z": 0,
            "nemIdleTries:I": 0,
            "nemIdleRetry:Z": 0,
            "wlcpClient:Z": 0,
            "ah:Lcom/daudio/app/dipo/e/u;": None,
            "al:Lcom/daudio/app/dipo/telechips/CarPlayService;": object(),
            "at:Lcom/daudio/app/dipo/service/DipoService;": object(),
        }
        self.aa_active = False
        self.posted_re: list[int] = []
        self.posted_wd: list[int] = []
        self.posted_rejoin: list[int] = []
        self.events: list[str] = []
        self.logs: list[str] = []
        self.stop_calls = 0

    def run_method(self, sig: str, *args):
        total_regs, insns, labels = self.methods[sig]
        # Parameter registers occupy the top slots: p0=this, p1..=args
        num_params = 1 + len(args)
        local_count = total_regs - num_params
        assert local_count >= 0, f"{sig}: too few registers {total_regs} for {num_params} params"
        regs: dict[str, object] = {}
        regs["p0"] = self
        for idx, val in enumerate(args, 1):
            regs[f"p{idx}"] = val

        def get(r: str):
            return regs[r]

        def set_r(r: str, val):
            regs[r] = val

        last_result = None
        pc = 0
        steps = 0
        while pc < len(insns):
            steps += 1
            assert steps < 500, f"{sig}: possible infinite loop"
            ins = insns[pc]
            pc += 1

            if ins.startswith("const/4 ") or ins.startswith("const/16 "):
                reg, lit = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                set_r(reg, int(lit, 0))
            elif ins.startswith("const-string "):
                reg, rest = ins.split(None, 1)[1].split(",", 1)
                set_r(reg.strip(), rest.strip().strip('"'))
            elif ins.startswith("add-int/lit8 "):
                dst, src, lit = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                set_r(dst, int(get(src)) + int(lit, 0))
            elif ins.startswith("iget"):
                dst, obj_reg, field_ref = re.match(
                    r"^iget(?:-\w+)?\s+(\w+),\s*(\w+),\s*(\S+)$", ins
                ).groups()
                assert obj_reg == "p0"
                fname = field_ref.split("->", 1)[1]
                set_r(dst, self.fields[fname])
            elif ins.startswith("iput"):
                src, obj_reg, field_ref = re.match(
                    r"^iput(?:-\w+)?\s+(\w+),\s*(\w+),\s*(\S+)$", ins
                ).groups()
                assert obj_reg == "p0"
                fname = field_ref.split("->", 1)[1]
                val = get(src)
                if fname.endswith(":Z"):
                    val = 1 if val else 0
                self.fields[fname] = val
            elif ins.startswith("if-eqz "):
                reg, lbl = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                v = get(reg)
                if v is None or v == 0 or v is False:
                    pc = labels[lbl]
            elif ins.startswith("if-nez "):
                reg, lbl = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                v = get(reg)
                if v is not None and v != 0 and v is not False:
                    pc = labels[lbl]
            elif ins.startswith("if-eq "):
                r1, r2, lbl = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                if get(r1) == get(r2):
                    pc = labels[lbl]
            elif ins.startswith("if-ne "):
                r1, r2, lbl = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                if get(r1) != get(r2):
                    pc = labels[lbl]
            elif ins.startswith("if-ge "):
                r1, r2, lbl = [x.strip() for x in ins.split(None, 1)[1].split(",")]
                if int(get(r1)) >= int(get(r2)):
                    pc = labels[lbl]
            elif ins.startswith("goto "):
                lbl = ins.split()[1]
                pc = labels[lbl]
            elif ins.startswith("move-result"):
                reg = ins.split()[1]
                set_r(reg, last_result)
            elif ins.startswith("move-exception "):
                continue
            elif ins.startswith("return-void"):
                return None
            elif ins.startswith("return "):
                return get(ins.split()[1])
            elif ins.startswith("invoke-virtual ") or ins.startswith("invoke-static "):
                m_inv = re.match(r"^invoke-\w+\s+\{([^}]*)\},\s*(\S+)$", ins)
                assert m_inv, f"Unparsed invoke: {ins!r}"
                arg_regs = [x.strip() for x in m_inv.group(1).split(",") if x.strip()]
                target = m_inv.group(2)
                cls, meth = target.split("->", 1)
                eval_args = [get(r) for r in arg_regs]
                if cls == CLASS_B and meth == "nemEv(Ljava/lang/String;)V":
                    self.events.append(str(eval_args[0]))
                    last_result = None
                elif cls == CLASS_B and meth == "C()V":
                    self.stop_calls += 1
                    last_result = None
                elif cls == CLASS_B and meth in self.methods:
                    last_result = self.run_method(meth, *eval_args[1:])
                elif target == "Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V":
                    self.logs.append(str(eval_args[1]))
                    last_result = None
                elif target == "Lcom/daudio/app/dipo/e/b$Re;->post(I)V":
                    self.posted_re.append(int(eval_args[0]))
                    last_result = None
                elif target == "Lcom/daudio/app/dipo/e/b$Wd;->post(I)V":
                    self.posted_wd.append(int(eval_args[0]))
                    last_result = None
                elif target == "Lcom/daudio/app/dipo/e/b$Rejoin;->post(I)V":
                    self.posted_rejoin.append(int(eval_args[0]))
                    last_result = None
                elif target == "Lcom/daudio/app/dipo/service/DipoService;->fB()Z":
                    last_result = 1 if self.aa_active else 0
                elif target == "Lcom/daudio/app/dipo/service/DipoService;->ct()V":
                    last_result = None
                elif target == "Lcom/daudio/app/dipo/e/u;->sessEnd()V":
                    last_result = None
                else:
                    raise AssertionError(f"Unexpected invoke target in {sig}: {target}")
            else:
                raise AssertionError(f"Unsupported opcode in {sig}: {ins!r}")
        raise AssertionError(f"{sig}: fell off end without return")

    def fire_re(self, gen: int) -> bool:
        return bool(self.run_method("nemReoffer(I)Z", gen))


def main():
    methods, fields, refs, classes = parse_delta(DELTA)

    # Static checks on delta integrity
    assert "nemIdleTries:I" in fields, "Missing nemIdleTries:I field"
    assert "nemIdleRetry:Z" in fields, "Missing nemIdleRetry:Z field"
    assert "volatile" in fields["nemIdleRetry:Z"], "nemIdleRetry:Z must be volatile"
    assert f"{CLASS_B} nemIdleTries:I" in refs, "Missing R record for nemIdleTries:I"
    assert f"{CLASS_B} nemIdleRetry:Z" in refs, "Missing R record for nemIdleRetry:Z"
    assert "const/4 v0, -0x1" not in "\n".join(methods["nemIdle()V"]), "-1 sentinel left in nemIdle()"
    assert "const/4 v0, -0x1" not in "\n".join(methods["nemReoffer(I)Z"]), "-1 sentinel left in nemReoffer()"
    assert "nemIdleTries" not in "\n".join(methods["nemGo()V"]), "nemGo() must not reset nemIdleTries"

    # Sanity-check b$Re still forwards its gen directly to nemReoffer(I)Z
    re_body = "\n".join(classes[CLASS_RE])
    assert "invoke-virtual {v1, v2}, Lcom/daudio/app/dipo/e/b;->nemReoffer(I)Z" in re_body

    # 1. Recovery succeeds via normal wireless nemSessOn() (no nemGo()), resets allowance
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen1 = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.posted_re == [gen1], f"Expected retry for gen={gen1}, got {s.posted_re}"
    assert s.fields["nemStopped:Z"] == 1
    assert s.fields["nemIdleTries:I"] == 1
    assert s.fields["nemIdleRetry:Z"] == 1
    assert s.fire_re(gen1) is True, "Pending nemIdle retry must fire after 3 s"
    assert s.fields["nemIdleRetry:Z"] == 0, "nemIdleRetry must be consumed when firing"
    # Second fire of the same runnable must NOT re-trigger once nemStopped is true
    assert s.fire_re(gen1) is False, "Second nemReoffer after consumed retry must fail"
    # Retried session connects normally (nemSessOn without nemGo)
    s.fields["nemStopped:Z"] = 0
    s.run_method("nemSessOn()V")
    assert s.fields["nemIdleTries:I"] == 0, "Normal wireless nemSessOn() must reset nemIdleTries"
    assert s.fields["nemIdleRetry:Z"] == 0
    # A later unrelated nemIdle() gets its own single retry again
    s.run_method("nemWatch()V")
    gen2 = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.posted_re == [gen1, gen2], f"Expected second independent retry, got {s.posted_re}"
    assert s.fire_re(gen2) is True

    # 2. Repeated failure is bounded to 1 retry without an intervening session
    # Models DiPO restarting (B() clearing nemStopped) before the second timeout.
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen1 = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.posted_re == [gen1]
    assert s.stop_calls == 1
    assert s.fields["nemStopped:Z"] == 1
    assert s.fire_re(gen1) is True
    # Re-offered connection restarts DiPO (B() clears nemStopped) and stalls again before nemSessOn()
    s.fields["nemStopped:Z"] = 0
    s.run_method("nemWatch()V")
    s.run_method("nemIdle()V")
    assert s.stop_calls == 2, "Second timeout after DiPO restart must still stop DiPO"
    assert s.fields["nemStopped:Z"] == 1, "Second timeout must leave nemStopped=1"
    assert s.fields["nemIdleRetry:Z"] == 0, "Second timeout must not re-arm nemIdleRetry"
    assert s.posted_re == [gen1], "Repeated failure must not post a second nemIdle retry"

    # 3. New connection arriving during the 3 s delay cancels the stale retry
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    old_gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.posted_re == [old_gen]
    s.run_method("nemWatch()V")
    new_gen = s.fields["nemGen:I"]
    assert new_gen != old_gen
    assert s.fields["nemIdleRetry:Z"] == 0, "nemWatch() must clear pending nemIdleRetry"
    assert s.fire_re(old_gen) is False, "Stale b$Re(oldGen) must be rejected"
    # Even if a brand-new generation sets nemIdleRetry=1, stale b$Re(oldGen) must not clobber it
    s.fields["nemIdleRetry:Z"] = 1
    s.fields["nemStopped:Z"] = 1
    assert s.fire_re(old_gen) is False
    assert s.fields["nemIdleRetry:Z"] == 1, "Stale b$Re must not clear newer generation's nemIdleRetry"

    # 4. Session start (nemSessOn) during the 3 s delay cancels the pending retry
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    s.run_method("nemSessOn()V")
    assert s.fields["nemIdleRetry:Z"] == 0
    assert s.fields["nemIdleTries:I"] == 0
    assert s.fire_re(gen) is False

    # 5. Ignition off (nemDisconnect via END broadcast) during the 3 s delay cancels retry
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.fields["nemIdleRetry:Z"] == 1
    s.run_method("nemDisconnect()V")
    assert s.fields["nemIdleRetry:Z"] == 0
    assert s.fire_re(gen) is False

    # 6. Driver profile change (nemProfile) cancels pending retry even though nemStopped is true
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.fields["nemStopped:Z"] == 1
    assert s.fields["nemIdleRetry:Z"] == 1
    s.run_method("nemProfile()V")
    assert s.fields["nemIdleRetry:Z"] == 0, "nemProfile() must clear nemIdleRetry even when nemStopped==true"
    assert s.fields["nemIdleTries:I"] == 0, "nemProfile() must reset nemIdleTries even when nemStopped==true"
    assert s.fire_re(gen) is False

    # 7. Projection mode switch cancels retry (AA active, USB CarPlay)
    # 7a. AA becomes active during 3 s delay
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    s.aa_active = True
    assert s.fire_re(gen) is False, "Retry must not fire when Android Auto is active"
    assert s.fields["nemIdleRetry:Z"] == 0
    # 7b. AA already active when nemIdle() runs: do not even schedule a retry
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.aa_active = True
    s.run_method("nemWatch()V")
    s.run_method("nemIdle()V")
    assert s.posted_re == [], "nemIdle() must not schedule a retry when Android Auto is active"
    # 7c. Switch to USB CarPlay during 3 s delay (wlcpClient becomes false)
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    s.fields["wlcpClient:Z"] = 0
    assert s.fire_re(gen) is False, "Retry must not fire after switching to USB CarPlay"
    assert s.fields["nemIdleRetry:Z"] == 0

    # 8. Existing nemEnded() path remains unchanged (allowed when nemStopped==false, blocked after nemDisconnect)
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemEnded()V")
    assert s.posted_re == [gen]
    assert s.fields["nemStopped:Z"] == 0
    assert s.fields["nemIdleRetry:Z"] == 0
    assert s.fire_re(gen) is True
    s.run_method("nemDisconnect()V")
    assert s.fire_re(gen) is False

    # 9. Queued IDLE arriving after nemDisconnect() (e.g. vehicle off) is a no-op
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    s.run_method("nemDisconnect()V")
    stops_after_off = s.stop_calls
    s.run_method("nemIdle()V")
    assert s.stop_calls == stops_after_off, "nemIdle() after nemDisconnect() must not call C() again"
    assert s.fields["nemIdleTries:I"] == 0, "nemIdle() after nemDisconnect() must not consume retry allowance"
    assert s.fields["nemIdleRetry:Z"] == 0, "nemIdle() after nemDisconnect() must not arm nemIdleRetry"
    assert s.posted_re == [], "nemIdle() after nemDisconnect() must not post b$Re"

    # 10. Two IDLE notifications before the 3 s delayed callback: retry survives and fires once
    s = DiPOState(methods)
    s.fields["wlcpClient:Z"] = 1
    s.run_method("nemWatch()V")
    gen = s.fields["nemGen:I"]
    s.run_method("nemIdle()V")
    assert s.stop_calls == 1
    assert s.fields["nemStopped:Z"] == 1
    assert s.fields["nemIdleTries:I"] == 1
    assert s.fields["nemIdleRetry:Z"] == 1
    assert s.posted_re == [gen]
    # Duplicate IDLE arrives while the first 3 s callback is still pending
    s.run_method("nemIdle()V")
    assert s.stop_calls == 1, "Duplicate IDLE must not call C() again"
    assert s.posted_re == [gen], "Duplicate IDLE must not post a second callback"
    assert s.fields["nemIdleRetry:Z"] == 1, "Duplicate IDLE must not clear pending nemIdleRetry"
    assert s.fire_re(gen) is True, "Pending retry must survive duplicate IDLE and fire once"
    assert s.fields["nemIdleRetry:Z"] == 0
    assert s.fire_re(gen) is False, "Retry must not fire a second time"

    print("nemidle_retry_test: all 10 scenarios passed")


if __name__ == "__main__":
    main()
