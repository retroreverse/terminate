#!/usr/bin/env python3
"""Build Terminate 3.00 with TPC, TASM and a named overlay linker."""

import sys, os, json, struct, shutil, hashlib, argparse, collections, re, multiprocessing
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__))
if (
    not os.environ.get("VIRTUAL_ENV")
    and sys.prefix == sys.base_prefix
    and Path(HERE + "/.venv/bin/python").exists()
):
    os.execv(
        HERE + "/.venv/bin/python",
        [HERE + "/.venv/bin/python", __file__, *sys.argv[1:]],
    )
sys.path.insert(0, HERE + "/tools")
import iced_x86 as ix, compiler as tc, relink, release
from timg import Img
from sysid import sysid, objects

SRC = HERE + "/src"
OUT = HERE + "/build/out"
SYS0, VAR0 = 0x2292, 0x22E2
MAN = json.loads((tc.SRC / "manifest.json").read_text())
K = MAN["link"]
EXTRA = {u: bytes.fromhex(v) for u, v in K["extra"].items()}
ROUTINES = {
    n.upper(): (u, r[0])
    for u, m in MAN["units"].items()
    for n, r in m["routines"].items()
}
IMPORTS = {n.upper(): v for n, v in MAN["imports"].items()}
ENTRIES = {
    u: [MAN["units"][u]["routines"][n][0] for n in names]
    for u, names in K["entries"].items()
}
ID2SEG, DG = relink.layout(K["order"], K["sizes"], ENTRIES, EXTRA)


def offval(x):
    return (
        x.memory_displacement
        if any(x.op_kind(k) == ix.OpKind.MEMORY for k in range(x.op_count))
        else x.immediate(x.op_count - 1)
    ) & 0xFFFF


DOSN = {
    "DOSVERSION": 0,
    "GETDATE": 5,
    "SETDATE": 0x27,
    "GETTIME": 0x3B,
    "SETTIME": 0x60,
    "GETCBREAK": 0x77,
    "SETCBREAK": 0x89,
    "DISKFREE": 0x98,
    "DISKSIZE": 0xB1,
    "GETFATTR": 0xCC,
    "SETFATTR": 0xF0,
    "GETFTIME": 0x10E,
    "SETFTIME": 0x135,
    "FINDFIRST": 0x154,
    "FINDNEXT": 0x192,
    "UNPACKTIME": 0x1D0,
    "PACKTIME": 0x214,
    "GETINTVEC": 0x24C,
    "SETINTVEC": 0x264,
    "FSEARCH": 0x277,
    "FEXPAND": 0x2E0,
    "FSPLIT": 0x3A9,
    "GETENV": 0x40D,
    "EXEC": 0x47B,
    "DOSEXITCODE": 0x50F,
    "MSDOS": 0x514,
    "INTR": 0x51F,
    "SWAPVECTORS": 0x57C,
}


def farptr(uid, off):
    """link address of a routine: segment:offset, through the overlay stub for overlaid units"""
    seg = ID2SEG[uid]
    if uid in ENTRIES:
        return seg, 32 + 5 * ENTRIES[uid].index(off)
    return seg, off


