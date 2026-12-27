"""Recover and authenticate the generated certificate commands for the reduced traversal.

Run with no arguments to check all Run and Paged modules. Supply one path
ending in .lean to print its uncompressed source or use --expand DIR to create
a standalone Lean 4.37 project without the compressed command reader.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ProcessPoolExecutor
import hashlib
import lzma
from pathlib import Path
import re
import shutil
import sys

ROOT = Path(__file__).resolve().parent
BASE = "the optimized inventory"
INVENTORY = "d38ad68f62295d1728f1915caea304eaa3c701089ebf7687d7838ad0781c8a48"
PREFIXES = ("NOTT/KProof/Run/", "NOTT/KProof/Paged/")
SEPARATOR = b"\n@[expose] public section\n\n"
LOADER = b"public import NOTT.Certificates\n"
MAX_SIZE = 4 * 1024 * 1024


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def listing():
    data = (ROOT / "data/optimized-SHA256SUMS").read_bytes()
    if digest(data) != INVENTORY:
        raise ValueError("The source inventory differs from the optimized release.")
    records = {}
    for line in data.decode().splitlines():
        checksum, name = line.split("  ", 1)
        if name.startswith(PREFIXES) and name.endswith(".lean"):
            records[name] = checksum
    if len(records) != 9925:
        raise ValueError("Unexpected number of generated source files")
    return records


def recover(item: tuple[str, str]):
    name, expected = item
    source = ROOT / name
    header, sep, body = source.read_bytes().partition(SEPARATOR)
    if not sep or not header.startswith(b"module\n\n"):
        raise ValueError(f"Unexpected header in {name}")
    imports = header.removeprefix(b"module\n\n")
    companion = source.with_suffix(".lean.xz")
    packed = imports.endswith(LOADER)
    if packed:
        imports = imports.removesuffix(LOADER)
        code = companion.read_bytes()
        marker = ('nott_certificates "' + name + '.xz"\n').encode()
        info, delim, rest = body.partition(marker)
        if not delim or not info.endswith(f"-- XZ SHA-256 {digest(code)}\n".encode()):
            raise ValueError(f"Unexpected certificate reference in {name}")
        stream = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=128 << 20)
        decoded = stream.decompress(code, max_length=MAX_SIZE+1)
        if not stream.eof or stream.unused_data or len(decoded) > MAX_SIZE:
            raise ValueError(f"Invalid certificate stream in {name}")
        body = decoded + rest
    elif companion.exists():
        raise ValueError(f"Unused companion of {name}")
    if not re.fullmatch(rb"(?:public import [\w.]+\n)+", imports):
        raise ValueError(f"Unexpected imports in {name}")
    original = imports.replace(b"public import ", b"import ") + body
    if digest(original) != expected:
        raise ValueError(f"Recovered text differs from {BASE} in {name}")
    return original, packed


def check(task):
    item, destination = task
    text, packed = recover(item)
    if text.count(b"\n") + 7 > 10000:
        raise ValueError(f"Oversized certificate in {item[0]}")
    if destination is not None:
        header = re.match(rb"(?:import [\w.]+\n)+", text)
        if not header:
            raise ValueError(item[0])
        path = destination / item[0]
        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open("xb") as f:
            f.write(b"module\n\n" + header[0].replace(b"import ", b"public import "))
            f.write(SEPARATOR + text[header.end():])
    return len(text), int(packed), text.count(b"decide +kernel")


def export_project(directory: Path):
    """Copy the other Lean sources, pinned Lake files and notices for local use."""
    if directory.is_relative_to(ROOT):
        raise ValueError("Choose a new directory outside the source checkout.")
    directory.mkdir(parents=True, exist_ok=False)
    for row in (ROOT / "SHA256SUMS").read_text(encoding="utf-8").splitlines():
        checksum, name = row.split("  ", 1)
        if name.startswith(PREFIXES) or name == "NOTT/Certificates.lean":
            continue
        if not (name.endswith(".lean") or name.startswith("KahnSaks/") or name in {
                "lean-toolchain", "lake-manifest.json", "lakefile.toml", "LICENSE", "CREDITS.md",
                "formalization.yaml", "comparator.json"}):
            continue
        path = ROOT / name
        if (not path.resolve().is_relative_to(ROOT) or path.is_symlink() or
                ".." in Path(name).parts or Path(name).is_absolute() or digest(path.read_bytes()) != checksum):
            raise ValueError(f"Invalid release file {name}")
        target = directory / name
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", nargs="?", help="One relative Run or Paged .lean path")
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--expand", type=Path, metavar="DIR",
                        help="write a standalone plain-text Lean project to a new directory")
    args = parser.parse_args()
    records = listing()
    if args.source:
        if args.expand:
            parser.error("Use --expand without an individual source path.")
        name = Path(args.source).as_posix()
        if name not in records:
            parser.error("Choose a Run or Paged .lean file from the project.")
        sys.stdout.buffer.write(recover((name, records[name]))[0])
        return
    if args.jobs < 1:
        parser.error("Use at least one worker.")
    local = {f.relative_to(ROOT).as_posix() for d in PREFIXES for f in (ROOT/d).rglob("*.lean")}
    if local != set(records):
        raise ValueError("Generated module inventory differs from the optimized inventory.")
    destination = args.expand.resolve() if args.expand else None
    if destination is not None:
        export_project(destination)
    with ProcessPoolExecutor(args.jobs) as pool:
        tasks = ((item, destination) for item in records.items())
        total, compressed, decisions = map(sum, zip(*pool.map(check, tasks, chunksize=32)))
    print(f"Matched {len(records):,} generated Lean sources, {total:,} bytes, to {BASE}.")
    print(f"Read {compressed:,} XZ payloads. Recovered {decisions:,} occurrences of decide +kernel.")
    print("Source comparison only. Run Lean for proof verification.")
    if destination is not None:
        print(f"Plain-text Lean project for local use only: {destination}")


if __name__ == "__main__":
    main()

