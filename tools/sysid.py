"""Position independent identity of a SYSTEM entry point in a linked image (smart linking moves the blocks)."""

import iced_x86 as ix, hashlib

NB = ix.OpKind.NEAR_BRANCH16


def sysid(c, o, d=3, memo=None):
    memo = {} if memo is None else memo
    if (o, d) in memo:
        return memo[(o, d)]
    memo[(o, d)] = "rec"
    h = []
    n = 0
    lim = o
    for x in ix.Decoder(16, bytes(c[o : o + 400]), ip=o):
        if x.code == ix.Code.INVALID:
            break
        b = bytes(c[x.ip : x.ip + x.len])
        n += 1
        if x.op_count and x.op0_kind == NB:
            t = x.near_branch16
            if b[0] in (0xE8, 0xE9):
                h.append("%02x" % b[0] + (sysid(c, t, d - 1, memo) if d else ""))
            else:
                h.append(b.hex() if o <= t < o + 400 and b[0] != 0x0F else b[:1].hex())
            if t < x.ip + 300:
                lim = max(lim, t if b[0] != 0xE8 else 0)
        elif b[0] == 0x9A:
            h.append("9a")
        elif 0xB8 <= b[0] <= 0xBF or b[:2] == b"\x2e\xff":
            h.append(b[:1].hex())
        else:
            h.append(b.hex())
        if (
            x.flow_control
            in (
                ix.FlowControl.RETURN,
                ix.FlowControl.UNCONDITIONAL_BRANCH,
                ix.FlowControl.INDIRECT_BRANCH,
            )
            and x.ip >= lim
        ):
            break
        if n > 60:
            break
    r = hashlib.md5("|".join(h).encode()).hexdigest()[:12]
    memo[(o, d)] = r
    return r


import re, struct


def objects(src, im, pub, types):
    """constructor addresses and VMT offsets, read back from the pointer assignments at the end of the driver's procedure Q"""
    L = re.findall(r"p\s*:=\s*(@(\w+)\.(\w+)|TypeOf\((\w+)\));", src)
    q = next(k for k, n in pub.items() if n == "Q")
    c = bytes(im[q[0] * 16 + q[1] : q[0] * 16 + q[1] + 20000])
    e = c.find(b"\xc9\xc3")
    A = [
        (struct.unpack("<H", m[1])[0], struct.unpack("<H", m[2])[0] if m[2] else None)
        for m in re.finditer(
            rb"\xb8(..)(?:\xba(..)|\x8c\xda)\x89\x46\xfc\x89\x56\xfe",
            c[: e + 1 if e > 0 else None],
            re.S,
        )
    ]
    P = {}
    V = {}
    for l, (o, s) in zip(L, A[len(A) - len(L) :]):
        if l[2]:
            assert s is not None
            P[(s, o)] = l[2].upper()
        else:
            assert s is None
            V[o] = types[l[3]]
    return P, V
