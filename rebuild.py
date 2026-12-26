"""Optional bounded parallel Lean build for verify.py. All source modules use normal kernel checking."""
from __future__ import annotations

import concurrent.futures as pool
import graphlib
import hashlib
import heapq
import json
import os
from pathlib import Path
import re
import subprocess
import time

WORK = Path(".lake/replay")
LIB = WORK / "lib"
LOG = WORK / "logs"
ENDPOINT = "Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def hash_file(path):
    dig = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(1024 * 1024):
            dig.update(chunk)
    return dig.hexdigest()


def check_log(module, path):
    body = path.read_text(encoding="utf-8", errors="replace")
    if module in {"Verify", "NOTT.KProof.AuditProgress"}:
        found = re.search(re.escape(f"'{ENDPOINT}' depends on axioms: ") + r"\[([^\]]*)\]", body)
        if (not found or {x.strip() for x in found[1].split(",")} != STANDARD
                or "Checked the full statement and found only standard axioms." not in body):
            raise RuntimeError(f"Unexpected endpoint output in {path}")
        if module == "Verify":
            print(body, flush=True)
    if module in {"KeyAudit", "WindowProof"}:
        ns, names = (("KeyAudit", ["certifiedRows", "pending", "supply"]) if module == "KeyAudit"
                     else ("Window", ["transition", "closed", "counts", "prior_excluded"]))
        if any(f"Passed NOTTKernel.{ns}.{s} with axioms" not in body for s in names):
            raise RuntimeError(f"Incomplete supplemental report in {path}")


def build(digest, paths, graph, core, args):
    # Only the installed libraries and Lake dependencies are needed. Do not import
    # a previous default Lake build of the local project.
    root_lib = Path(".lake/build/lib/lean").resolve()
    external = [Path(s).resolve() for s in os.getenv("LEAN_PATH", "").split(os.pathsep)
                if s and Path(s).resolve() != root_lib]
    if not any((p / "Mathlib.olean").is_file() for p in external):
        raise RuntimeError("Prepare Mathlib first. Run this command with lake env as described in README.md.")
    for p in external:
        if any((p / sub).exists() for sub in ("NOTT", "Bridge.olean", "KahnSaksMain.olean")):
            raise RuntimeError(f"Unexpected project objects on LEAN_PATH: {p}")
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    if "version 4.33.1," not in version:
        raise RuntimeError(f"Wrong compiler: {version}")
    env = dict(os.environ, LEAN_NUM_THREADS="1",
               LEAN_PATH=os.pathsep.join(str(x) for x in [LIB.resolve(), *external]))
    identity = {"sha256sums": digest, "lean": version, "dependencies": list(map(str, external))}
    stamp = WORK / "inputs.json"
    done = WORK / "completed.jsonl"
    saved = {}
    if args.resume:
        if json.loads(stamp.read_bytes()) != identity:
            raise RuntimeError("The source release or environment has changed. Use a fresh checkout.")
        for line in done.read_bytes().splitlines():
            name, expected = json.loads(line)
            saved[name] = expected
    else:
        if WORK.exists():
            raise RuntimeError(f"{WORK} exists. Use --resume for your own build, or start in a fresh checkout.")
        WORK.mkdir(parents=True)
        stamp.write_text(json.dumps(identity, indent=2), encoding="utf-8")
        done.touch()
    LIB.mkdir(exist_ok=True)
    LOG.mkdir(exist_ok=True)
    print(version, flush=True)
    targets = set(graph) if args.supplement else core | {"Verify"}
    order = graphlib.TopologicalSorter({m: graph[m] for m in targets})
    order.prepare()
    sizes = {m: paths[m].stat().st_size for m in targets}
    waiting, running = [], {}
    # The downstream checks import the entire computation. Give each one the
    # machine to itself. For other modules start larger ready inputs first.
    serial = {"NOTT.KProof.Progress", "NOTT.KProof.ProgressTheorem", "NOTT.KProof.AuditProgress",
              "Verify", "KeyAudit", "WindowProof", "NOTT.Panels"}

    def compile_one(m):
        src = paths[m]
        target = LIB / (m.replace(".", "/") + ".olean")
        log = LOG / (m + ".log")
        if m in saved and m not in serial:
            if not target.is_file() or hash_file(target) != saved[m]:
                raise RuntimeError(f"Saved object differs for {m}. Use a fresh checkout.")
            return None
        target.parent.mkdir(parents=True, exist_ok=True)
        root = "KahnSaks" if src.parts[0] == "KahnSaks" else "."
        cmd = ["lean", "-j1", "-s", "64000", "-R", root, "-o", str(target), str(src)]
        with log.open("wb") as f:
            result = subprocess.run(cmd, env=env, stdout=f, stderr=subprocess.STDOUT)
        if result.returncode or not target.is_file():
            raise RuntimeError(f"Lean failed on {m}. See {log}")
        if m in serial:
            check_log(m, log)
        return hash_file(target)

    start = time.monotonic()
    count = 0
    with pool.ThreadPoolExecutor(max_workers=args.jobs) as workers, done.open("a", encoding="utf8") as record:
        while order.is_active():
            for m in order.get_ready():
                heapq.heappush(waiting, (m in serial, -sizes[m], m))
            while waiting and len(running) < args.jobs:
                m = waiting[0][2]
                if running and (m in serial or any(n in serial for n in running.values())):
                    break
                heapq.heappop(waiting)
                running[workers.submit(compile_one, m)] = m
            complete, _ = pool.wait(running, return_when=pool.FIRST_COMPLETED)
            for task in complete:
                m = running.pop(task)
                output = task.result()
                if output is not None:
                    print(json.dumps([m, output]), file=record, flush=True)
                order.done(m)
                count += 1
                if count % 50 == 0 or count == 1 or m in serial:
                    print(f"{count:,}/{len(targets):,}   {(time.monotonic()-start)/3600:.2f} h   {m}", flush=True)
    if "Verify" in targets:
        print(f"Lean accepted the full statement of {ENDPOINT}.")
    if args.supplement and {"WindowProof","KeyAudit"} <= targets:
        print("Both supplemental Lean audits also passed.")
