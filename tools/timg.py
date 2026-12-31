"""Terminate EXE image model: MZ + FBOV overlay parsing (read-only)."""

import struct


class Ov:
    pass


class Img:
    def __init__(s, path):
        s.path = path
        d = s.d = open(path, "rb").read()
        s.h = h = struct.unpack("<14H", d[:28])
        s.end = h[2] * 512 - (512 - h[1] if h[1] else 0)
        s.hs = h[4] * 16
        s.img = d[s.hs : s.end]
        s.relocs = [struct.unpack_from("<HH", d, h[12] + 4 * i) for i in range(h[3])]
        s.rel = [sg * 16 + o for o, sg in s.relocs]
        s.relset = set(s.rel)
        s.ov = []
        s.fb = None
        if d[s.end : s.end + 4] == b"FBOV":
            s.fb = s.end
            s.fblen = struct.unpack_from("<I", d, s.end + 4)[0]
            i = s.img
            for p in range(0, len(i) - 32, 16):
                if i[p : p + 2] != b"\xcd\x3f":
                    continue
                fo, cs, fs, ec, lk = struct.unpack_from("<IHHHH", i, p + 4)
                if (
                    cs == 0
                    or fo + cs + fs > s.fblen + 8
                    or any(i[p + 18 : p + 32])
                    or not ec
                ):
                    continue
                if i[p + 32 : p + 34] != b"\xcd\x3f":
                    continue
                o = Ov()
                o.seg = p // 16
                o.fo = fo
                o.cs = cs
                o.fs = fs
                o.ec = ec
                o.lk = lk
                b = s.end + fo
                o.code = d[b : b + cs]
                o.fix = list(struct.unpack_from("<%dH" % (fs // 2), d, b + cs))
                o.ent = [
                    struct.unpack_from("<H", i, p + 32 + 5 * k + 2)[0]
                    for k in range(ec)
                ]
                o.sv = struct.unpack_from("<H", i, p + 2)[0]
                o.w10 = struct.unpack_from("<H", i, p + 16)[0]
                s.ov.append(o)
        # init chain
        ip = h[11] * 16 + h[10]
        s.init = []
        while s.img[ip] == 0x9A:
            s.init.append(struct.unpack_from("<HH", s.img, ip + 1)[::-1])
            ip += 5
        s.mainend = ip
