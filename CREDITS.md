# Sources and notices

This package combines the NOTT counting and finite certificate proofs,
the formal Kahn–Saks log-concavity theorem and a bridge between their
definitions of linear extensions. The local Lean sources have been organized
as a single Lake project. The historical conditional endpoints and the native
calculation variant are outside this project's import graph.

- The statement follows [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Wikipedia/conjecture_1_3_to_2_3.lean).
  The notice from The Formal Conjectures Authors and the details of the adaptation
  are in [Reduction.lean](NOTT/KProof/Reduction.lean).
- The Kahn–Saks result used here is Theorem 2.5 of J. Kahn and M. Saks,
  *Balancing Poset Extensions*, Order **1** (1984), 113–126.
  See [KahnSaks/ATTRIBUTION.md](KahnSaks/ATTRIBUTION.md) for AFEquality
  and ArkLib credits and compatibility edits.
- The [Apache 2.0 license text](KahnSaks/LICENSE-Apache-2.0),
  [AFEquality license](KahnSaks/AFEquality/LICENSE) and
  [upstream notes](KahnSaks/AFEquality/UPSTREAM_README.md) are preserved.
- Lean and Mathlib are separate dependencies. Their source repositories and
  versions are identified by the toolchain and dependency manifest.

Steven Heilman is the project author and responsible maintainer. This
snapshot is distributed under [Apache-2.0](LICENSE). The notices in
individual files apply to the material they cover. See
[formalization.yaml](formalization.yaml) for the paper, the suggested
proof strategy, AI contributions and the provenance of this port.
