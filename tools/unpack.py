#!/usr/bin/env python3
"""Unpack the LZEXE 0.91 resident part of TERMINAT.EXE (whose "LZ91" signature the author's
release tool overwrote with FE FD F8 E9) and split off the FBOV overlay stream and the tail.

"""

import struct


def split(data):
    last, pages = struct.unpack_from("<HH", data, 2)
    end = pages * 512 - ((512 - last) if last else 0)
    assert data[end : end + 4] == b"FBOV"
    ovl = 8 + struct.unpack_from("<I", data, end + 4)[0]
    return data[:end], data[end : end + ovl], data[end + ovl :]
