#!/usr/bin/env python3
"""Terminate 1.51 TERMINAT.EXE - reconstruction build.

 1. compile src/*.PAS with the stock Turbo Pascal 7.00 command line compiler (TPC under emu2). Every unit is compiled against
    interface-only copies of the units it uses (generated here from the interface parts), so circular use is no problem;
 2. link the .TPU files (and SYSTEM / DOS / OVERLAY out of TURBO.TPL) with a small re-implementation of the TP7 linker:
    segment layout, smart linking of the run time library, overlay stubs, FBOV payload, fixup tables, MZ header;
 3. compare with the reference EXE, which is opened only after the output is complete. Compiled bytes are never adjusted.
usage: build.py [-j N] [--units]      exit status 0 only if the output is byte-identical and the link had no errors"""

import argparse
import collections
import hashlib
import json
import multiprocessing
import os
import re
import shutil
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE + "/tools")
import release
import tpc
import tpu
from timg import Img

SRC = HERE + "/src"
OUT = HERE + "/build/out"
COMMON = ("TTYPES", "TERMCNST", "TERMVARS")
TC = "tp700"
SHA = release.ARCHIVES["1.51"][2]
TASM = tpc.ROOT + "/toolchains/bc30/BIN/TASM.EXE"
RTLU = ("DOS", "OVERLAY", "SYSTEM")


def rd(n):
    return open(SRC + "/" + n, encoding="latin1", newline="").read()


def strip(t):
    """blank comments (not directives) and string literals"""
    return re.sub(
        r"'(?:[^'\r\n]|'')*'|\{(?!\$)[^}]*\}|\(\*.*?\*\)",
        lambda m: "''" if m.group(0)[0] == "'" else " ",
        t,
        flags=re.S,
    )


HD = re.compile(r"\b(procedure|function)\s+(\w+)\s*(\([^)]*\))?\s*(:\s*\w+)?\s*;", re.I)


def headers(t):
    """routine names in order of first declaration (= PMAP order of the .TPU; inline routines have no entry)"""
    t = strip(t)
    L = []
    for m in HD.finditer(t):
        if t[max(0, m.start() - 1)] in "=:" or re.search(
            r"[=:]\s*$", t[max(0, m.start() - 8) : m.start()]
        ):
            continue
        if re.match(r"\s*inline\b", t[m.end() : m.end() + 40], re.I):
            continue
        n = m.group(2).upper()
        if n not in L:
            L.append(n)
    return L


def iface(t, init):
    i = re.search(r"^implementation", t, re.M).start()
    h = t[:i]
    b = strip(h)
    hs = [
        m.group(0)
        for m in HD.finditer(b)
        if not re.search(r"[=:]\s*$", b[max(0, m.start() - 8) : m.start()])
    ]
    return (
        h
        + "implementation\r\n"
        + "".join(x + "\r\nbegin end;\r\n" for x in hs)
        + ("begin\r\n" if init else "")
        + "end.\r\n"
    )


def link_in(wd, names):
    for n in names:
        d = "%s/%s.TPU" % (wd, n)
        if not os.path.exists(d):
            os.symlink("%s/tpu/%s.TPU" % (OUT, n), d)


def compile_(n, text, to, uses, objs=()):
    wd = "%s/w/%s_%s" % (OUT, to, n)
    os.makedirs(wd)
    open(wd + "/%s.PAS" % n, "w", encoding="latin1", newline="").write(text)
    link_in(wd, uses)
    for o in objs:
        shutil.copy("%s/obj/%s.OBJ" % (OUT, o), wd)
    ok, o = tpc.compile_(wd, n + ".PAS", ("/GS",), TC)
    if ok:
        f = [x for x in os.listdir(wd) if x.upper() == n + ".TPU"][0]
        os.makedirs(OUT + "/" + to, exist_ok=True)
        shutil.copy(wd + "/" + f, "%s/%s/%s.TPU" % (OUT, to, n))
    return n, ok, o[-500:]


def usesof(t):
    return [
        x
        for m in re.finditer(r"^\s*uses\s+([^;]*);", strip(t), re.M | re.I)
        for x in re.findall(r"\w+", m.group(1).upper())
        if x not in RTLU
    ]


