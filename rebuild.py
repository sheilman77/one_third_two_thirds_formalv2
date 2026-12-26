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
PUBLIC = "BalanceSubmission.main_result"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
# A direct Lean 4.37 module build stores its interface, private proof data,
# server information and executable intermediate representation separately.
OUTPUTS = (".olean", ".olean.server", ".olean.private", ".ir", ".ir.sig")


def artifacts(module):
    name = module.replace(".", "/")
    return {ext: LIB / (name + ext) for ext in OUTPUTS}


def hash_file(path):
    dig = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(1024 * 1024):
            dig.update(chunk)
    return dig.hexdigest()


def object_hashes(module):
    objects = artifacts(module)
    for path in objects.values():
        if not path.is_file() or path.is_symlink():
            raise RuntimeError(f"Missing or invalid output for {module}: {path}")
    return {ext: hash_file(path) for ext, path in objects.items()}


def check_cache(paths):
    """Disallow unrelated or redirected modules on the private import path."""
    allowed = {name.replace(".", "/") for name in paths}
    for directory, dirs, files in os.walk(LIB):
        for name in dirs + files:
            if (Path(directory) / name).is_symlink():
                raise RuntimeError(f"Unexpected symlink in {LIB}: {directory}/{name}")
        for name in files:
            path = Path(directory) / name
            rel = path.relative_to(LIB).as_posix()
            if not any(rel.endswith(ext) and rel[:-len(ext)] in allowed for ext in OUTPUTS):
                raise RuntimeError(f"Unexpected object in {LIB}: {path}")


def check_axioms(name, body, path):
    found = re.search(re.escape(f"'{name}' depends on axioms: ") + r"\[([^\]]*)\]", body)
    if not found or {x.strip() for x in found[1].split(",")} != STANDARD:
        raise RuntimeError(f"Unexpected axioms for {name}. See {path}")


def check_log(module, path):
    body = path.read_text(encoding="utf-8", errors="replace")
    if module in {"Verify", "NOTT.KProof.AuditProgress"}:
        check_axioms(ENDPOINT, body, path)
        if "Checked the full statement and found only standard axioms." not in body:
            raise RuntimeError(f"Unexpected endpoint output in {path}")
        if module == "Verify":
            print(body, flush=True)
    if module in {"KeyAudit", "WindowProof"}:
        ns, names = (("KeyAudit", ["certifiedRows", "pending", "supply"]) if module == "KeyAudit"
                     else ("Window", ["transition", "closed", "counts", "prior_excluded"]))
        if any(f"Passed NOTTKernel.{ns}.{s} with axioms" not in body for s in names):
            raise RuntimeError(f"Incomplete supplemental report in {path}")


