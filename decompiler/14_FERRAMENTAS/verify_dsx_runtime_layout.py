"""Read-only DSX structural replay of MSDERUN 57204C4C/572030D7.
Usage: python verify_dsx_runtime_layout.py path/to/envJogoBingo.dsx
No COM, SQL or executable invocation; no connection string output.
"""
import struct
import sys
from pathlib import Path

def parse(data):
    def d(off):
        return struct.unpack_from("<I", data, off)[0]
    def w(off):
        return struct.unpack_from("<H", data, off)[0]
    def name(off, size):
        if size % 2 or off + size > len(data):
            raise ValueError("invalid UTF-16 span")
        return data[off:off+size].decode("utf-16le")
    if (d(0x18), d(0x1c), d(0x20)) != (0x27083417, 0x20001, len(data)-0x24):
        raise ValueError("unexpected stream header")
    counts = tuple(d(i) for i in (0x28, 0x2c, 0x30))
    if counts != (1, 34, 0):
        raise ValueError("unexpected counts for original DSX")
    pos = 0x34
    entries = []
    for idx in range(counts[0]):
        a = pos
        entries.append((idx, a, name(a+24, w(a+14)), d(a+8), 0xffffffff, 1, 0))
        pos += 24 + w(a+12) + w(a+14)
    total = 0
    for idx in range(counts[1]):
        a = pos
        sizes = tuple(w(a+i) for i in (48, 50, 52))
        nparams = w(a+34)
        if d(a+36) != 0:
            raise ValueError("unexpected connection index")
        entries.append((idx+counts[0], a, name(a+64, sizes[0]), d(a+56), d(a+60), 5, nparams))
        pos += 64 + sum(sizes)
        for _ in range(nparams):
            pos += 48 + w(pos+40) + w(pos+42)
            total += 1
            if pos > len(data):
                raise ValueError("parameter out of bounds")
    if pos != len(data) or total != 79 or len(entries) != 35:
        raise ValueError("structural replay failed")
    return entries

if __name__ == "__main__":
    for index, offset, label, primary, alternate, kind, count in parse(Path(sys.argv[1]).read_bytes()):
        print(f"{index},{offset:08X},{label},{primary:08X},{alternate:08X},{kind},{count}")