def unit(uid):
    man = MAN["units"][uid]
    sysm = MAN["system"]
    wd = tc.application(uid, MAN["profiles"].get(uid))
    mp = open(wd + "/m.map", encoding="latin-1").read()
    m = Img(wd + "/m.exe")
    im = m.img
    segs = {
        n.upper(): int(x, 16) // 16
        for x, n in re.findall(
            r"^ ([0-9A-F]{5})H [0-9A-F]{5}H [0-9A-F]{5}H (\S+)\s+CODE", mp, re.M
        )
    }
    pub = {}
    for s, o, n in re.findall(r"([0-9A-F]{4}):([0-9A-F]{4})\s+(\S+)", mp):
        pub.setdefault((int(s, 16), int(o, 16)), n.upper())
    OP, OV = objects(open(wd + "/M.PAS").read(), im, pub, MAN["objects"])
    pub.update(OP)
    ss = segs["SYSTEM"]
    sysc = im[ss * 16 :]
    seg = segs[uid.upper()[:8]]
    c = im[seg * 16 :]
    rel = {r - seg * 16 for r in m.rel if r >= seg * 16}
    near = {c: man["routines"][n][0] for c, n in man["near"]}
    near.update(man["interior"])
    out = []
    err = []
    tset = set(man.get("tset", ()))
    tab = dict(map(tuple, man.get("tab", ())))
    offs = set(man.get("offs", ()))
    dg = (
        int(
            re.search(
                r"^ ([0-9A-F]{5})H [0-9A-F]{5}H [0-9A-F]{5}H DATA", mp, re.M
            ).group(1),
            16,
        )
        // 16
    )

    def far(s, o):
        if s == ss:
            k = sysm.get(sysid(sysc, o))
            return (ID2SEG["System"], k) if k is not None else None
        n = pub.get((s, o))
        if n is None:
            return None
        if s == segs.get("DOS"):
            return farptr("BorlDos", DOSN[n])
        if n in IMPORTS:
            return farptr(*IMPORTS[n])
        return farptr(*ROUTINES[n]) if n in ROUTINES else None

    for name, (o, e, ca, lo) in man["routines"].items():
        z = e - o
        b = bytearray(c[ca : ca + z])
        fx = set()
        d = o - ca
        pool = bytearray(c[ca - (o - lo) : ca])
        pf = set()
        for r in rel:  # segment of DGROUP kept in the data of an assembler module
            if (
                ca - (o - lo) <= r < ca
                and pool
                and struct.unpack_from("<H", c, r)[0] == dg
            ):
                struct.pack_into("<H", pool, r - ca + o - lo, DG)
                pf.add(r + d)
        prev = []
        ts = name in tset

        def W(p, v):
            struct.pack_into("<H", b, p, v & 0xFFFF)

        def segfix(p, t):
            W(p, t)
            fx.add(o + p)

        try:
            D = ix.Decoder(16, bytes(c[ca : ca + z]), ip=ca)
            if name in man.get("plain", []):
                D.position = z
            while D.position < z:
                if ts and D.ip + d in tab:  # jump table of an assembler routine
                    p = D.ip - ca
                    for i in range(tab[D.ip + d]):
                        W(p + 2 * i, struct.unpack_from("<H", c, ca + p + 2 * i)[0] + d)
                    p += 2 * tab[D.ip + d]
                    D.position = p
                    D.ip = ca + p
                    continue
                x = D.decode()
                p = x.ip - ca
                q = b[p]
                hit = [r for r in range(x.ip, x.ip + x.len) if r in rel]
                if q == 0x9A:
                    t = far(x.far_branch_selector, x.far_branch16)
                    if t is None:
                        raise ValueError(
                            (
                                hex(o + p),
                                pub.get((x.far_branch_selector, x.far_branch16)),
                                x.far_branch_selector == ss,
                                hex(x.far_branch16),
                            )
                        )
                    W(p + 1, t[1])
                    segfix(p + 3, t[0])
                elif q == 0xE8 and x.op0_kind == ix.OpKind.NEAR_BRANCH16:
                    t = near.get(x.near_branch16)
                    if t is None:
                        n = pub.get((seg, x.near_branch16), "")
                        t = ROUTINES[n][1] if n in ROUTINES else None
                    if t is None and ts:
                        t = x.near_branch16 + d  # label inside the assembler module
                    if t is None:
                        raise ValueError("near target %04X" % (o + p))
                    W(p + 1, t - (o + p + 3))
                elif ts and x.ip + d in man.get("fixed", []):
                    pass
                elif ts and x.ip + d in offs:
                    W(p + x.len - 2, offval(x) + d)  # OFFSET of a label of the module
                elif (
                    ts
                    and x.memory_segment == ix.Register.CS
                    and x.memory_displ_size == 2
                ):
                    W(
                        p + D.get_constant_offsets(x).displacement_offset,
                        x.memory_displacement + d,
                    )
                elif (
                    hit
                    and 0xB8 <= q <= 0xBF
                    and struct.unpack_from("<H", c, hit[0])[0] == dg
                ):
                    segfix(hit[0] - ca, DG)  # mov reg,SEG DGROUP
                elif hit:
                    s = struct.unpack_from("<H", c, hit[0])[0]
                    r = hit[0] - ca
                    # offset half of the far pointer: mov di,ofs / mov ax,seg   or   mov ax,ofs / mov dx,seg
                    y = next(
                        (
                            y
                            for y in reversed(prev[-2:])
                            if y[1] == 3 and 0xB8 <= y[2] <= 0xBF
                        ),
                        None,
                    )
                    if q == 0xBA and c[x.ip - 3] != 0xB8 and c[x.ip + 3] == 0xB8:
                        y = (p + 3, 3, 0xB8)  # mov dx,seg / mov ax,ofs
                    if y is None:
                        raise ValueError("segment word %04X" % (o + p))
                    t = far(s, struct.unpack_from("<H", c, ca + y[0] + 1)[0])
                    if t is None:
                        raise ValueError("pointer %04X" % (o + p))
                    W(y[0] + 1, t[1])
                    segfix(r, t[0])
                elif (
                    q == 0xB8
                    and c[x.ip + 3] == 0x50
                    and x.immediate(1) in OV
                    and (
                        c[x.ip + 4 : x.ip + 8] == b"\x31\xc0\x50\x50"
                        or c[x.ip + 4 : x.ip + 6] in (b"\xc4\x7e", b"\x81\xc7")
                    )
                ):
                    W(p + 1, OV[x.immediate(1)])  # VMT offset
                elif q == 0xBF and c[x.ip + 3] == 0x0E:  # mov di,literal / push cs
                    W(p + 1, x.immediate(1) + d)
                prev.append((p, x.len, q))
        except ValueError as v:
            err.append((f"{uid}:{o:04X}", str(v), z))
            continue
        out.append((o, bytes(b), 1, fx))
        if o > lo:
            out.append((lo, bytes(pool), 2, pf))
    return uid, out, err


