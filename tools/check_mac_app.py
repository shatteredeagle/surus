#!/usr/bin/env python3
"""Checks that a zipped Mac app is runnable on both CPU types: executable, universal and signed.

Apple Silicon refuses to run code with no signature, and a Linux runner cannot launch the app to
find out. Usage: tools/check_mac_app.py build/Surus-mac-dev.zip
"""

import struct
import sys
import zipfile

CPU_NAMES = {0x01000007: "x86_64", 0x0100000C: "arm64"}
FAT_MAGIC = 0xCAFEBABE
MACHO_64_MAGIC = 0xFEEDFACF
LC_CODE_SIGNATURE = 0x1D


def is_signed(data: bytes, start: int) -> bool:
    magic, _cpu, _sub, _type, command_count = struct.unpack_from("<5I", data, start)
    if magic != MACHO_64_MAGIC:
        return False
    offset = start + 32
    for _ in range(command_count):
        command, size = struct.unpack_from("<2I", data, offset)
        if command == LC_CODE_SIGNATURE:
            return True
        offset += size
    return False


def main() -> int:
    with zipfile.ZipFile(sys.argv[1]) as archive:
        entry = next(i for i in archive.infolist() if "/Contents/MacOS/" in i.filename)
        executable = bool((entry.external_attr >> 16) & 0o111)
        data = archive.read(entry)
    magic, count = struct.unpack_from(">2I", data, 0)
    signed = {}
    if magic == FAT_MAGIC:
        for index in range(count):
            cpu, _sub, offset, _size, _align = struct.unpack_from(">5I", data, 8 + index * 20)
            signed[CPU_NAMES.get(cpu, hex(cpu))] = is_signed(data, offset)
    print(f"executable: {executable}, signed: {signed}")
    good = executable and signed.get("arm64") and signed.get("x86_64")
    if not good:
        print("This app would not start on every Mac", file=sys.stderr)
    return 0 if good else 1


if __name__ == "__main__":
    sys.exit(main())
