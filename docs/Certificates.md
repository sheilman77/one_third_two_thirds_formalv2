# Optimized finite certificates

The previous submission at [11616d8](https://github.com/sheilman77/one_third_two_thirds_formalv2/tree/11616d850bd04990e8e49d26002b87e9e7a03103)
and this version ask Lean to exclude the same 11,102 keys in 791 groups.
The new source keeps all 292,912 gate obligations. It preserves the statement,
comparison configuration and permitted axioms.

| Measure | Previous | Current |
|---|---:|---:|
| Child visits, all cases | 55,655,658 | 4,344,796 |
| Generated modules in Run and Paged | 18,982 | 9,925 |
| Recovered bytes in these two trees | 3,287,309,101 | 165,507,800 |
| Occurrences of `decide +kernel` in these trees | 1,241,844 | 133,672 |

The 1,177 cases outside those two trees account for 61,576 visits.
The other 9,925 keep their original import paths, with all checkpoints
for a board now in one module. The historical page names in paths identify
the original cases. The new segment bound is 192 child visits.

## Why the work decreases

### Shorter certificates by reweighting valid inequalities

A nonnegative integer linear combination of the ordinary rules already checked by the proof can change the work needed to verify a case. For a fixed prefix we keep its ideals, gates, transitions, denominator and strict slack. We allow the weight of each eligible ordinary row to change by an integer multiple of the denominator, subject to nonnegative final weights. This can introduce an additional row if its hypotheses hold. The other rules retain their weights.

If a coefficient has original numerator \(a\) and denominator \(d>0\), a change by \(d b\) changes its rounded coefficient by exactly \(b\). The identity \(\lfloor (a+d b)/d\rfloor=\lfloor a/d\rfloor+b\) holds also for negative numerators. This makes every gate price, edge cost and initial charge affine in the proposed changes. For any fixed sequence of full and difference steps, the counts are independent of the weights and the propagated costs are also affine.

The search uses linear programming to find weights favoring early termination. For each site \(z\) it introduces a lower bound \(C_z\) on the cost of completing a path. The terminal bound is zero, and an edge from \(z\) to \(y\) of cost \(e\) imposes \(C_z\leq e+C_y\). A nonnegative deficit measures how far a state's normalized residual cost \(b_z/a_z+C_z\) can fall below zero over selected test states with \(a_z>0\). We can take either the largest deficit or the sum of the deficits at each site. The objective minimizes a weighted sum across sites, emphasizing those whose failure would trigger many recursive calls. Searches consider states after the initial full move or after one further move and can add constraints for paths whose terminal signs failed.

The optimization uses floating point only to propose candidate certificates. Some candidates interpolate the proposed weights with the originals before rounding. The search rounds the weight changes to integers, reconstructs the wire using integer arithmetic, chooses full and difference step hints, and retains improvements that pass the exact sign check. The original Lean verifier's checks of each packet, board and recursive sign proof remain the authority. Neither an LP solver's result nor a search hint serves as a new axiom.

The search changed the packet weights on 9,232 boards and reduced the visit
count on 9,620. For each board, the change in every integer charge was also
checked against the old board with exact arithmetic. The search kept the
same case key, denominator, slack and multiplicities. A zero visit count
means that the initial gate test closed without recursively testing children.

### Faster calculations inside Lean

1. [Natural.lean](../NOTT/KProof/Natural.lean) stores a nonnegative count
   and two nonnegative integer totals per cell. The signed cost is their
   difference. It proves that the encoded steps decode to the existing sparse
   recurrences. It checks the nonnegativity condition when reading saved states.
   Direct recursion over lists and natural numbers reduces the work done
   by the kernel on each cell.
2. [NaturalStart.lean](../NOTT/KProof/NaturalStart.lean) checks one initial
   state per board, with the site index tied to the actual image by the
   existing refresh theorem. Batches of short gate checks reuse the state.
   For long gates Lean checks both ends of every segment, including the
   cursor and the full remaining stack, then joins the proofs.
3. [FastBoard.lean](../NOTT/KProof/FastBoard.lean) skips zero coefficients
   under a proved equality. It checks the image directly against the inspected
   packet and the ordered ideals. Its link theorem establishes the same
   hypotheses consumed by the existing gate soundness proof. This removes a
   redundant serialization and parse. The original header check still
   requires valid bounds for remaining costs. The proof combines Link.tests,
   OrderData.clear, Approved.numeric and the same closure argument as
   Direct.impossible.

### Independent checks of the generated data

A second traversal used C++ with overflow trapping on signed integer operations and 128-bit state variables to replay the 9,925 regenerated cases. A separate decoder compared the compressed Lean commands against the resulting states. All 9,925 initial states, 13,679 stored checkpoints containing 31,685 frames, and 574,892 full-step hints matched. A check of all 306,732 sites compared the generated arrays and search indexes to the wire. The case keys, packets, and choice lists also matched the regenerated evidence file. The evidence for the other 1,177 cases is byte-for-byte unchanged after decompression.

The traversal measured the following operation counts in the regenerated cases, excluding the initial gate steps.

| Operation | Before | After | Reduction factor |
|---|---:|---:|---:|
| Recursive child visits | 55,594,082 | 4,283,220 | 12.98× |
| Cells in the visited cones | 301,504,889 | 38,981,536 | 7.73× |
| Active predecessor edges | 390,743,966 | 62,938,169 | 6.21× |

Each remaining visit touches more cells on average. The visit count therefore cannot establish the reduction in kernel runtime by itself. The data checks are independent of Lean's kernel and give no assurance about successful elaboration or the Palomar resource limit.


The original executable gate checker also accepted all 9,925 regenerated
traversals. The entire Lean build and independent Palomar verification remain
outstanding. See the main README for full verification commands.

## Inspect or expand the Lean commands

Each module imports its dependencies and uses [the original reader](../NOTT/Certificates.lean)
to decompress its own bounded UTF-8 command stream. Lean parses the commands
and checks the proof terms. The reader accepts no serialized proof objects.
Use Python 3.10 or later with the standard lzma module.

```sh
python3 verify.py
python3 inspect_certificates.py NOTT/KProof/Run/R00010.lean
python3 inspect_certificates.py NOTT/KProof/Paged/R00091/L96P1/End.lean
python3 inspect_certificates.py --jobs 2
```

The inspection script hashes the uncompressed commands preceded by their
ordinary import list. It compares these hashes with the [optimized source
inventory](../data/optimized-SHA256SUMS). The root manifest covers the
exact compressed bytes and module wrappers. The old formalv2 inventory
is retained solely for provenance.

For an independent build from plain source, use a new directory outside this
checkout. This export writes ordinary Lean 4.37 modules and omits the reader.

```sh
python3 inspect_certificates.py --expand ../balance-plain --jobs 2
cd ../balance-plain
lake exe cache get
lake build +Verify:olean +Challenge:olean +Solution:olean
```

Retain the compact tree for preflight. Rebuild from a clean output directory
after any change to a payload. The wrapper digest and both manifests must
correspond to the new contents.

## Local kernel measurements

The same eight keys from Run were profiled on both versions using Lean 4.37.0.
For each compiled module the harness loaded its imports and then replayed the
module declarations through Lean's kernel. These are summed process CPU times.
The times exclude compilation, import loading, export and external checkers.

| Paired workload | Previous CPU seconds | New CPU seconds | Ratio |
|---|---:|---:|---:|
| Sign computations including initialization | 596.91 | 29.59 | 20.17× |
| Complete case modules through the exclusion theorem | 761.29 | 46.83 | 16.26× |

The eight boards cover several ranges of original child counts. Results
depend on the mix of boards. The selection excludes the original Paged
cases and all original cases with 10,000 or more child visits. The ratio is
the total old time divided by total new time. It does not predict the
wall-clock time for the complete project.

Five additional optimized proofs passed compilation and replay. They include
the largest remaining traversal R05912 (147.73 CPU seconds),
the longest input packet R01567 (62.54 CPU seconds), and
the largest serialized graph R05827 (95.90 CPU seconds).
All 13 exclusions reported only propext, Classical.choice and Quot.sound.
These additional cases are outside the paired totals.

The interpreter checked all 9,925 optimized inputs against the existing
packet inspection, rounding, board construction, order and link checks.
This separate test used the integer data directly. It cannot certify the
full set of generated Lean declarations. A full build and independent Palomar
run are still needed.