def audit_solution(env):
    # The Challenge and Solution deliberately define the same name. Import
    # only the proof in this fresh process so the challenge cannot supply it.
    source = f"module\nimport Solution\n#check @{PUBLIC}\n#print axioms {PUBLIC}\n"
    path = LOG / "SolutionAudit.log"
    if path.is_symlink():
        raise RuntimeError(f"Unexpected log symlink: {path}")
    with path.open("wb") as log:
        result = subprocess.run(["lean", "-j1", "-s", "64000", "--stdin"], env=env,
                                input=source.encode(), stdout=log, stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(f"Lean failed to reimport Solution. See {path}")
    body = path.read_text(encoding="utf-8", errors="replace")
    check_axioms(PUBLIC, body, path)
    print(body, flush=True)


def build(digest, paths, graph, core, args):
    # Only the installed libraries and Lake dependencies are needed. Do not import
    # a previous default Lake build of the local project.
    root_lib = Path(".lake/build/lib/lean").resolve()
    external = [Path(s).resolve() for s in os.getenv("LEAN_PATH", "").split(os.pathsep)
                if s and Path(s).resolve() != root_lib]
    if not any((p / "Mathlib").is_dir() or (p / "Mathlib.olean").is_file() for p in external):
        raise RuntimeError("Prepare Mathlib first. Run this command with lake env as described in README.md.")
    roots = {m.split(".")[0] for m in graph}
    for p in external:
        if any((p / name).exists() or (p / (name + ".olean")).exists() for name in roots):
            raise RuntimeError(f"Unexpected project objects on LEAN_PATH: {p}")
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    pin = Path("lean-toolchain").read_text(encoding="utf-8").strip()
    if pin != "leanprover/lean4:v4.37.0" or "version 4.37.0," not in version:
        raise RuntimeError(f"Wrong compiler: {version}")
    env = dict(os.environ, LEAN_NUM_THREADS="1",
               LEAN_PATH=os.pathsep.join(str(x) for x in [LIB.resolve(), *external]))
    identity = {"sha256sums": digest, "lean": version, "dependencies": list(map(str, external)),
                "outputs": list(OUTPUTS), "project": str(Path.cwd().resolve())}
    stamp = WORK / "inputs.json"
    done = WORK / "completed.jsonl"
    saved = {}
    if args.resume:
        if any(p.is_symlink() for p in (WORK, LIB, LOG, done, stamp)):
            raise RuntimeError("Unexpected symlink in replay directory. Use a fresh checkout.")
        if json.loads(stamp.read_bytes()) != identity:
            raise RuntimeError("The source release or environment has changed. Use a fresh checkout.")
        for line in done.read_bytes().splitlines():
            name, expected = json.loads(line)
            if name not in graph or not isinstance(expected, dict) or set(expected) != set(OUTPUTS):
                raise RuntimeError(f"Unexpected saved module record: {name}")
            saved[name] = expected
        check_cache(paths)
    else:
        if WORK.exists():
            raise RuntimeError(f"{WORK} exists. Use --resume for your own build, or start in a fresh checkout.")
        WORK.mkdir(parents=True)
        stamp.write_text(json.dumps(identity, indent=2), encoding="utf-8")
        done.touch()
    LIB.mkdir(exist_ok=True)
    LOG.mkdir(exist_ok=True)
    print(version, flush=True)
    targets = set(graph) if args.supplement else core | {"Verify", "Challenge", "Solution"}
    order = graphlib.TopologicalSorter({m: graph[m] for m in targets})
    order.prepare()

    def input_size(path):
        payload = path.with_suffix(".lean.xz")
        return path.stat().st_size + (payload.stat().st_size if payload.is_file() else 0)

    sizes = {m: input_size(paths[m]) for m in targets}
    waiting, running = [], {}
    # The downstream checks import the entire computation. Give each one the
    # machine to itself. For other modules start larger ready inputs first.
    serial = {"NOTT.KProof.Progress", "NOTT.KProof.ProgressTheorem", "NOTT.KProof.AuditProgress",
              "Verify", "Solution", "Challenge", "KeyAudit", "WindowProof", "NOTT.Panels"}

    def compile_one(m):
        src = paths[m]
        objects = artifacts(m)
        target = objects[".olean"]
        log = LOG / (m + ".log")
        if m in saved and m not in serial:
            if object_hashes(m) != saved[m]:
                raise RuntimeError(f"Saved object differs for {m}. Use a fresh checkout.")
            return None
        # Never let a failed or interrupted invocation leave behind an old
        # companion file that could appear to belong to this compilation.
        for obj in objects.values():
            obj.unlink(missing_ok=True)
        target.parent.mkdir(parents=True, exist_ok=True)
        if log.is_symlink():
            raise RuntimeError(f"Unexpected log symlink: {log}")
        root = "KahnSaks" if src.parts[0] == "KahnSaks" else "."
        cmd = ["lean", "-j1", "-s", "64000", "-R", root, "-o", str(target), str(src)]
        with log.open("wb") as f:
            result = subprocess.run(cmd, env=env, stdout=f, stderr=subprocess.STDOUT)
        if result.returncode or not target.is_file():
            raise RuntimeError(f"Lean failed on {m}. See {log}")
        if m in serial:
            check_log(m, log)
        return object_hashes(m)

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
    if "Solution" in targets:
        audit_solution(env)
        print("Lean built both Palomar modules. Run the separate Palomar preflight for Comparator.")
    if args.supplement and {"WindowProof","KeyAudit"} <= targets:
        print("Both supplemental Lean audits also passed.")
