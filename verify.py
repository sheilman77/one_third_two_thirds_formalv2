"""Check this source release, and optionally build the proof. Python 3.10+."""
from __future__ import annotations

import argparse
import csv
import graphlib
import hashlib
import json
import lzma
import os
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
TARGET = "NOTT.KProof.AuditProgress"
PROOF = "NOTT.KProof.ProgressTheorem"
PUBLIC = "BalanceSubmission.main_result"
ENDPOINT = "Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3"
IMPORT = re.compile(rb"^[ \t]*(?:(?:public|private|meta|all|protected)[ \t]+)*import[ \t]+([\w.]+)[ \t]*\r?$", re.M)
PAYLOAD = re.compile(rb'^-- XZ SHA-256 ([0-9a-f]{64})\r?\n'
                     rb'nott_certificates "([^"\r\n]+)"[ \t]*\r?$', re.M)
COUNT = 11102
GROUPS = [f"G{i:04}" for i in range(791)]
IMPORT_GROUPS = {f"NOTT.KProof.ImportGroups.G{i:03}" for i in range(30)}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def closure(graph, targets):
    found, todo = set(), list(targets)
    while todo:
        m = todo.pop()
        if m not in found:
            found.add(m)
            todo.extend(graph[m])
    return found


def check_statements():
    """Catch accidental edits before the build. Comparator checks elaborated types."""
    config = json.loads(Path("comparator.json").read_bytes())
    require(config["challenge_module"] == "Challenge" and config["solution_module"] == "Solution"
            and config["theorem_names"] == [PUBLIC]
            and set(config["permitted_axioms"]) == {"propext", "Quot.sound", "Classical.choice"},
            "Unexpected Comparator targets or permitted axioms")
    original = Path("Verify.lean").read_text(encoding="utf-8")
    statement = original.split("example : ", 1)[1].split(" :=\n  @" + ENDPOINT, 1)[0]
    for name in ["Challenge", "Solution"]:
        source = Path(name + ".lean").read_text(encoding="utf-8")
        typ, _, proof = source.split(f"theorem {PUBLIC} : ", 1)[1].partition(" := by")
        require(typ.split() == statement.split(), f"{name} differs from the type in Verify.lean")
        expected = "sorry" if name == "Challenge" else "exact @" + ENDPOINT
        require(proof.strip() == expected, f"Unexpected {name} proof")


def check_files():
    manifest = Path("SHA256SUMS").read_bytes()
    files, paths, refs, payloads = {}, {}, {}, {}
    for line in manifest.decode("utf-8").splitlines():
        digest, name = line.split("  ", 1)
        path = Path(name)
        require(name not in files and not path.anchor and ".." not in path.parts
                and path.as_posix() == name and "\\" not in name
                and path.resolve().is_relative_to(ROOT) and not path.is_symlink(), name)
        data = path.read_bytes()
        require(sha(data) == digest, f"File changed: {name}")
        files[name] = digest
        if name.endswith(".lean"):
            module = name.removeprefix("KahnSaks/")[:-5].replace("/", ".")
            require(module not in paths, f"Duplicate module: {module}")
            require(data.split(b"\n", 1)[0].strip() == b"module", f"Missing module header: {name}")
            lines = data.count(b"\n") + int(not data.endswith(b"\n"))
            require(lines <= 10000, f"Source exceeds 10,000 lines: {name}")
            paths[module] = path
            # These files use one simple import per line. Lean checks the imports at build time.
            refs[module] = {x.decode("ascii") for x in IMPORT.findall(data)}
            if "NOTT.Certificates" in refs[module] or b"-- XZ SHA-256 " in data:
                fields = PAYLOAD.findall(data)
                require(len(fields) == 1 and "NOTT.Certificates" in refs[module],
                        f"Missing or ambiguous certificate in {name}")
                checksum, payload = (v.decode("ascii") for v in fields[0])
                require(payload == name + ".xz", f"Certificate path mismatch: {name}")
                payloads[payload] = checksum
    actual = set()
    for directory, dirs, names in os.walk("."):
        dirs[:] = [d for d in dirs if d not in {".git", ".lake"}]
        actual.update((Path(directory) / n).as_posix() for n in names
                      if n.endswith((".lean", ".lean.xz")))
    require(actual == {n for n in files if n.endswith((".lean", ".lean.xz"))},
            "Unlisted or missing Lean sources or certificates")
    require(payloads and payloads == {n: h for n, h in files.items() if n.endswith(".lean.xz")},
            "The compressed certificates do not match the paths and SHA-256 digests in the Lean files")
    graph = {}
    for m, names in refs.items():
        external = names - paths.keys()
        require(all(n.split(".")[0] in {"Mathlib", "Std", "Lean"} for n in external),
                f"Unknown dependency of {m}: {external}")
        graph[m] = names & paths.keys()
    graphlib.TopologicalSorter(graph).prepare()
    core = closure(graph, [TARGET])
    require(len(core) == 19973 + len(IMPORT_GROUPS) + 1 and
            set(graph) - core == {"KeyAudit", "WindowProof", "Verify", "Challenge", "Solution"},
            "Unexpected local import graph")
    require(graph["NOTT.KProof.Progress"] == IMPORT_GROUPS,
            "Unexpected certificate import groups")
    require(graph[TARGET] == graph["Solution"] == {PROOF} and not graph["Challenge"]
            and all(n.startswith("Mathlib.") for n in refs["Challenge"]),
            "Unexpected Challenge or Solution dependency")
    require(graph["Verify"] == {TARGET} and graph["WindowProof"] == {"KeyAudit"},
            "Unexpected audit imports")
    check_statements()
    print(f"Verified {len(files):,} file hashes, {len(graph):,} Lean modules and "
          f"{len(payloads):,} compressed certificate digests.")
    return sha(manifest), paths, graph, core


