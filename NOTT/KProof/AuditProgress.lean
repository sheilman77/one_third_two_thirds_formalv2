module

public import NOTT.KProof.ProgressTheorem

@[expose] public section

/-! Downstream checks only. Nothing in the proof imports this module. -/

-- Check the full type without relying on argument inference or adding hypotheses.
example : ∀ (P : Type) [Finite P] [PartialOrder P],
    ¬ Std.Total (α := P) (· ≤ ·) → ∀ total_ext : Set (OrderHom P ℕ),
    (∀ σ, σ ∈ total_ext ↔ Set.range σ = Set.Icc 1 (Nat.card P)) →
    ∃ x y : P, ({σ ∈ total_ext | σ x < σ y}.ncard / total_ext.ncard : ℚ)
      ∈ Set.Icc (1/3) (2/3) :=
  @Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3

#check @Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3
#check @Conjecture_1_3_to_2_3.injective_of_range
#print axioms KahnSaks.kahn_saks_logConcave
#print axioms NOTT.logConcavity


open Lean in
run_cmd do
  let standard := #[``propext, ``Classical.choice, ``Quot.sound]
  for decl in [``KahnSaks.kahn_saks_logConcave, ``NOTT.logConcavity,
      ``NOTTKernel.ordered, ``NOTTKernel.Progress.cover, ``NOTTKernel.countBounds,
      ``Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3] do
    let axs ← collectAxioms decl
    unless axs.all (standard.contains ·) do
      throwError "Unexpected dependency in {decl}: {axs}"
  logInfo "Checked the full statement and found only standard axioms."
#print axioms Conjecture_1_3_to_2_3.conjecture_1_3_to_2_3
