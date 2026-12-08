#!/usr/bin/env python3
"""Prepare a side-by-side diagnostic clone of the pinned Doubao beautification module."""
import argparse
import re
import shutil
import struct
from pathlib import Path

OLD = "com.hook.doubaoime.style"
NEW = OLD + ".debug18"

def u16(b, o): return struct.unpack_from("<H", b, o)[0]
def u32(b, o): return struct.unpack_from("<I", b, o)[0]
def p16(v): return struct.pack("<H", v)
def p32(v): return struct.pack("<I", v)

def read_len8(b, p):
    n = b[p]
    p += 1
    if n & 0x80:
        n = ((n & 0x7f) << 8) | b[p]
        p += 1
    return n, p

def enc_len8(n):
    if n < 0x80: return bytes([n])
    if n < 0x8000: return bytes([0x80 | (n >> 8), n & 255])
    raise ValueError("AXML string too long")

def read_pool(chunk):
    hs, count, styles, flags, start = u16(chunk, 2), u32(chunk, 8), u32(chunk, 12), u32(chunk, 16), u32(chunk, 20)
    values = []
    for i in range(count):
        p = start + u32(chunk, hs + i * 4)
        if flags & 0x100:
            _, p = read_len8(chunk, p)
            n, p = read_len8(chunk, p)
            values.append(chunk[p:p+n].decode("utf-8"))
        else:
            n = u16(chunk, p)
            values.append(chunk[p+2:p+2+n*2].decode("utf-16le"))
    return values, flags, styles

def write_pool(values, flags, styles):
    if styles:
        raise ValueError("Styled AXML string pool: refusing to rewrite")
    offsets, blob = [], bytearray()
    for value in values:
        if flags & 0x100:
            raw = value.encode("utf-8")
            offsets.append(len(blob))
            blob += enc_len8(len(value.encode("utf-16le")) // 2) + enc_len8(len(raw)) + raw + b"\0"
        else:
            raw = value.encode("utf-16le")
            offsets.append(len(blob))
            blob += p16(len(raw)//2) + raw + b"\0\0"
    while len(blob) % 4: blob.append(0)
    start = 28 + 4 * len(offsets)
    size = start + len(blob)
    out = bytearray(p16(1)+p16(28)+p32(size)+p32(len(values))+p32(0)+p32(flags)+p32(start)+p32(0))
    for off in offsets: out += p32(off)
    out += blob
    return bytes(out)

def patch_manifest(path):
    data = path.read_bytes()
    if u16(data, 0) != 3: raise ValueError("Manifest is not binary AXML")
    repl = {
        OLD: NEW,
        OLD + ".agents": NEW + ".agents",
        OLD + ".XposedService": NEW + ".XposedService",
        "豆包美化": "豆包美化（诊断副本）",
    }
    counts = {k: 0 for k in repl}
    chunks, pos = [], 8
    while pos < len(data):
        typ, size = u16(data, pos), u32(data, pos+4)
        chunk = data[pos:pos+size]
        if typ == 1:
            values, flags, styles = read_pool(chunk)
            for i, value in enumerate(values):
                if value in repl:
                    counts[value] += 1
                    values[i] = repl[value]
            chunk = write_pool(values, flags, styles)
        chunks.append(chunk)
        pos += size
    if pos != len(data): raise ValueError("Malformed AXML chunks")
    if counts[OLD] != 1 or counts[OLD+".agents"] != 1 or counts[OLD+".XposedService"] != 1:
        raise ValueError(f"Unexpected manifest identity strings: {counts}")
    out = bytearray(data[:8] + b"".join(chunks))
    out[4:8] = p32(len(out))
    path.write_bytes(out)
    # Reparse and validate all rewritten strings.
    pos, found = 8, set()
    while pos < len(out):
        typ, size = u16(out, pos), u32(out, pos+4)
        if typ == 1: found.update(read_pool(out[pos:pos+size])[0])
        pos += size
    for value in (NEW, NEW+".agents", NEW+".XposedService"):
        if value not in found: raise ValueError("Missing manifest value: " + value)
    if OLD in found: raise ValueError("Old package name remains in manifest")
    return counts

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("source_smali", type=Path)
    ap.add_argument("output_smali", type=Path)
    ap.add_argument("manifest", type=Path)
    a = ap.parse_args()
    if a.output_smali.exists(): shutil.rmtree(a.output_smali)
    shutil.copytree(a.source_smali, a.output_smali)

    changed = 0
    for f in a.output_smali.rglob("*.smali"):
        s = f.read_text(encoding="utf-8")
        n = s.count(OLD)
        if n:
            f.write_text(s.replace(OLD, NEW), encoding="utf-8")
            changed += n
    if changed != 28:
        raise ValueError(f"Expected 28 identity strings in pinned plugin; changed {changed}")

    swipe = a.output_smali / "com/hook/doubaoime/style/SwipeConfig.smali"
    s = swipe.read_text(encoding="utf-8")
    pat = re.compile(r"(?ms)^\.method public final verifySignature\(Landroid/content/Context;\)Z\n.*?^\.end method\s*")
    body = (
        ".method public final verifySignature(Landroid/content/Context;)Z\n"
        "    .registers 2\n"
        "    const/4 v0, 0x1\n"
        "    sput-boolean v0, Lcom/hook/doubaoime/style/SwipeConfig;->signatureVerified:Z\n"
        "    return v0\n"
        ".end method\n"
    )
    s, n = pat.subn(body, s)
    if n != 1: raise ValueError(f"Expected one signature check; replaced {n}")
    swipe.write_text(s, encoding="utf-8")

    for f in a.output_smali.rglob("*.smali"):
        if OLD in f.read_text(encoding="utf-8").replace(NEW, ""):
            raise ValueError("Old package identity remains in " + str(f))
    manifest_counts = patch_manifest(a.manifest)
    print("DEBUG_CLONE_PACKAGE=" + NEW)
    print("SMALI_IDENTITY_REPLACEMENTS=" + str(changed))
    print("SIGNATURE_CHECK=debug-only bypass")
    print("MANIFEST_REPLACEMENTS=" + str(manifest_counts))
    print("SCOPE_LIST=unchanged; target remains com.bytedance.android.doubaoime")
    print("JAVA_INIT_LIST=unchanged; class namespace remains com.hook.doubaoime.style")

if __name__ == "__main__":
    main()