def check_cases(core):
    def load(name):
        return json.loads((Path("data") / name).read_bytes())

    data, state = load("records.json"), load("checkpoint.json")
    h = hashlib.sha256()
    with lzma.open("data/evidence.txt.xz", "rb") as stream:
        while block := stream.read(1024 * 1024):
            h.update(block)
    require(h.hexdigest() == data["evidence_sha256"] == Path("data/evidence.sha256").read_text().strip(),
            "Evidence digest mismatch")
    records = data["records"]
    ids = list(range(1, COUNT + 1))
    require([r[0] for r in records] == ids and data["groups"] == len(GROUPS), "Record inventory")
    require(state["checked"] == COUNT and state["remaining"] == 0 and not Path("data/remaining.txt").read_bytes()
            and state["closed_groups"] == GROUPS and sorted(map(int, state["modules"])) == ids,
            "Checkpoint inventory")
    require(sum(r[2] for r in records) == state["gates"] == 292912 and
            sum(r[3] for r in records) == state["visits"] == 55655658, "Totals")
    body = Path("NOTT/KProof/Progress.lean").read_bytes()
    used = sorted(map(int, re.findall(rb"\bR(\d{5})\.excluded\b", body)))
    require(used == ids, "Case applications in Progress.lean")
    chunks = re.split(rb"^theorem closed(G\d{4}) :", body, flags=re.M)
    require([g.decode() for g in chunks[1::2]] == GROUPS, "Group declarations")
    case_groups = {int(case): group for group, proof in zip(GROUPS, chunks[2::2])
                   for case in re.findall(rb"\bR(\d{5})\.excluded\b", proof)}
    with open("data/proved.csv", encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream))
    require(len(rows) == COUNT and {r["group"] for r in rows} == set(GROUPS), "Missing group or case")
    for row, (i, node, gates, visits, _) in zip(rows, records):
        module = "NOTT.KProof." + state["modules"][str(i)].replace("/", ".")
        require(module in core and module == row["module"] and case_groups.get(i) == row["group"]
                and (i, gates, visits) ==
                tuple(int(row[k]) for k in ("id", "gates", "visits")), f"Mismatch for row {i}")
    print("Verified the inventory of 11,102 cases, 791 groups and 55,655,658 child visits. Zero outstanding.")


def main():
    os.chdir(ROOT)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", action="store_true", help="compile all project sources with Lean in a Lake environment")
    parser.add_argument("--resume", action="store_true", help="reuse successful modules of your own interrupted run")
    parser.add_argument("--jobs", type=int, default=1, help="simultaneous Lean processes in the bounded build")
    parser.add_argument("--supplement", action="store_true", help="also compile KeyAudit and WindowProof")
    args = parser.parse_args()
    if args.jobs < 1 or (not args.build and (args.resume or args.supplement or args.jobs != 1)):
        parser.error("use --build for build options and supply a positive job count")
    digest, paths, graph, core = check_files()
    check_cases(core)
    if args.build:
        from rebuild import build
        build(digest, paths, graph, core, args)
    else:
        print("File and inventory checks only. No Lean proof was run.")


if __name__ == "__main__":
    main()