def library():
    import liblink

    tab = MAN["library"]
    lib = SRC + "/DOSUTI35.PAS"
    parts, errors = liblink.place(lib, OUT + "/lib", tab, ID2SEG, DG)
    if errors:
        raise ValueError(errors)
    for u, p, b, f in parts:
        if u == "System" and p == 0:
            text = (
                Path(SRC + "/SYSTEM.CFG").read_bytes().split(b"copyright=")[1].rstrip()
            )
            assert len(text) == 38
            b = b[:612] + text + b[650:]
        yield u, p, b, 3, f
    for u, p, b, f in liblink.longs(SRC, OUT + "/longs", MAN["longs"]):
        yield u, p, b, 1, f
    for u, p, b, f in liblink.mainprog(
        SRC,
        OUT + "/main",
        farptr,
        liblink.link(lib, OUT + "/lib")[0],
        tab,
        MAN["init"],
        ID2SEG,
        ROUTINES,
    ):
        yield u, p, b, 1, f


def main():
    import liblink

    a = argparse.ArgumentParser()
    a.add_argument("-j", type=int, default=8)
    a.add_argument("--units", action="store_true")
    a.add_argument("--target")
    a.add_argument("--noref", action="store_true")
    a = a.parse_args()
    shutil.rmtree(OUT, ignore_errors=True)
    tc.interfaces()
    with multiprocessing.Pool(a.j) as pool:
        results = pool.map(unit, MAN["units"], 1)
    sizes = K["sizes"]
    code = {u: bytearray(n) for u, n in sizes.items()}
    own = {u: bytearray(n) for u, n in sizes.items()}
    fix = {u: set() for u in sizes}

    def put(u, o, b, k, f):
        if any(own[u][o : o + len(b)]) and code[u][o : o + len(b)] != b:
            raise ValueError((u, o, "overlap"))
        code[u][o : o + len(b)] = b
        own[u][o : o + len(b)] = bytes([k]) * len(b)
        fix[u].update(f)

    for uid, rs, errors in results:
        if errors:
            raise ValueError(errors[:5])
        for x in rs:
            put(uid, *x)
    for x in library():
        put(*x)
    for u, n in sizes.items():
        used = len(own[u].rstrip(b"\0"))
        if (
            len(code[u]) != n
            or (used != n and (used + 15) // 16 * 16 != n)
            or 0 in own[u][:used]
        ):
            raise ValueError(
                (u, "uncovered or oversized segment", own[u].find(0), used, n)
            )
        if a.units:
            print(u, n, collections.Counter(own[u]))
    data, bss = liblink.dgroup(SRC, OUT, OUT + "/dgroup")
    mem = [
        int(x)
        for x in re.search(
            r"\{\$M (\d+),(\d+),(\d+)\}", open(SRC + "/TERMINAT.PAS").read()
        ).groups()
    ]
    out, _, _ = relink.link(
        K["order"], code, fix, ENTRIES, EXTRA, data[:VAR0], K["dgrel"], bss, mem, SYS0
    )
    (tc.OUT / "TERMINAT.EXE").write_bytes(out)
    sha = hashlib.sha256(out).hexdigest()
    print(
        len(MAN["units"]),
        "application units,",
        len(ROUTINES),
        "named blocks,",
        len(out),
        "bytes",
        sha,
    )
    if not a.noref:
        ref = release.reference("3.00", tc.OUT / "installer", a.target)
        (tc.OUT / "REFERENCE.EXE").write_bytes(ref)
        if out != ref:
            print("differences", sum(x != y for x, y in zip(out, ref)))
            return 1
    return int(sha != release.ARCHIVES["3.00"][2])


if __name__ == "__main__":
    sys.exit(main())
