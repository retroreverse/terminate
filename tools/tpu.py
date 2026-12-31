"""Borland Pascal 7.0 TPU/TPL ("TPUQ") parser: code/const blocks with symbolic relocations.

Relocation record (8 bytes): unit-list offset (low byte), type (byte; low nibble = high bits of the unit-list offset), map offset (word), addend (word), fix offset (word).
type bits 7..6 select the map (0 PMAP procedure, 1 CMAP code block, 2 VMAP variables, 3 DMAP typed constants);
bits 5..4 select the field   (0 self-relative word, 1 offset word, 2 segment word, 3 far pointer).
"""

import struct

W = lambda d, o: struct.unpack_from("<H", d, o)[0]


class Reloc:
    __slots__ = "unit map field idx add pos".split()

    def __init__(s, unit, t, idx, add, pos):
        s.unit, s.map, s.field, s.idx, s.add, s.pos = (
            unit,
            t >> 6,
            (t >> 4) & 3,
            idx,
            add,
            pos,
        )

    def __repr__(s):
        return "<%s %s%02X %s+%X @%X>" % (
            s.unit,
            "PCVD"[s.map],
            s.idx // 8,
            ["rel", "ofs", "seg", "ptr"][s.field],
            s.add,
            s.pos,
        )


class Block:
    __slots__ = "idx size code relocs owner".split()


class TPU:
    def __init__(self, d):
        assert d[:4] == b"TPUQ", d[:4]
        self.d = d
        h = {k: W(d, k) for k in range(8, 0x32, 2)}
        self.h = h
        self.procs = []  # (code block index, offset)
        for p in range(h[0x0C], h[0x0E], 8):
            self.procs.append((W(d, p + 4), W(d, p + 6)))
        self.uses = {}
        p = h[0x16]
        while p < h[0x18]:
            n = d[p + 4]
            self.uses[p - h[0x16]] = d[p + 5 : p + 5 + n].decode("latin1").upper()
            p += n + 5
        q = h[8]
        self.name = d[q + 4 : q + 4 + d[q + 3]].decode("latin1").upper()
        # symbol part ends at h[1C]/h[1E]; code image follows on the next paragraph
        r = lambda x: (x + 15) & ~15
        cs, ds, cr, dr = h[0x22], h[0x24], h[0x26], h[0x28]
        c0 = r(h[0x1E])
        d0 = r(c0 + cs)
        r0 = r(d0 + ds)
        q0 = r(r0 + cr)
        self.end = r(q0 + dr)
        self.code = self._blocks(h[0x0E], h[0x10], c0, r0)
        self.const = self._blocks(h[0x10], h[0x12], d0, q0)
        self.vars = [W(d, p + 2) for p in range(h[0x12], h[0x14], 8)]

    def _blocks(self, a, b, body, rel):
        out = []
        d = self.d
        for p in range(a, b, 8):
            B = Block()
            B.idx = (p - a) // 8
            B.size = W(d, p + 2)
            rn = W(d, p + 4)
            B.owner = W(d, p + 6)
            B.code = d[body : body + B.size]
            body += B.size
            B.relocs = []
            for q in range(rel, rel + rn, 8):
                u, t, i, ad, pos = struct.unpack_from("<BBHHH", d, q)
                B.relocs.append(Reloc(self.uses[u | (t & 15) << 8], t, i, ad, pos))
            rel += rn
            out.append(B)
        return out


def load(path):
    return TPU(open(path, "rb").read())


def load_tpl(path):
    d = open(path, "rb").read()
    out = {}
    p = 0
    while p < len(d) and d[p : p + 4] == b"TPUQ":
        t = TPU(d[p:])
        out[t.name] = t
        p += t.end
    return out


if __name__ == "__main__":
    import sys

    for f in sys.argv[1:]:
        for n, t in load_tpl(f).items():
            print(
                n,
                "procs",
                len(t.procs),
                "code",
                sum(b.size for b in t.code),
                "blocks",
                len(t.code),
                "const",
                [b.size for b in t.const],
                "vars",
                t.vars,
                "uses",
                list(t.uses.values()),
            )
