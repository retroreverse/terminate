"""Relocate blocks linked by Turbo Pascal and compile the main program."""

import re, os, struct, shutil
import iced_x86 as ix, compiler as tc
from timg import Img

LIBS = {"BorlDos": "DOS", "BorlOver": "OVERLAY", "System": "SYSTEM"}
NB = ix.OpKind.NEAR_BRANCH16
SYSR = (0xEAF, 0xF72)


def longs(d, wd, longs):
    os.makedirs(wd)
    shutil.copy(d + "/DOSUTI36.PAS", wd + "/SYSL.PAS")
    tc.assemble(wd, "SYSLONG")
    ok, log = tc.compile(wd, "SYSL.PAS", "/GD /$G+")
    if not ok:
        raise RuntimeError(log[-300:])
    mp = open(wd + "/sysl.map", encoding="latin-1").read()
    im = Img(wd + "/sysl.exe").img
    P = {
        longs[n]: int(s, 16) * 16 + int(o, 16)
        for s, o, n in re.findall(r"([0-9A-F]{4}):([0-9A-F]{4})\s+(\w+)", mp)
        if n in longs
    }
    SYSX = set(longs.values()) - {longs["HaltError"]}
    a = P[SYSR[0]]
    n = SYSR[1] - SYSR[0]
    b = bytearray(im[a : a + n])
    if any(P[o] - a != o - SYSR[0] for o in SYSX):
        raise RuntimeError("layout")
    for x in ix.Decoder(16, bytes(b), ip=a):
        q = x.ip - a
        if b[q] == 0xE9:
            t = {v: k for k, v in P.items()}[x.near_branch16]
            struct.pack_into("<H", b, q + 1, (t - (SYSR[0] + q + 3)) & 0xFFFF)
    return [("System", SYSR[0], bytes(b), set())]


