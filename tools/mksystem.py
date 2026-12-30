"""Derive the author's Run-Time Library variant from the stock TURBO.TPL.

The program was linked with a System unit that differs from Borland's in two ways only: the longint
multiply / divide / shift helpers have no 80386 path, and the copyright text is overwritten.  Borland's
RTL source is not available here, so the variant is made at library level: the `cmp Test8086,2 / jb / ... /
retf` blocks are taken out of the SYSTEM code blocks in TURBO.TPL, with entry points, relocations and block
sizes adjusted.  This happens before linking; TPC then links the result like any other library."""

import pathlib
import struct
import sys

HDR = 0x1770
JUNK = b"3ljk34l34ll345j345l345j53l47lkjl234333"


def align(x):
    return (x + 15) & ~15


def build(src):
    b = bytearray(pathlib.Path(src).read_bytes())
    end = b.find(b"TPUQ", 4)
    u = bytearray(b[:end])
    rest = bytes(b[end:])
    W = lambda p: struct.unpack_from("<H", u, p)[0]
    procs, blk, cst = W(0xC), W(0xE), W(0x10)
    csz, dsz, rsz = W(0x22), W(0x24), W(0x26)
    c0 = align(W(0x1E))
    d0 = align(c0 + csz)
    r0 = align(d0 + dsz)
    r1 = align(r0 + rsz)
    code = bytes(u[c0 : c0 + csz])
    data = bytes(u[d0 : d0 + dsz])
    rel = bytes(u[r0 : r0 + rsz])
    tail = bytes(u[r1:])
    o = r = 0
    B = []
    for p in range(blk, cst, 8):
        _, n, m, _ = struct.unpack_from("<4H", u, p)
        B.append(
            [
                p,
                bytearray(code[o : o + n]),
                [list(struct.unpack_from("<4H", rel, r + k)) for k in range(0, m, 8)],
            ]
        )
        o += n
        r += m
    assert o == csz and r == rsz
    B[0][1][:] = B[0][1].replace(b"Portions Copyright (c) 1983,92 Borland", JUNK)
    info = []
    for i, (p, c, R) in enumerate(B):
        q = 0
        while True:
            q = c.find(b"\x80\x3e", q)
            if q < 0:
                break
            # 80 3E xx xx 02 72 disp8  386-code  CB
            if (
                c[q + 4] == 2
                and c[q + 5] == 0x72
                and b"\x66" in c[q + 7 : q + 12]
                and c[q + 6 + c[q + 6]] == 0xCB
            ):
                n = 7 + c[q + 6]
                info.append((i, q, n))
                del c[q : q + n]
                R[:] = [
                    x if x[3] < q else x[:3] + [x[3] - n]
                    for x in R
                    if not q <= x[3] < q + n
                ]
                for e in range(procs, blk, 8):
                    if W(e + 4) == i * 8 and W(e + 6) > q:
                        struct.pack_into("<H", u, e + 6, W(e + 6) - n)
            else:
                q += 2
        struct.pack_into("<HH", u, p + 2, len(c), 8 * len(R))
    code = b"".join(bytes(x[1]) for x in B)
    rel = b"".join(struct.pack("<4H", *x) for y in B for x in y[2])
    struct.pack_into("<H", u, 0x22, len(code))
    struct.pack_into("<H", u, 0x26, len(rel))
    pad = lambda x: x + bytes(align(len(x)) - len(x))
    return pad(bytes(u[: W(0x1E)])) + pad(code) + pad(data) + pad(
        rel
    ) + tail + rest, info


if __name__ == "__main__":
    t, info = build(sys.argv[1])
    pathlib.Path(sys.argv[2]).write_bytes(t)
    print(len(t), info)
