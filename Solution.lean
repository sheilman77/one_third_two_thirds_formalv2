module

/-
Copyright 2025 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

The theorem statement is adapted from google-deepmind/formal-conjectures,
FormalConjectures/Wikipedia/conjecture_1_3_to_2_3.lean. This file restates
the type from formalv2's Verify.lean under a new name for Palomar.
-/

public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.Interval.Set.Defs
public import NOTT.KProof.ProgressTheorem

public section

/-!
# The 1/3–2/3 conjecture

This is Conjecture 1.1, equation (1.1), in Hexagon 2612.03278v1
by Max Aires, Minhao Bai, Swee Hong Chan and Steven Heilman.
The paper derives this statement from its stronger Theorem 1.2.

Each linear extension ranks the elements bijectively from 1 to the size
of the poset. An order-preserving map with exactly this range is
automatically injective by the equality of the two finite cardinalities.

The equivalence defining total_ext ensures that every such ranking
is counted once. Counting the rankings with x before y and dividing
by the total gives the exact probability for a uniform linear extension.
Both endpoints of the interval are included.
-/

/-- Every finite nonchain has a pair with relative order probability
between one third and two thirds, inclusive. -/
theorem BalanceSubmission.main_result : ∀ (P : Type) [Finite P] [PartialOrder P],
    ¬ Std.Total (α := P) (· ≤ ·) → ∀ total_ext : Set (OrderHom P ℕ),
    (∀ σ, σ ∈ total_ext ↔ Set.range σ = Set.Icc 1 (Nat.card P)) →
    ∃ x y : P, ({σ ∈ total_ext | σ x < σ y}.ncard / total_ext.ncard : ℚ)
      ∈ Set.Icc (1/3) (2/3) := by
  exact @Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3
