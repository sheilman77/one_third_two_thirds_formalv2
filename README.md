# The 1/3–2/3 conjecture in Lean 4

For every finite partially ordered set that is not totally ordered, there are two elements
`x` and `y` such that a uniformly chosen linear extension places `x` before `y` with
probability **between 1/3 and 2/3, inclusive**.

The theorem is [`Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3`](NOTT/KProof/ProgressTheorem.lean).
It has no premise about certificates, a computation, or the remaining cases. The entire
application of the finite proof in that file is `ofCertificates (NOTTKernel.Progress.recover)`.

## Optimized Palomar candidate

This branch ports [formalv2 at 7ad40d6](https://github.com/sheilman77/one_third_two_thirds_formalv2/tree/7ad40d624cd6099c8e2c67ffa5289fa49489b111)
to Lean and Mathlib **4.37.0**. It targets Theorem 1 of
[The 1/3–2/3 conjecture by early prefixes and conditional insertion](https://hexagonmath.org/2612.02085v2).

This candidate starts from [the previous Palomar submission](https://github.com/sheilman77/one_third_two_thirds_formalv2/tree/11616d850bd04990e8e49d26002b87e9e7a03103).
It changes the certificate weights, traversal hints and Lean verification algorithm.
The theorem, case keys, gate obligations, comparison settings and permitted axioms are unchanged.

**Verification status.** All 9,925 regenerated cases passed executable gate and
board checks. Thirteen complete case proofs compiled and replayed in Lean
4.37.0, including the largest remaining traversal. See the [measurement
notes](docs/Certificates.md#local-kernel-measurements).
The full Lean build, independent replay and Palomar verification remain outstanding.
The [historical reports](reports/) concern the previous Lean release.

**Install into a clean directory.** If updating a branch, replace both Run and
Paged directories completely. See [the installation steps](docs/Palomar.md).
For the algorithm and measurements, see [the certificate guide](docs/Certificates.md).

| For reviewers | File |
| --- | --- |
| Standalone statement with four Mathlib imports | [Challenge.lean](Challenge.lean) |
| Application of the full theorem | [Solution.lean](Solution.lean) |
| Declaration and permitted axioms | [comparator.json](comparator.json) |
| Authorship, source alignment, AI contributions and review status | [formalization.yaml](formalization.yaml) |
| Inspect or expand the compressed source | [Certificate guide](docs/Certificates.md) |
| Publish a branch and run the preflight | [GitHub Desktop guide](docs/Palomar.md) |

Palomar compares `BalanceSubmission.main_result` in two separate environments.
The placeholder in the independent challenge is intentional. The solution
imports the proof directly and has no dependency on the challenge. The port
uses 30 import groups to preserve all 10,318 original imports of
[Progress.lean](NOTT/KProof/Progress.lean) within the line limit.
The [panel check](NOTT/Panels.lean) combines 38 individually verified batches
to avoid repeating their full computation.

## Read the claim first

[Verify.lean](Verify.lean) checks the theorem against this explicit type.

```lean
example : ∀ (P : Type) [Finite P] [PartialOrder P],
    ¬ Std.Total (α := P) (· ≤ ·) → ∀ total_ext : Set (OrderHom P ℕ),
    (∀ σ, σ ∈ total_ext ↔ Set.range σ = Set.Icc 1 (Nat.card P)) →
    ∃ x y : P, ({σ ∈ total_ext | σ x < σ y}.ncard / total_ext.ncard : ℚ)
      ∈ Set.Icc (1/3) (2/3) :=
  @Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3
```

An order-preserving map from an `n`-element set with range exactly `1, …, n`
is injective. It gives each element its rank in a linear extension. The equivalence
in the hypothesis specifies **all** such maps. The quotient is taken in the rationals.
[Reduction.lean](NOTT/KProof/Reduction.lean) proves injectivity and relates these maps
to the lists counted by the proof.

## Check the proof

Use a fresh checkout or extract the ZIP to a short local path. Start in the directory
containing this README. Install Git and [Elan](https://github.com/leanprover/elan).
The repository pins Lean **4.37.0**, Mathlib **v4.37.0** and the dependency revisions
in [lake-manifest.json](lake-manifest.json). Use a clean shell without a custom
`LEAN_PATH`. Leave the pinned manifest in place.

The optimized source checkout is under 150 MiB of file content.
The compact checkout still requires the full calculation. Use Python 3.10+
with its standard `lzma` library, including for ordinary Lake builds.
The [reader](NOTT/Certificates.lean) decompresses source commands in memory
and passes them to Lean for elaboration.
Allow ample disk space for Mathlib, build products and temporary files. **100 GB or more**
of free space is a reasonable starting budget. A full source build can take days.
On a memory-constrained machine start with one worker. Internet access is needed to
obtain the toolchain and external packages unless already installed.

### Recommended for a workstation

On Windows, use `python` in place of `python3`.

```sh
python3 verify.py
python3 inspect_certificates.py --jobs 2
lake exe cache get
lake env python3 verify.py --build --jobs 1 --supplement
```

1. The first command checks file hashes, the import graph, evidence digest, case totals
   and applications. It does **no proof checking**.
2. The second recovers the optimized generated files and checks their digests.
3. The third fetches the standard Mathlib dependency cache. No precompiled files
   from this proof are distributed. For a source build of Mathlib as well, use
   `lake build +Mathlib:olean` in place of the cache command.
4. The last command runs Lean over the local proof in dependency order. It checks
   the statement, audits the axioms and also runs the two supplemental Lean audits.
   See [rebuild.py](rebuild.py) for the individual compiler calls. Logs and objects
   are under `.lake/replay/`. Raise `--jobs` only if memory allows it.

To resume **your own** interrupted run, repeat the last command with `--resume`.
It checks the source manifest, toolchain identity, dependency paths and saved object
hashes before reusing work. Keep the same external packages throughout the run.
Use a fresh directory for independent verification. Omit `--supplement` to build just
the theorem and both Palomar modules with the statement checks.

### Building with Lake

The following commands use Lake's scheduler. For a build with no Python
reader, first export a plain-text checkout using the [instructions](docs/Certificates.md).
Use a fresh checkout on a machine with sufficient memory.

```sh
lake exe cache get
lake build +Verify:olean +Challenge:olean +Solution:olean
lake env lean -j1 -s 64000 Verify.lean
```

To add the supplemental audits run `lake build +WindowProof:olean`. Lake handles
its own scheduling. The two methods use different output directories. Running
both will repeat the local computation. The last command above rechecks the
endpoint using the modules built by Lake.

### What success means

Require a successful exit from Lean and check the full theorem name and type.
The expected concluding output includes

```text
Checked the full statement and found only standard axioms.
'Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3' depends on axioms: [propext, Classical.choice, Quot.sound]
```

[AuditProgress.lean](NOTT/KProof/AuditProgress.lean) checks the exact type and
uses `Lean.collectAxioms` to reject dependencies outside that list for key results.
The audit must reject `sorryAx`, native decision oracles and nonstandard axioms. The trusted basis includes Lean's kernel and the imported libraries
you install or build. A hash match only tests consistency with this release.
The included [audit reports](reports/) record the original local run. Rebuilding
the source is how to check the proof independently.

## Where the mathematics enters

| Step | Source |
| --- | --- |
| Log-concavity for linear extensions | [Kahn–Saks](KahnSaks/KahnSaksMain.lean) and the [bridge to rank counts](Bridge.lean) |
| From combinatorial counts to the probability statement | [Reduction](NOTT/KProof/Reduction.lean) |
| From excluded tree leaves to the counting bounds | [FromTree](NOTT/KProof/FromTree.lean), [TreeCover](NOTT/TreeCover.lean) and [MainGap](NOTT/MainGap.lean) |
| Exact ordered list of keys and grouped obligations | [Coverage](NOTT/KProof/Coverage.lean) and [Join](NOTT/KProof/Join.lean) |
| The kernel-checked calculation and composition | [FastBoard](NOTT/KProof/FastBoard.lean), [Natural](NOTT/KProof/Natural.lean) and [Chunks](NOTT/KProof/Chunks.lean) |
| All case proofs applied and all groups combined | [Progress](NOTT/KProof/Progress.lean) |
| Unconditional theorem and downstream type check | [ProgressTheorem](NOTT/KProof/ProgressTheorem.lean) and [Verify](Verify.lean) |

The fixed calculation covers **11,102 cases in 791 groups**, with **292,912 gates**
and **4,344,796 child visits**. See [the case index](data/proved.csv) to locate
the Lean module for a row. These counts describe the work. For the proof, Lean
checks the actual keys, exclusions and their composition.

[KeyAudit.lean](KeyAudit.lean) separately checks the literal keys and the empty
list of outstanding cases. [WindowProof.lean](WindowProof.lean) checks the transition
from the preceding checkpoint, including the discharge of its 2,033 outstanding
cases. Neither is an assumption of the theorem. See [the data notes](data/README.md)
and [source credits](CREDITS.md).

## Reuse

In this Lake project, import `NOTT.KProof.ProgressTheorem` to use the result.
All compressed source files are part of this checkout. Keep them next to
their Lean modules. See [LICENSE](LICENSE) and [credits](CREDITS.md).
