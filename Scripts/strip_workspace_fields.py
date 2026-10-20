"""Strip Altium workspace (vault) identity fields from a .SchDot/.SchDoc header.

Usage: python -I strip_ws.py <in> <out>
Rewrites the compound file (CFB v3) since the FileHeader stream shrinks.
Only root-level streams are supported (true for SchDot/SchDoc).
"""
import re, struct, sys, uuid
import olefile

FIELDS = rb'(?:ReleaseVaultGUID|ReleaseItemGUID|ItemRevisionGUID|VaultGUID|ItemGUID|VaultHRID|ItemHRID|RevisionHRID)'
SECT, MINI, CUTOFF = 512, 64, 4096
FREE, END, FATSECT, NOSTREAM = 0xFFFFFFFF, 0xFFFFFFFE, 0xFFFFFFFD, 0xFFFFFFFF


def strip_records(fh):
    out, pos, removed = bytearray(), 0, []
    while pos < len(fh):
        n, = struct.unpack_from('<I', fh, pos)
        ln, flag = n & 0xFFFFFF, n >> 24
        rec = fh[pos + 4:pos + 4 + ln]
        removed += re.findall(rb'\|' + FIELDS + rb'=[^|\x00]*', rec)
        rec = re.sub(rb'\|' + FIELDS + rb'=[^|\x00]*', b'', rec)
        out += struct.pack('<I', len(rec) | (flag << 24)) + rec
        pos += 4 + ln
    assert pos == len(fh), 'record walk did not end on stream end'
    return bytes(out), removed


def name_key(name):
    return (len(name), name.upper())


def build_tree(ids, names):
    # Balanced BST over CFB name order; returns (root, {id: (left, right)})
    order = sorted(ids, key=lambda i: name_key(names[i]))
    links = {}

    def rec(lo, hi):
        if lo > hi:
            return NOSTREAM
        mid = (lo + hi) // 2
        links[order[mid]] = (rec(lo, mid - 1), rec(mid + 1, hi))
        return order[mid]
    return rec(0, len(order) - 1), links


def write_cfb(path, streams, root_clsid):
    # streams: list of (name, bytes); entry 0 = root, 1.. = streams
    names = {i + 1: s[0] for i, s in enumerate(streams)}
    mini_data, mini_start = bytearray(), {}
    big = []
    for i, (name, data) in enumerate(streams, 1):
        if len(data) < CUTOFF:
            mini_start[i] = len(mini_data) // MINI
            mini_data += data + b'\0' * (-len(data) % MINI)
        else:
            big.append(i)

    n_mini = len(mini_data) // MINI
    minifat_secs = -(-n_mini * 4 // SECT) if n_mini else 0
    ministream_secs = -(-len(mini_data) // SECT)
    dir_secs = -(-(len(streams) + 1) * 128 // SECT)
    big_secs = {i: -(-len(streams[i - 1][1]) // SECT) for i in big}
    data_secs = dir_secs + minifat_secs + ministream_secs + sum(big_secs.values())
    fat_secs = 1
    while fat_secs * (SECT // 4) < fat_secs + data_secs:
        fat_secs += 1
    assert fat_secs <= 109

    fat = [FREE] * (fat_secs * (SECT // 4))
    cur = 0

    def chain(count):
        nonlocal cur
        start = cur if count else END
        for k in range(count):
            fat[cur] = cur + 1 if k < count - 1 else END
            cur += 1
        return start
    for _ in range(fat_secs):
        fat[cur] = FATSECT
        cur += 1
    dir_start = chain(dir_secs)
    minifat_start = chain(minifat_secs)
    ministream_start = chain(ministream_secs)
    big_start = {i: chain(big_secs[i]) for i in big}

    # Mini FAT: each mini stream is contiguous
    minifat = [FREE] * (minifat_secs * (SECT // 4))
    for i, s in mini_start.items():
        cnt = -(-len(streams[i - 1][1]) // MINI)
        for k in range(cnt):
            minifat[s + k] = s + k + 1 if k < cnt - 1 else END

    root_child, links = build_tree(list(names), names)

    def dirent(name, typ, left, right, child, clsid, start, size):
        enc = name.encode('utf-16-le') + b'\0\0'
        return (enc.ljust(64, b'\0') + struct.pack('<HBB', len(enc), typ, 1)
                + struct.pack('<III', left, right, child) + clsid
                + struct.pack('<I', 0) + b'\0' * 16 + struct.pack('<IQ', start, size))

    dirs = bytearray(dirent('Root Entry', 5, NOSTREAM, NOSTREAM, root_child,
                            uuid.UUID(root_clsid).bytes_le if root_clsid else b'\0' * 16,
                            ministream_start if mini_data else END, len(mini_data)))
    for i, (name, data) in enumerate(streams, 1):
        l, r = links[i]
        start = mini_start[i] if i in mini_start else big_start[i]
        dirs += dirent(name, 2, l, r, NOSTREAM, b'\0' * 16, start, len(data))
    dirs += b'\0' * (dir_secs * SECT - len(dirs))
    # Unused directory slots must be marked empty with NOSTREAM links
    for off in range((len(streams) + 1) * 128, len(dirs), 128):
        dirs[off + 68:off + 80] = struct.pack('<III', NOSTREAM, NOSTREAM, NOSTREAM)

    difat = [fat_sec for fat_sec in range(fat_secs)] + [FREE] * (109 - fat_secs)
    header = (bytes.fromhex('D0CF11E0A1B11AE1') + b'\0' * 16
              + struct.pack('<HHHHH', 0x3E, 3, 0xFFFE, 9, 6) + b'\0' * 6
              + struct.pack('<IIIIIIIII', 0, fat_secs, dir_start, 0, CUTOFF,
                            minifat_start if minifat_secs else END, minifat_secs, END, 0)
              + struct.pack('<109I', *difat))
    assert len(header) == 512

    def pad(b):
        return bytes(b) + b'\0' * (-len(b) % SECT)
    with open(path, 'wb') as f:
        f.write(header)
        f.write(struct.pack(f'<{len(fat)}I', *fat))
        f.write(dirs)
        if minifat_secs:
            f.write(struct.pack(f'<{len(minifat)}I', *minifat))
        f.write(pad(mini_data))
        for i in big:
            f.write(pad(streams[i - 1][1]))


def main(src, dst):
    o = olefile.OleFileIO(src)
    paths = o.listdir(streams=True, storages=True)
    assert all(len(p) == 1 for p in paths), 'nested storages not supported'
    streams = []
    removed = []
    for p in paths:
        data = o.openstream(p).read()
        if p[0] == 'FileHeader':
            data, removed = strip_records(data)
        streams.append((p[0], data))
    root_clsid = o.root.clsid
    o.close()
    write_cfb(dst, streams, root_clsid)
    for r in removed:
        print('removed', r.decode())


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
