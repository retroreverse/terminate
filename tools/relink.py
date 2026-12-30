"""The linker's own structures, computed from what was compiled (no byte of the reference file is read here):
MZ header, relocation table, overlay stub segments, FBOV header, fixup lists, file offsets, OvrCodeList / OvrHeapSize."""

import struct

para = lambda n: (n + 15) // 16


def layout(order, size, entries, extra):
    """segment number of every unit, in link order; extra: {unit: bytes of an anonymous segment in front of it}"""
    p = 0
    S = {}
    for u in order:
        if u in extra:
            S["*" + u] = p
            p += para(len(extra[u]))
        S[u] = p
        p += para(32 + 5 * len(entries[u]) if u in entries else size[u])
    return S, p


def link(order, code, fix, entries, extra, data, dgrel, bss_end, mem, varend):
    """order: units in segment order; code/fix: unit -> bytes / set of relocated words; entries: overlay unit -> code offsets of its stub
    entries; data: initialized part of DGROUP; dgrel: [[owner unit, [offset of a segment word in DGROUP ..]]]; mem: (stack,heapmin,heapmax)"""
    S, dg = layout(order, {u: len(c) for u, c in code.items()}, entries, extra)
    ov = [u for u in order if u in entries]
    own = dict(dgrel)
    # overlay file
    fb = b""
    pos = {}
    for u in ov:
        pos[u] = 8 + len(fb)
        fb += code[u] + b"".join(struct.pack("<H", f) for f in sorted(fix[u]))
    fbov = b"FBOV" + struct.pack("<L", len(fb)) + fb
    im = bytearray(dg * 16)
    prev = 0
    for u in order:
        a = S[u] * 16
        if u in extra:
            b = S["*" + u] * 16
            im[b : b + len(extra[u])] = extra[u]
        if u in entries:
            h = struct.pack(
                "<HHLHHHH",
                0x3FCD,
                0,
                pos[u],
                len(code[u]),
                2 * len(fix[u]),
                len(entries[u]),
                prev,
            )
            prev = S[u]
            t = h.ljust(32, b"\0") + b"".join(
                b"\xcd\x3f" + struct.pack("<HB", e, 0) for e in entries[u]
            )
            im[a : a + len(t)] = t
        else:
            im[a : a + len(code[u])] = code[u]
    d = bytearray(data)
    heap = para(max(len(code[u]) + 2 * len(fix[u]) for u in ov))
    struct.pack_into("<2H", d, varend, prev, heap)
    d += bytes(para(len(d)) * 16 - len(d))
    im += d
    # relocation table: unit by unit, code first, then the pointers in its typed constants / VMTs
    rel = []
    for u in order:
        if u not in entries:
            rel += [(f, S[u]) for f in sorted(fix[u])]
        rel += [(f, dg) for f in own.get(u, ())]
    hd = para(0x1C + 4 * len(rel))
    n = hd * 16 + len(im)
    stack, hmin, hmax = (para(x) for x in mem)
    ss = dg + para(bss_end)
    mn = ss + stack - para(len(im)) + hmin + heap
    mz = struct.pack(
        "<2s13H",
        "MZ".encode(),
        n % 512,
        (n + 511) // 512,
        len(rel),
        hd,
        mn,
        mn - hmin + hmax,
        ss,
        mem[0],
        0,
        0,
        0,
        0x1C,
        0,
    )
    mz += b"".join(struct.pack("<2H", o, s) for o, s in rel)
    return mz.ljust(hd * 16, b"\0") + bytes(im) + fbov, S, dg