def job(a):
    n, k, i = a
    t = rd(n + ".PAS")
    if k == "stub":
        return compile_(n, iface(t, i), "tpu", COMMON)
    return compile_(
        n,
        t,
        "unit",
        list(dict.fromkeys(list(COMMON) + usesof(t))),
        re.findall(r"\{\$L\s+(\w+)", t.upper()),
    )


def asm(n):
    wd = "%s/w/asm_%s" % (OUT, n)
    os.makedirs(wd)
    os.makedirs(OUT + "/obj", exist_ok=True)
    shutil.copy(SRC + "/%s.ASM" % n, wd)
    shutil.copy(TASM, wd + "/TASM.EXE")
    o = tpc.run(
        wd, "TASM.EXE", ["/ML" if ";/ML" in rd(n + ".ASM") else "/MU", n + ".ASM"]
    )
    f = [x for x in os.listdir(wd) if x.upper() == n + ".OBJ"]
    if not f or "**" in o:
        return n, False, o[-900:]
    shutil.copy(wd + "/" + f[0], "%s/obj/%s.OBJ" % (OUT, n))
    return n, True, o


def main_prog(units):
    """the main program's code block: compiled by TPC against the interface-only units, references read from its link map"""
    wd = OUT + "/w/main"
    os.makedirs(wd, exist_ok=True)
    n = "TERMINAT"
    open(wd + "/%s.PAS" % n, "w", encoding="latin1", newline="").write(rd(n + ".PAS"))
    link_in(wd, list(COMMON) + [u["name"] for u in units])
    ok, o = tpc.compile_(wd, n + ".PAS", ("/GD",), TC)
    if not ok:
        raise SystemExit("COMPILE main " + o[-400:])
    f = {x.upper(): wd + "/" + x for x in os.listdir(wd)}
    e = Img(f[n + ".EXE"])
    t = open(f[n + ".MAP"], encoding="latin1").read()
    seg = {
        int(a, 16) // 16: (m.upper(), int(l, 16))
        for a, l, m in re.findall(
            r"\s([0-9A-F]{5})H [0-9A-F]{5}H ([0-9A-F]{5})H (\w+)\s+CODE", t
        )
    }
    pub = {}
    for a, b, m in re.findall(r"^\s*([0-9A-F]{4}):([0-9A-F]{4})\s+(\w+)\s*$", t, re.M):
        pub.setdefault((int(a, 16), int(b, 16)), m.upper())
    z = seg[0][1]
    c = bytearray(e.img[:z])
    R = []
    for p in sorted(x for x in e.rel if x < z):
        o, g = struct.unpack_from("<HH", c, p - 2)
        u = seg[g][0]
        R.append((p, u, o if u in RTLU else pub.get((g, o), "")))
    return c, R


SL = dict(name="SYSLONG", init=None)


