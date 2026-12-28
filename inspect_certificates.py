"""Inspect plain Lean certificates using only Python 3.10+ and its standard library."""
import argparse
import csv
import hashlib
import json
import lzma
import re
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DIGEST = "326e603ea1d8b18c1a80b637686affb9e76f8ee6aeabe383588fdaaa302a7614"


def check(ok, message):
    if not ok:
        raise ValueError(message)


def tuples(text):
    """Read a list of Lean number tuples, possibly split into concatenated chunks."""
    return json.loads(text.replace("(", "[").replace(")", "]").replace("] ++ [", ","))


def choices(defs):
    names = re.findall(r"\bq\d+\b", defs["qs"])
    check(names == [k for k in defs if re.fullmatch(r"q\d+", k)], "Choice list order")
    result = []
    for name in names:
        for gate, bits in tuples(defs[name]):
            check(gate >= 0 and bits >= 2, "Invalid gate or missing terminal bit")
            result.append((gate, bits))
    return result


def first_gates(defs):
    """Recover the full gate list and the ordered subset requiring explicit checks."""
    view = defs["view"][1:-1].replace("#[]", "[]").removesuffix(",catalog")
    keys, size, top, view_root, _, gates, merge = json.loads("[" + view + "]")
    check(len(keys) == size and keys[-1] == top, "Unexpected image size or last key")
    # Recompute the two initial columns from the catalog in topological order.
    raw = re.findall(r"\.node (\d+) ⟨([^⟩]+)⟩", defs["catalog"])
    sites = {int(k): tuples("[" + literal + "]") for k, literal in raw}
    check(len(raw) == len(sites) == size, "Unexpected number of sites")
    fill = {}
    bad = []
    for key in keys:
        i, price, bonus, rest, pred, above = sites[key]
        check(keys[i] == key and above == [z for z in keys if z & key == key], "Unexpected site")
        a, b = (1, view_root) if key == 0 else (0, 0)
        for z, cost in pred:
            count, value = fill[z]
            a += count
            b += value + count * cost
        fill[key] = (a, b)
        if price < 0 or a < 0 or b + a * (bonus + rest) < 0:
            bad.append(key)
    if not merge:
        return gates, gates
    active = []
    for gate in gates:
        common = top
        for key in bad:
            if gate & key == gate:
                common &= key
        if gate != top and gate == common:
            active.append(gate)
    return gates, active


def evidence(defs, qs):
    """Recover a complete evidence row from the plain Lean literals."""
    def flatten(expr):
        return expr.replace("(", "").replace(")", "").replace("] ++ [", ",")

    def joined(xs):
        return " ".join(map(str, xs)) or "-"

    word, r = json.loads("[" + flatten(defs["key"]) + "]")
    denom, slack, mult, lines = json.loads("[" + flatten(defs["packet"][1:-1]) + "]")
    flags = [x for pair in qs for x in pair]
    fields = [joined([r] + word), joined([denom, slack]), joined(mult), joined(flags)]
    return ";".join(fields + [joined(line) for line in lines])


def inspect(item):
    digest, path = item
    data = (ROOT / path).read_bytes()
    check(hashlib.sha256(data).hexdigest() == digest, f"Changed {path}")
    result = []
    for block in data.decode("utf-8").split("namespace NOTTKernel.R")[1:]:
        num, body = block.split("\n", 1)
        tag = "R" + num
        defs = dict(re.findall(r"^noncomputable def (\w+) : .*? := (.*)$", body, re.M))
        key = defs["key"]
        check(f"theorem excluded : Impossible {key} := by" in body and
              "theorem checked : Rapid.certify row view qs = true := by decide +kernel" in body and
              "exact FastBoard.certified row checked"
              in body and f"end NOTTKernel.{tag}" in body, f"Unexpected exclusion in {tag}")
        qs = choices(defs)
        gates, active = first_gates(defs)
        check([g for g, _ in qs] == active, f"Gate order mismatch in {tag}")
        visits = sum(bits.bit_length() - 2 for _, bits in qs)
        result.append((int(num), key, len(gates), visits, path, evidence(defs, qs), len(active)))
    check(result, f"No cases in {path}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=1)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("jobs must be positive")
    index = (ROOT / "data/optimized-SHA256SUMS").read_bytes()
    check(hashlib.sha256(index).hexdigest() == DIGEST, "Changed certificate inventory")
    inputs = [line.split("  ", 1) for line in index.decode().splitlines()]
    check(len(inputs) == len({path for _, path in inputs}) == 2150, "Module count")
    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        rows = sorted(row for group in pool.map(inspect, inputs, chunksize=20) for row in group)
    records = json.loads((ROOT / "data/records.json").read_bytes())["records"]
    with (ROOT / "data/proved.csv").open(encoding="utf-8", newline="") as stream:
        inventory = list(csv.DictReader(stream))
    check(len(rows) == len(records) == len(inventory) == 11102, "Case count")
    for i, (row, rec, entry) in enumerate(zip(rows, records, inventory), 1):
        check(row[0] == i and list(row[:4]) == rec[:4] and
              (i, row[2], row[3]) == tuple(int(entry[k]) for k in ("id", "gates", "visits")) and
              row[4] == entry["module"].replace(".", "/") + ".lean", f"Mismatch at case {i}")
    with lzma.open(ROOT / "data/evidence.txt.xz", "rt", encoding="ascii") as stream:
        for row in rows:
            check(row[5] == stream.readline().rstrip(), f"Evidence mismatch at case {row[0]}")
        check(not stream.read(), "Unexpected extra evidence")
    print(f"Checked {len(inputs):,} files, {len(rows):,} cases, {sum(r[2] for r in rows):,} gates, "
          f"{sum(r[6] for r in rows):,} active gates "
          f"and {sum(r[3] for r in rows):,} child visits. This is a source check only.")


if __name__ == "__main__":
    main()
