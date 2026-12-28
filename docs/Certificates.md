# Performance and verification of the 1/3–2/3 proof

The target is a **four-hour combined run** on Palomar. The last step for establishing
that time is a full Palomar preflight on the new commit. This archive is a candidate for
that test. It has not been submitted.

## Work removed

| Quantity | Timed-out submission | Previous optimized version | This version |
| --- | ---: | ---: | ---: |
| Cases | 11,102 | 11,102 | 11,102 |
| Groups used in the proof | 791 | 791 | 791 |
| Initial gates covered | 292,912 | 292,912 | 292,912 |
| Initial gates traversed explicitly | 292,912 | 292,912 | 114,138 |
| Recursive child visits | 4,344,796 | 2,062,660 | 1,372,634 |
| Cells in those children | 39,305,076 | 17,690,221 | 10,552,253 |
| Generated modules | 10,317 | 2,150 | 2,150 |

The baseline is [21388f4](https://github.com/sheilman77/one_third_two_thirds_formalv2/tree/21388f4731717ddd841ffc9ae70391e352048105).
The previous optimized version was distributed as OneThird_Palomar_Faster.zip.
The data in the last two columns use the same case keys, coefficient packets, site
tables and image definitions. The current proof chooses different traversals.
It saves 61.0% of explicit initial gates and 33.5% of child visits compared with the
previous version. The number of child visits decreased for 8,366 cases, stayed the
same for 2,713 and increased for 23. The search prioritized the number of cells
processed. R02513 has the most child visits at 6,057. There are 2,094 cases where
the first test certifies all admissible gates without any traversal.

## Why the faster check suffices

1. [First.lean](../NOTT/First.lean) proves that admissibility is upward closed. When
   the board permits the intersection argument, all failing coordinates above a gate
   lie above their intersection. A tested move at that intersection covers this part
   of the state. The potential argument handles the rest. Lean checks the hypotheses,
   including the price condition, and retains the original gate list when needed.
   An initial move may now be a difference or a full step. The proof recovers the
   required full-step conclusion by induction. See also [GateMerge](../NOTT/GateMerge.lean),
   [GatePrune](../NOTT/GatePrune.lean) and [GateSound](../NOTT/GateSound.lean).
2. [FastBoard.lean](../NOTT/KProof/FastBoard.lean) constructs the order and coefficient
   data from the packet. It groups the fees, checks predecessor edges and verifies
   each upper cone using a predecessor's checked cone when possible.
3. [Rapid.lean](../NOTT/KProof/Rapid.lean) builds two columns in one ordered pass.
   The full value goes to successors. The selected value, either the full value or
   its difference, goes to the next recursive call. The pass also records all failing
   coordinates. The proof of `next_ok` establishes both facts. A natural number
   records each gate's proof choices, with one final sentinel bit. A failed sign test
   or exhausted depth returns zero, which propagates through the traversal.
   `run_ok` turns successful evaluation into a mathematical witness.
4. [Swift.lean](../NOTT/KProof/Swift.lean) computes the initial values directly from
   the board. Each generated case proves `Rapid.certify row view qs = true` by
   `decide +kernel`. One computation checks the board, remaining cost bounds, initial
   list and recursive decisions. `FastBoard.certified` turns this result into the
   exclusion used in [Progress.lean](../NOTT/KProof/Progress.lean).
5. [FastMesh.lean](../NOTT/FastMesh.lean) gives equality proofs for the reduced
   arithmetic used by all 116 rectangle files. The shared charge and skip tables
   also use primitive natural-number operations with proved equivalences.

The input format is in [data/README.md](../data/README.md). Source validation
reconstructs each initial column and gate list from the Lean literals and compares
the evidence with the reference archive. The mathematical argument uses Lean
proofs throughout. No Python output, timing result or external evaluator is a premise.

## Replay measurements

The sample benchmark selects one case at the midpoint of each of 96 equal bins
of the ordered inventory. A second sample uses the quarter point in each bin.
Each export includes the complete case computation. In the earlier package
this was reached through the `passBoard` and `passSigns` declarations, and here
through `checked`. These timings exclude the full application of the mathematical
proof. They use Lean 4.37.0 on x86-64 Linux and four jobs for con-ron.

| 96-case numerical export | Lean default kernel | con-ron |
| --- | ---: | ---: |
| Previous version, midpoint, historical run | 177.001 s | 23.313 s |
| Previous version, midpoint, historical repeat | 171.511 s | 25.185 s |
| Current midpoint, fresh build | 57.216 s | 15.255 s |
| Current quarter, shared machine during other builds | 110.211 s | 15.146 s |
| Current quarter, second run | 78.272 s | 11.390 s |
| Current midpoint, final paired test | 55.939 s | 9.863 s |
| Current quarter, final paired test | 62.188 s | 11.253 s |

Both checkers accepted every export shown. The final paired test replayed the two
samples consecutively after the other builds finished. The midpoint and quarter
samples include 94,453 and 115,432 cell evaluations respectively. Their combined
209,885 cells are close to the 210,575 expected by proportional sampling.
The two groups have 13,808 and 14,178 recursive child visits. Case difficulty,
parallel activity and hardware affect the times. The earlier version's measurements
are from its own release report. They were not made side by side with this run.

Both checkers also accepted separate exports for the eight development cases and
for R09139, R02513, R05912, R01567 and R05827. The latter set includes the largest
individual proof word and the case with the most total visits.

| Shared computations exported separately | Lean default kernel | con-ron |
| --- | ---: | ---: |
| All 116 rectangle results | 997.975 s | 132.404 s |
| Three charge results and 650 skip theorems | 660.215 s | 59.741 s |

The rectangles and the charge and skip tables passed both checkers. These are
separate large groups, with some shared Lean dependencies. Their sum gives a
rough allowance for those groups in a joint run. It does not include all
remaining mathematical proofs.

## Estimating the four-hour budget

This **planning calculation** estimates part of the runtime.
It uses measurements on this Linux host and assumes the same per-core speed
for the numerical work on Palomar.

| Component | Approximate minutes | Calculation |
| --- | ---: | --- |
| Numerical replay with both checkers | 134.2 | Sum the final paired rows and multiply by 11,102 / 192 |
| Two shared replay groups | 30.8 | Sum the four shared timings |
| Fresh shared build | 7.6 | 455.194 seconds with seven Lake workers, without Mathlib |
| Build of case modules | 22.3 | 105.381 CPU seconds for a build covering 125 cases, scaled to seven effective cores |
| **Subtotal** | **194.9** | **About 45 minutes remain before four hours** |

The case-build estimate uses the incremental build of the 96 midpoint cases plus
the first two groups covering 29 cases. That build also compiled proof helpers and
some additional rows in shared files. The sample's grouping differs from the full
source tree. The previous Palomar report recorded 61,336 CPU seconds in 8,432
elapsed seconds for the solution build on a 16-CPU runner, motivating the assumption of
seven effective cores. The default kernel itself runs largely on one core.

Unmeasured costs include dependency setup, the Mathlib portion of the project,
other shared proof checks, assembling the whole solution, the full export, and
Palomar's additional checks. The earlier timeout report showed about 80 seconds for
solution export alone. Running the estimate with the fresh midpoint and the second
quarter timings gives a subtotal of 217.0 minutes. Resource contention could
exhaust the remaining allowance. Only a complete run can establish the margin.

## What passed

- All 2,856 Lean import headers parsed. Lean's parser accepted the complete syntax of
  all 2,150 generated modules. The import graph, source digests, all 11,102 case
  applications, group assignments, gate lists and evidence rows passed the source checks.
- The endpoint, reduction, `Challenge.lean`, `Solution.lean`, comparator configuration,
  toolchain and dependency pins matched the previous candidate byte for byte. The
  comparator configuration also matched the hash in the failed Palomar report.
- A separate executable Lean implementation of the board check, proved equivalent
  to `FastBoard.check`, accepted all 11,102 inputs. An auxiliary executable implementation
  of the sign traversal using structural recursion checked the initial states, suffixes,
  gate lists and proof choices on all 11,102 cases. These are data checks. No
  executable diagnostic supplies a theorem to the submission.
- A fresh build with the standard Lean library compiled the revised shared dependencies,
  the checking proofs and the midpoint sample. The first two original group proofs
  also compiled against the regenerated modules. The axiom reports for these proofs
  and the sampled exclusions contain only `propext`, `Classical.choice` and `Quot.sound`.
- **Still required** — a full Mathlib build, the complete `Solution` and statement
  audit, and a full Palomar preflight. This environment blocked the Bubblewrap
  network namespace setup used for the sandboxed comparator. The exported samples
  were checked directly by the two Lean 4.37.0 checkers. The logs in `reports/`
  concern a historical release.

## Reproduce the timing test

From this project's root on x86-64 Linux with the pinned Lean executables available,
run one of the following commands. Each uses its own temporary build directory.

```sh
python3 sample_replay.py --count 96 --jobs 6
python3 sample_replay.py --count 96 --quarter --jobs 6
```

The first command uses the midpoint sample and the second uses the disjoint quarter
sample. Both print times for the numerical part and the amount of the four-hour target
left for other work under straight-line scaling. A slower local machine can exceed
the target even if the Palomar runner meets it. For a full test use the
[Palomar instructions](Palomar.md).
