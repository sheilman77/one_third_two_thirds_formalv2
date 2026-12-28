"""Optional numerical replay benchmark for Lean 4.37.0 on x86-64 Linux."""
from __future__ import annotations

import argparse
import csv
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parent
SMALL = (10, 12, 20, 21, 91, 500, 2000, 9000)
COMMON = ("propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd "
          "Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft "
          "Nat.shiftRight String.ofList Char.ofNat List eagerReduce Nat String "
          "String.mk Char optParam autoParam semiOutParam outParam").split()
LOCAL = """name = "localtest"
[[lean_lib]]
name = "NOTT"
globs = ["NOTT.+"]
moreLeanArgs = ["-s", "64000", "-j1"]
"""


def prepare(tmp, count, quarter=False):
    with (ROOT / "data/proved.csv").open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    if len(rows) != 11102:
        raise ValueError("Wrong case inventory")
    ids = SMALL if count == 8 else tuple(1 + (2*i + 1)*len(rows)//192 for i in range(96))
    if quarter and count == 96:
        ids = tuple(1 + (4*i + 1)*len(rows)//384 for i in range(96))
    selected = [rows[i-1] for i in ids]
    for k in ("gates", "visits"):
        print(k, sum(int(r[k]) for r in selected), flush=True)
    modules = []
    if count == 8:
        modules = list(dict.fromkeys(r["module"] for r in selected))
    else:
        # Extract the complete case namespaces, preserving their public imports.
        out = tmp / "NOTT/Sample"
        out.mkdir(parents=True, exist_ok=True)
        for i in range(12):
            cases = []
            for row in selected[i::12]:
                path = ROOT / (row["module"].replace(".", "/") + ".lean")
                source = path.read_text(encoding="utf-8")
                tag = f"NOTTKernel.R{int(row['id']):05d}"
                prefix = source.split("namespace NOTTKernel.R", 1)[0]
                start = source.index("namespace " + tag)
                end = source.index("end " + tag, start) + len("end " + tag)
                cases.append(source[start:end] + "\n")
            (out / f"Part{i}.lean").write_text(prefix + "\n".join(cases), encoding="utf-8")
            modules.append(f"NOTT.Sample.Part{i}")
    src = "module\n\n" + "".join(f"public import {m}\n" for m in modules)
    src += "\n@[expose] public section\n" + "".join(f"#print axioms NOTTKernel.R{i:05d}.excluded\n" for i in ids)
    (tmp / "Sample.lean").write_text(src, encoding="utf-8")
    return modules, [f"NOTTKernel.R{i:05d}.checked" for i in ids]


def benchmark(tmp, count, jobs, quarter=False):
    env = os.environ.copy()
    env.pop("LEAN_PATH", None)
    env["LEAN_NUM_THREADS"] = str(jobs)

    def run(*cmd, **kwargs):
        return subprocess.run(cmd, cwd=tmp, env=env, check=True, **kwargs)

    (tmp / "local.toml").write_text(LOCAL, encoding="utf-8")
    shutil.copyfile(ROOT / "lean-toolchain", tmp / "lean-toolchain")
    version = run("lean", "--version", capture_output=True, text=True).stdout
    if "version 4.37.0," not in version:
        raise RuntimeError(f"Expected Lean 4.37.0, found {version}")
    print(version, flush=True)
    shutil.copytree(ROOT / "NOTT", tmp / "NOTT")
    modules, names = prepare(tmp, count, quarter)
    build_start = time.monotonic()
    run("lake", "-f", "local.toml", "build", *(f"+{m}:olean" for m in modules))
    lib = tmp / ".lake/build/lib/lean"
    env["LEAN_PATH"] = str(lib)
    run("lean", "-s", "64000", "-o", str(lib / "Sample.olean"), "Sample.lean")
    print(f"Sample build including shared proofs took {time.monotonic()-build_start:.1f} seconds.", flush=True)
    with (tmp / "numbers.ndjson").open("wb") as out:
        run("leanexport", "Sample", "--", "Quot", "Quot.mk", "Quot.lift", "Quot.ind",
            *names, *COMMON, stdout=out)
    seconds = []
    for cmd in (["leanchecker", "--from-export"], ["con-ron", "--jobs=4"]):
        start = time.monotonic()
        run(*cmd, "numbers.ndjson")
        seconds.append(time.monotonic() - start)
        print(f"{cmd[0]} accepted the {count}-case numerical export in "
              f"{seconds[-1]:.3f} seconds.", flush=True)
    if count == 96:
        minutes = sum(seconds) * (11102 / 96) / 60
        print(f"Scaling only the two numerical replays gives {minutes:.1f} minutes on this computer.")
        print(f"The four-hour target would leave {240-minutes:.1f} minutes for all other work.")
        print("That work includes compilation, export, shared proofs and the rest of the theorem.")
        print("This is a linear estimate. Hardware, load and case difficulty affect the timings.")
    print("This benchmark excludes the full theorem. It is not a Palomar verification.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--count", choices=[8, 96], type=int, default=8)
    parser.add_argument("--jobs", type=int, default=4, help="Lake build workers")
    parser.add_argument("--quarter", action="store_true", help="choose a disjoint 96-case sample")
    args = parser.parse_args()
    if args.quarter and args.count != 96:
        parser.error("--quarter requires --count 96")
    if args.jobs < 1:
        parser.error("jobs must be positive")
    with tempfile.TemporaryDirectory(prefix="poset-benchmark-") as folder:
        benchmark(Path(folder).resolve(), args.count, args.jobs, args.quarter)