def link(src, wd):
    shutil.rmtree(wd, ignore_errors=True)
    os.makedirs(wd)
    shutil.copy(src, wd + "/LIB.PAS")
    ok, log = tc.compile(wd, "LIB.PAS", "/GP /$G+ /$X+")
    if not ok:
        raise RuntimeError(log[-300:])
    mp = open(wd + "/lib.map", encoding="latin-1").read()
    m = Img(wd + "/lib.exe")
    S = {}
    for a, b, n in re.findall(
        r"^ ([0-9A-F]{5})H ([0-9A-F]{5})H [0-9A-F]{5}H (\S+)\s+(?:CODE|DATA)", mp, re.M
    ):
        S[n.upper()] = (int(a, 16), int(b, 16) + 1)
    segs = {u: bytes(m.img[S[n][0] : S[n][1]]) for u, n in LIBS.items()}
    return (
        segs,
        {S[n][0] // 16: u for u, n in LIBS.items()},
        S["DATA"][0] // 16,
        {
            u: {r - S[n][0] for r in m.rel if S[n][0] <= r < S[n][1]}
            for u, n in LIBS.items()
        },
    )


def dgroup(d, out, wd):
    """DGROUP.PAS linked with the globals unit -> (initialized part of the data segment, size of the data segment)"""
    shutil.rmtree(wd, ignore_errors=True)
    os.makedirs(wd)
    shutil.copy(d + "/DOSUTI37.PAS", wd + "/DGROUP.PAS")
    for n in ("ttypes", "termcnst", "termvars"):
        os.symlink(
            f"{out}/{n.upper()}.TPU"
            if os.path.exists(f"{out}/{n.upper()}.TPU")
            else f"{out}/{n}.tpu",
            f"{wd}/{n}.tpu",
        )
    ok, log = tc.compile(wd, "DGROUP.PAS", "/GP /M-")
    if not ok:
        raise RuntimeError(log[-300:])
    a, n = re.search(
        r"^ ([0-9A-F]{5})H [0-9A-F]{5}H ([0-9A-F]{5})H DATA",
        open(wd + "/dgroup.map", encoding="latin-1").read(),
        re.M,
    ).groups()
    return Img(wd + "/dgroup.exe").img[int(a, 16) :], int(n, 16)


def toks(c):
    L = []
    D = ix.Decoder(16, c, ip=0)
    for x in D:
        b = bytearray(c[x.ip : x.ip + x.len])
        co = D.get_constant_offsets(x)
        f = []
        if b[0] == 0x9A:
            f = [1, 3]
        elif x.op_count and x.op0_kind == NB and (b[0] in (0xE8, 0xE9) or b[0] == 0x0F):
            f = [x.len - 2]
        else:
            if co.has_displacement and co.displacement_size == 2:
                f.append(co.displacement_offset)
            if co.has_immediate and co.immediate_size == 2:
                f.append(co.immediate_offset)
        for p in f:
            b[p : p + 2] = b"\0\0"
        L.append((x.ip, x.len, bytes(b), f))
    return L


class Map:
    def __init__(s, pieces):
        s.p = {
            u: sorted((l, l + t1 - t0, t0) for t0, t1, l in v)
            for u, v in pieces.items()
        }

    def __call__(s, u, o):
        for a, b, t in s.p[u]:
            if a <= o < b:
                return o - a + t
        return None


def place(src, wd, tab, ID2SEG, DG):
    segs, par, dg, rel = link(src, wd)
    M = Map(tab["pieces"])
    lim, dc, dv = tab["data"]
    data = lambda k: k + (dc if k < lim else dv)
    sym = dict(map(tuple, tab["sym"]))
    out = []
    err = []
    for u, c in segs.items():
        fx = dict(map(tuple, tab["fix"][u]))
        for t0, t1, l0 in tab["pieces"][u]:
            b = bytearray(c[l0 : l0 + t1 - t0])
            seen = set()
            for p in range(len(b) - 1):
                k = struct.unpack_from("<H", c, l0 + p)[0]
                q = fx.get(t0 + p)
                v = None
                if l0 + p in rel[u]:
                    v = DG if k == dg else ID2SEG.get(par.get(k))
                    seen.add(t0 + p)
                elif q == "f":
                    v = M(par.get(struct.unpack_from("<H", c, l0 + p + 2)[0]), k)
                elif q == "c":
                    v = M(u, k)
                elif q == "d":
                    v = data(k)
                elif q == "r":
                    z = (l0 + p + 2 + k) & 0xFFFF
                    v = M(u, z)
                    v = sym.get(z) if v is None and u == "System" else v
                    v = None if v is None else (v - (t0 + p + 2)) & 0xFFFF
                else:
                    continue
                if v is None:
                    err.append((u, t0 + p, "unmapped"))
                    continue
                struct.pack_into("<H", b, p, v)
            out.append(
                (
                    u,
                    t0,
                    bytes(b),
                    {t0 + r - l0 for r in rel[u] if l0 <= r < l0 + t1 - t0},
                )
            )
    return out, err


def mainprog(d, wd, farptr, lib, tab, init, segments, routines):
    """Compile startup against interface units with the same initialization order."""
    os.makedirs(wd)
    tc.copy_pascal(tc.SRC / "TERMINAT.PAS", wd)
    src = open(wd + "/TERMINAT.PAS").read()
    U = [
        u
        for u in re.findall(r"\w+", re.search(r"uses\s+([^;]+);", src)[1])
        if u not in ("Overlay", "Dos")
    ]
    names = {u.upper()[:8]: u for u in segments}
    names.update(DOS="BorlDos", OVERLAY="BorlOver")
    for u in U:
        decl = "procedure RunTerminate;\n" if u == "TermMain" else ""
        body = "procedure RunTerminate; begin b:=2 end;\n" if decl else ""
        start = "begin b:=1\n" if names[u.upper()] in init else ""
        text = f"{{$F+,O+,G+}}\nunit {u};\ninterface\n{decl}var b:byte;\nprocedure P;\nimplementation\nprocedure P; begin b:=1 end;\n{body}{start}end.\n"
        open(f"{wd}/{u.upper()}.PAS", "w", newline="").write(text.replace("\n", "\r\n"))
    ok, log = tc.compile(wd, "TERMINAT.PAS", "/GP /M")
    if not ok:
        raise RuntimeError(log[-400:])
    mp = open(wd + "/terminat.map", encoding="latin-1").read()
    m = Img(wd + "/terminat.exe")
    S = {
        int(a, 16) // 16: names[n.upper()]
        for a, b, n in re.findall(
            r"^ ([0-9A-F]{5})H ([0-9A-F]{5})H [0-9A-F]{5}H (\S+)\s+CODE", mp, re.M
        )
    }
    pub = {
        (int(s, 16), int(o, 16)): n.upper()
        for s, o, n in re.findall(r"([0-9A-F]{4}):([0-9A-F]{4})\s+(\S+)", mp)
    }
    M = Map(tab["pieces"])
    sy = toks(lib["System"][:0x400])
    key = lambda L, i: [z[2] for z in L[i : i + 12]]

    def entry(
        c,
    ):  # run-time entry point with the same instructions in the library image
        k = key(toks(bytes(c[:120])), 0)
        r = [z[0] for i, z in enumerate(sy) if key(sy, i) == k]
        assert len(r) == 1
        return M("System", r[0])

    im = m.img
    ss = next(k for k, v in S.items() if v == "System") * 16
    n = min(k for k in S if k) * 16
    b = bytearray(im[:n])
    fx = set()
    for x in ix.Decoder(16, bytes(im[:n]), ip=0):
        if b[x.ip] == 0x9A:
            s, o = x.far_branch_selector, x.far_branch16
            u = S[s]
            if u == "System":
                t = (segments["System"], entry(im[ss + o :]) if o else 0)
            else:
                name = pub.get((s, o))
                t = farptr(*routines[name]) if name in routines else farptr(u, init[u])
            struct.pack_into("<2H", b, x.ip + 1, t[1], t[0])
            fx.add(x.ip + 3)
        if x.mnemonic == ix.Mnemonic.CALL and x.ip > 0x99 and u == "System":
            break
    return [("Terminat", 0, bytes(b), fx)]
