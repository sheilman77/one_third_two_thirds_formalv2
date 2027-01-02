# Sources and notices

**Project authors**

Max Aires, Minhao Bai, Swee Hong Chan and Steven Heilman

**Responsible maintainer**

Steven Heilman

The project formalizes Conjecture 1.1 of
[A formal verification of the 1/3–2/3 Conjecture and the Brightwell–Sah Conjecture](https://hexagonmath.org/2612.03278v1).
Section 1.5 describes the authors’ contributions to the original work
and credits ChatGPT with the proof discovery. See
[formalization.yaml](formalization.yaml) for the history of the Lean port
and the certificate checks.

## Sources and licensing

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

This snapshot is distributed under [Apache-2.0](LICENSE). The notices in
individual files apply to the material they cover.
