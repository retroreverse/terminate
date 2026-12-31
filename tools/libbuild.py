"""Compile the third-party library source (Async Professional 1.12, procedural units) with the application's compiler."""

import os, shutil, glob
import tpc

A = os.environ.get(
    "APRO_SRC", os.path.join(tpc.ROOT, "toolkits", "ASYNC-PRO-1.12", "src")
)
UNITS = [
    "APCOM",
    "APUART",
    "APFOSSIL",
    "APDIGI14",
    "APINT14",
    "APXMODEM",
    "APYMODEM",
    "APZMODEM",
    "APKERMIT",
    "APASCII",
    "APMODEM",
]


def build(w):
    """-> list of tpu paths"""
    shutil.rmtree(w, 1)
    os.makedirs(w)
    for f in glob.glob(A + "/FILES[1-5]/*"):
        if f.lower().endswith((".pas", ".inc", ".obj", ".pa1", ".pa2", ".pa3", ".asm")):
            shutil.copy(f, os.path.join(w, os.path.basename(f).upper()))
    p = os.path.join(w, "APDEFINE.INC")
    t = open(p, encoding="latin1").read()
    for a in ("UseInt14", "UseFossil", "UseDigi14"):
        assert "{.$DEFINE " + a + "}" in t
        t = t.replace("{.$DEFINE " + a + "}", "{$DEFINE " + a + "}")
    open(p, "w", encoding="latin1", newline="").write(t)
    for u in UNITS:
        ok, o = tpc.compile_(w, u + ".PAS", ("/M", "/$D-", "/$L-", "/$S-"), "tp700")
        if not ok:
            print("library unit", u, "not compiled:", o.strip().splitlines()[-1][:100])
    return sorted(glob.glob(w + "/*.tpu"))


HAND = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src")


def rtl(w):
    """the author's TURBO.TPL: Borland's units, SYSTEM with longint helpers that have no 80386 path (src/SYSLONG.ASM) and with
    the copyright text typed over (src/SYSTEM.CFG).  -> {name: unit}"""
    import tpu

    T = tpu.load_tpl(os.path.join(tpc.HOMES["tp700"], "TURBO.TPL"))
    s = T["SYSTEM"]
    shutil.rmtree(w, 1)
    os.makedirs(w)
    for f in ("SYSLONG.ASM", "SYSLONG.PAS"):
        shutil.copy(os.path.join(HAND, f), w)
    ok, o = tpc.assemble(w, "SYSLONG")
    assert ok, o
    ok, o = tpc.compile_(w, "SYSLONG.PAS", ("/B",), "tp700")
    assert ok, o
    l = tpu.load(os.path.join(w, "syslong.tpu"))
    b = l.code[l.procs[1][0] // 8]
    old = s.code[28]
    old.code, old.size, old.relocs = b.code, b.size, []
    for r in b.relocs:
        assert r.map == 0 and r.idx == 5 * 8
        r.unit = "SYSTEM"
        r.idx = 2 * 8
        old.relocs.append(r)  # HaltError
    for k in range(4):
        s.procs[5 + k] = (
            28 * 8,
            l.procs[1 + k][1],
        )  # LongMul, LongDiv, LongShr, LongShl
    c = dict(
        x.rstrip().split("=", 1)
        for x in open(os.path.join(HAND, "SYSTEM.CFG"))
        if x[0] != ";" and "=" in x
    )["copyright"].encode()
    t = b"Portions Copyright (c) 1983,92 Borland"
    assert s.code[0].code.count(t) == 1 and len(c) == len(t)
    s.code[0].code = s.code[0].code.replace(t, c)
    return T