def patch_system(s, l):
    """the author's SYSTEM unit: longint helpers without 80386 code (SYSLONG.ASM) and an overwritten copyright text (SYSTEM.CFG)"""
    cfg = dict(
        x.split("=", 1)
        for x in rd("SYSTEM.CFG").splitlines()
        if "=" in x and x[0] != ";"
    )
    names = headers(rd("SYSLONG.PAS"))
    old = s.code[28]
    ob = l.code[l.procs[names.index("LONGMUL") + 1][0] // 8]
    old.code = ob.code
    old.size = ob.size
    old.relocs = []
    for r in ob.relocs:
        assert r.map == 0 and names[r.idx // 8 - 1] == "HALTERROR"
        r.unit = "SYSTEM"
        r.idx = 2 * 8
        old.relocs.append(r)
    for k, n in zip((5, 6, 7, 8), ("LONGMUL", "LONGDIV", "LONGSHR", "LONGSHL")):
        s.procs[k] = (28 * 8, l.procs[names.index(n) + 1][1])
    t = b"Portions Copyright (c) 1983,92 Borland"
    c = s.code[0].code
    assert c.count(t) == 1 and len(cfg["copyright"]) == len(t)
    s.code[0].code = c.replace(t, cfg["copyright"].encode("ascii"))


def link(man):
    S = {}  # name -> TPU of the real units
    for n in COMMON:
        S[n] = tpu.load("%s/tpu/%s.TPU" % (OUT, n))
    for u in man["units"]:
        S[u["name"]] = tpu.load("%s/unit/%s.TPU" % (OUT, u["name"]))
    lib = tpu.load_tpl(tpc.HOMES[TC] + "/TURBO.TPL")
    for n in RTLU:
        S[n] = lib[n]
    patch_system(S["SYSTEM"], tpu.load(OUT + "/unit/SYSLONG.TPU"))
    pn = {u["name"]: headers(rd(u["name"] + ".PAS")) for u in man["units"]}
    RT = ("SYSTEM", "OVERLAY", "DOS")
    errs = []
    # ---- application units: every block in .TPU order (= source order, then the assembler modules)
    addr = {}
    size = {}
    named = {}  # (unit,block) -> offset in the unit's code; unit -> code size; (unit,PMAP index) -> offset
    for u in man["units"]:
        n = u["name"]
        t = S[n]
        o = 0
        if len(t.procs) - 1 != len(pn[n]):
            errs.append((n, "PMAP", len(t.procs) - 1, len(pn[n])))
        for b in t.code:
            addr[n, b.idx] = o
            o += b.size
        size[n] = o
        for i, (b, f) in enumerate(t.procs):
            if b == 0xFFFF:
                continue
            named[n, i] = a = addr[n, b // 8] + f
            if i:
                symbol = pn[n][i - 1]
                if u["routines"].get(symbol) != a:
                    errs.append((n, "routine %s at %04X" % (symbol, a)))
                # Resolve calls using compiled addresses, even on a failed check.
                u["routines"][symbol] = a
            else:
                if u["init"] != a:
                    errs.append((n, "initializer at %04X" % a))
                u["init"] = a
    # ---- smart linking of the run time library: keep the blocks that are reachable
    live = set()
    todo = []

    def want(k):
        if k not in live:
            live.add(k)
            todo.append(k)

    def refs(n, b):
        for r in b.relocs:
            t = S[r.unit]
            i = r.idx // 8
            if r.unit not in RT:
                continue
            if r.map == 0:
                if t.procs[i][0] != 0xFFFF:
                    want((r.unit, "C", t.procs[i][0] // 8))
            else:
                want((r.unit, "PCVD"[r.map], i))

    for n, bi in list(addr):
        refs(n, S[n].code[bi])
    for n in RT:  # initialisation part is always linked
        if S[n].procs[0][0] != 0xFFFF:
            want((n, "C", S[n].procs[0][0] // 8))
    want(("SYSTEM", "C", 0))
    while todo:
        n, k, i = todo.pop()
        if k != "V":
            refs(n, (S[n].code if k == "C" else S[n].const)[i])
    return S, addr, size, live, errs, named, RT


def P16(b, o, v):
    struct.pack_into("<H", b, o, v & 0xFFFF)


def r16(n):
    return (n + 15) & ~15


class Seg:
    """one output segment: bytes, provenance (0 none, 1 application source, 2 run time library, 3 linker) and fixups"""

    def __init__(s, n):
        s.b = bytearray(n)
        s.src = bytearray(n)
        s.fix = set()


def compose(man):
    S, addr, size, live, errs, named, RT = link(man)
    units = man["units"]
    isov = {u["name"] for u in units if u["ovl"]}
    ob = {}
    # --- run time library segments
    for n in RT:
        o = 0
        ob[n] = []
        for b in S[n].code:
            if (n, "C", b.idx) in live:
                ob[n].append((o, b))
                addr[n, b.idx] = o
                o += b.size
        size[n] = o
    # --- data segment: typed constants then variables, in link order
    data = {}
    o = 2
    order = ["TERMCNST", "TERMVARS"] + [u["name"] for u in units] + ["DOS", "OVERLAY"]
    for n in order + ["SYSTEM"]:
        for b in S[n].const:
            if n in RT and (n, "D", b.idx) not in live:
                continue
            data[n, "D", b.idx] = o
            o += b.size
    cend = r16(o)
    o = cend
    for n in order + ["SYSTEM"]:
        for k, z in enumerate(S[n].vars):
            if n in RT and (n, "V", k) not in live:
                continue
            data[n, "V", k] = o
            o += z
    dend = o
    # --- overlay entry points: every routine of an overlaid unit whose far address is used, in declaration order
    used = collections.defaultdict(set)
    for n in [u["name"] for u in units] + list(RT):
        for b in S[n].code:
            if (n, b.idx) in addr:
                for r in b.relocs:
                    if r.map == 0 and r.field and r.unit in isov:
                        used[r.unit].add(r.idx // 8)

    def poff(n, i):
        t = S[n]
        if (n, i) in named:
            return named[n, i]
        bi, of = t.procs[i]
        return addr[n, bi // 8] + of

    ent = {}
    for u in units:
        if not u["ovl"]:
            continue
        n = u["name"]
        ix = used[n] | ({0} if u["init"] is not None else set())
        ent[n] = [named[n, i] for i in sorted(ix)]
    # --- segment addresses: main program, units in link order (overlay stubs for the overlaid ones), run time library, data
    prog = main_prog(units)
    segof = {"TERMINAT": 0}
    p = r16(len(prog[0])) // 16
    order = man["link_order"]
    for n in order:
        segof[n] = p
        p += (r16(32 + 5 * len(ent[n])) if n in isov else r16(size[n])) // 16
    segof["DGROUP"] = DG = p
    for u in units:
        if segof[u["name"]] != u["seg"]:
            errs.append((u["name"], "segment %04X" % segof[u["name"]]))
            break

    def far(n, i):
        o = poff(n, i)
        return segof[n], (0x20 + 5 * ent[n].index(o) if n in isov else o)

    def place(sg, n, at, b, tag):
        c = bytearray(b.code)
        for r in b.relocs:
            i = r.idx // 8
            p = r.pos
            k = "PCVD"[r.map]
            try:
                if r.field == 0:
                    P16(
                        c,
                        p,
                        (poff(r.unit, i) if k == "P" else addr[r.unit, i])
                        + r.add
                        - (at + p + 2),
                    )
                    continue
                g, o = (
                    (DG, 0)
                    if k in "DV" and r.field == 2
                    else far(r.unit, i)
                    if k == "P"
                    else (segof[r.unit], addr[r.unit, i])
                    if k == "C"
                    else (DG, data[r.unit, k, i])
                )
            except (KeyError, ValueError, StopIteration):
                errs.append((n, "unresolved", r))
                continue
            if r.field != 2:
                P16(c, p, o + r.add)
            if r.field >= 2:
                q = p + 2 * (r.field == 3)
                P16(c, q, g)
                sg.fix.add(at + q)
        sg.b[at : at + b.size] = c
        sg.src[at : at + b.size] = bytes([tag]) * b.size

    segs = {}
    for u in units:
        n = u["name"]
        s = segs[n] = Seg(size[n] if u["ovl"] else r16(size[n]))
        s.src[size[n] :] = bytes([3]) * (len(s.b) - size[n])
        for (m, bi), a in addr.items():
            if m == n:
                place(s, n, a, S[n].code[bi], 1)
    for n in RT:
        s = segs[n] = Seg(r16(size[n]))
        s.src[:] = bytes([3]) * len(s.b)
        for a, b in ob[n]:
            place(s, n, a, b, 2)
    dg = segs["DGROUP"] = Seg(cend)
    dg.src[:] = bytes([3]) * cend
    for (n, k, i), a in data.items():
        if k == "D":
            place(dg, n, a, S[n].const[i], 2 if n in RT else 1)
    return segs, errs, ent, dend, data, segof, prog


def output(man):
    """-> (file bytes, provenance), segments, errors"""
    segs, errs, ent, dend, data, segof, (c, R) = compose(man)
    units = man["units"]
    DG = segof["DGROUP"]
    ovl = [u for u in units if u["ovl"]]
    SEGOF.update(segof)
    stubs = {u["name"] for u in ovl}
    img = bytearray(DG * 16 + len(segs["DGROUP"].b))
    src = bytearray(len(img))
    rel = set()

    def put(o, b, s):
        img[o : o + len(b)] = b
        src[o : o + len(b)] = s

    # --- main program
    routines = {u["name"]: u["routines"] for u in units}
    init = {u["name"]: u["init"] for u in units}
    m = Seg(r16(len(c)))
    m.b[: len(c)] = c
    m.src[:] = bytes([3]) * len(m.b)
    m.src[: len(c)] = bytes([1]) * len(c)
    for q, u, o in R:
        if u not in RTLU:
            o = routines[u][o] if o else init[u]
            o = 0x20 + 5 * ent[u].index(o) if u in ent else o
        P16(m.b, q - 2, o)
        P16(m.b, q, segof[u])
        m.fix.add(q)
    segs["TERMINAT"] = m
    mm = [
        int(x)
        for x in re.search(r"\{\$M (\d+),(\d+),(\d+)\}", rd("TERMINAT.PAS")).groups()
    ]
    # --- overlay payload and stubs
    pay = bytearray()
    psrc = bytearray()
    fo = 8
    lk = 0
    hp = 0
    for u in sorted(ovl, key=lambda u: u["seg"]):
        n = u["name"]
        s = segs[n]
        f = sorted(s.fix)
        e = ent[n]
        cs = len(s.b)
        fs = 2 * len(f)
        h = (
            struct.pack("<HHIHHHHH", 0x3FCD, 0, fo, cs, fs, len(e), lk, 0)
            + bytes(14)
            + b"".join(struct.pack("<HHB", 0x3FCD, x, 0) for x in e)
        )
        h += bytes(-len(h) & 15)
        put(u["seg"] * 16, h, bytes([3]) * len(h))
        pay += s.b + struct.pack("<%dH" % len(f), *f)
        psrc += s.src + bytes(x for q in f for x in (s.src[q],) * 2)
        fo += cs + fs
        lk = u["seg"]
        hp = max(hp, (r16(cs) + r16(fs)) // 16)
    d = segs["DGROUP"]
    a = data["SYSTEM", "D", 0]
    P16(d.b, a, lk)
    P16(d.b, a + 2, hp)  # OvrCodeList, OvrHeapSize
    for n, s in segs.items():
        if n in stubs:
            continue
        put(segof[n] * 16, s.b, s.src)
        rel |= {segof[n] * 16 + x for x in s.fix}
    # --- MZ header
    R = []
    base = sorted(segof[n] for n in segs if n not in stubs)
    for x in sorted(rel):
        g = [b for b in base if b * 16 <= x][-1]
        R.append((x - g * 16, g))
    hs = r16(0x1C + 4 * len(R))
    n = hs + len(img)
    ss = DG + r16(dend) // 16
    dyn = (r16(dend) - len(d.b) + mm[0]) // 16
    H = struct.pack(
        "<14H",
        0x5A4D,
        n % 512,
        (n + 511) // 512,
        len(R),
        hs // 16,
        dyn + mm[1] // 16 + hp,
        dyn + mm[2] // 16 + hp,
        ss,
        mm[0],
        0,
        0,
        0,
        0x1C,
        0,
    ) + b"".join(struct.pack("<HH", *r) for r in R)
    H += bytes(hs - len(H))
    fb = b"FBOV" + struct.pack("<I", len(pay))
    out = H + img + fb + pay
    osrc = bytes([3]) * len(H) + src + bytes([3]) * 8 + psrc
    out += TRAILER
    osrc += bytes([3]) * len(TRAILER)
    return (bytes(out), bytes(osrc)), segs, errs


TRAILER = (
    b"\xeb" + bytes(608)
)  # behind the overlay data; not produced by the TP linker, brings the file to 1,103,000 bytes
SEGOF = {}
NAMES = ("unaccounted", "application source", "run time library", "linker/header")


def report(man, ref, F, segs, errs, A):
    out, src = F
    c = collections.Counter(src)
    n = len(out)
    if A.units:
        for k, s in sorted(segs.items(), key=lambda x: x[0]):
            z = collections.Counter(s.src)
            print("%-9s %6d bytes  source %6d  library %5d" % (k, len(s.b), z[1], z[2]))
    code = collections.Counter()
    for k, s in segs.items():
        if k != "DGROUP":
            code.update(s.src)
    t = sum(code.values())
    print(
        "code segments: %d bytes; application source %d (%.2f%%), run time library %d"
        % (t, code[1], 100 * code[1] / t, code[2])
    )
    print(
        "named routines: %d in %d units"
        % (sum(len(u["routines"]) for u in man["units"]), len(man["units"]))
    )
    if ref is None:
        print(
            "whole file: %d bytes (noref): " % n
            + ", ".join(
                "%s %d (%.2f%%)" % (NAMES[k], c[k], 100 * c[k] / n) for k in (1, 2, 3, 0)
            )
        )
        h = hashlib.sha256(out).hexdigest()
        ok = h == SHA
        print("sha256", h, "IDENTICAL (noref)" if ok else "DIFFERS (noref)")
        return 0 if ok and not errs else 1
    r = ref.d
    bad = [i for i in range(min(n, len(r))) if out[i] != r[i]]
    print(
        "whole file: %d bytes (reference %d): " % (n, len(r))
        + ", ".join(
            "%s %d (%.2f%%)" % (NAMES[k], c[k], 100 * c[k] / n) for k in (1, 2, 3, 0)
        )
    )
    print(
        "differing bytes: %d%s"
        % (
            len(bad) + abs(n - len(r)),
            " first at %s" % [hex(x) for x in bad[:8]] if bad else "",
        )
    )
    if bad and A.units:
        hs = ref.hs
        I = collections.Counter()
        for x in bad:
            k = "header" if x < hs else "image" if x < ref.end else "fbov"
            if k == "image":
                k = max(
                    (v for v in SEGOF.items() if v[1] * 16 <= x - hs),
                    key=lambda v: v[1],
                )[0]
            elif k == "fbov":
                k = max(
                    ((o.fo, "%04X" % o.seg) for o in ref.ov if o.fo <= x - ref.fb),
                    default=(0, "fbov"),
                )[1]
            I[k] += 1
        print("by segment", dict(I))
    h = hashlib.sha256(out).hexdigest()
    ok = out == r and h == SHA
    print("sha256", h, "IDENTICAL" if ok else "DIFFERS")
    return 0 if ok and not errs else 1


def main():
    A = argparse.ArgumentParser()
    A.add_argument("-j", type=int, default=12)
    A.add_argument("--units", action="store_true")
    A.add_argument("--target")
    A.add_argument("--nocompile", action="store_true")
    A.add_argument("--noref", action="store_true")
    A = A.parse_args()
    man = json.load(open(SRC + "/manifest.json"))
    expected = (
        {u["name"].upper() for u in man["units"]}
        | set(COMMON)
        | {"SYSLONG", "TERMINAT"}
    )
    actual = {f[:-4] for f in os.listdir(SRC) if f.endswith(".PAS")}
    if actual != expected:
        raise SystemExit(
            "Pascal units disagree with manifest: " + str(sorted(actual ^ expected))
        )
    for unit in man["units"]:
        unit["name"] = unit["name"].upper()
        unit["routines"] = {key.upper(): val for key, val in unit["routines"].items()}
    man["link_order"] = [name.upper() for name in man["link_order"]]
    if len(set(man["link_order"])) != len(man["link_order"]) or set(
        man["link_order"]
    ) != {u["name"] for u in man["units"]} | set(RTLU):
        raise SystemExit("Missing or duplicate unit in link order")
    if not A.nocompile:
        shutil.rmtree(OUT, 1)
        os.makedirs(OUT + "/tpu")
        for n in COMMON:
            r = compile_(n, rd(n + ".PAS"), "tpu", COMMON[: COMMON.index(n)])
            if not r[1]:
                print("COMPILE", n, r[2])
                return 2
        with multiprocessing.Pool(A.j) as P:
            R = P.map(asm, [f[:-4] for f in os.listdir(SRC) if f.endswith(".ASM")], 1)
            bad = [r for r in R if not r[1]]
            if not bad:
                R = P.map(
                    job,
                    [
                        (u["name"], "stub", u["init"] is not None)
                        for u in man["units"] + [SL]
                    ],
                    1,
                )
                bad = [r for r in R if not r[1]]
            if not bad:
                R = P.map(job, [(u["name"], "unit", 0) for u in man["units"] + [SL]], 1)
                bad = [r for r in R if not r[1]]
        for r in bad:
            print("COMPILE", r[0], r[2])
        if bad:
            return 2
    F, segs, errs = output(man)
    with open(OUT + "/TERMINAT.EXE", "wb") as exe:
        exe.write(F[0])
    if A.noref:
        ref = None
    else:
        reference = release.reference("1.51", HERE + "/build/installer", A.target)
        with open(OUT + "/REFERENCE.EXE", "wb") as ref_file:
            ref_file.write(reference)
        ref = Img(OUT + "/REFERENCE.EXE")
    for e in errs[:40]:
        print("LINK", *e)
    return report(man, ref, F, segs, errs, A)


if __name__ == "__main__":
    sys.exit(main())
