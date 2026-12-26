module

public import NOTT.Statement
public import KahnSaksMain

@[expose] public section

/-! Relate Kahn–Saks's monotone bijections to the integer ranks used by NOTT. -/

namespace NOTT
open Insertion.Rank Insertion.Thirds

variable {P : Type}

/-- The reflexive closure of a strict order. Its strict relation is definitionally `R`. -/
@[instance_reducible]
private def orderOfStrict {R : P → P → Prop} (o : Strict R) : PartialOrder P where
  le a b := a = b ∨ R a b
  lt := R
  le_refl _ := Or.inl rfl
  le_trans := by
    rintro a b c (rfl | hab) h
    · exact h
    rcases h with rfl | hbc
    · exact Or.inr hab
    exact Or.inr (o.trans hab hbc)
  le_antisymm := by
    rintro a b (h | hab) (g | hba)
    · exact h
    · exact h
    · exact g.symm
    · exact (o.irrefl _ (o.trans hab hba)).elim
  lt_iff_le_not_ge := by
    intro a b
    constructor
    · intro hab
      refine ⟨Or.inr hab, ?_⟩
      rintro (rfl | hba)
      · exact o.irrefl _ hab
      exact o.irrefl _ (o.trans hab hba)
    · rintro ⟨rfl | hab, h⟩
      · exact (h (Or.inl rfl)).elim
      exact hab

section
variable [Fintype P]

private def ranks (f : P ≃ Fin (Fintype.card P)) (x : P) : ℤ := (f x).val

private theorem ranks_injective : Function.Injective (ranks (P := P)) := by
  intro f g h
  ext x
  have e := congrFun h x
  unfold ranks at e
  omega

variable [PartialOrder P]

private theorem listing_of_equiv {f : P ≃ Fin (Fintype.card P)} (hf : KahnSaks.IsLinExt f) :
    Listing (· < ·) (Fintype.card P) (ranks f) := by
  unfold ranks
  refine ⟨Int.natCast_nonneg _, fun x => ⟨Int.natCast_nonneg _, by omega⟩, ?_, ?_, ?_⟩
  · intro a b h
    exact f.injective (Fin.ext (by omega))
  · intro k lo hi
    obtain ⟨a, ha⟩ := f.surjective ⟨k.toNat, by omega⟩
    exact ⟨a, by rw [ha]; exact Int.toNat_of_nonneg lo⟩
  · intro a b hab
    have h := hf a b hab.le
    have ne := f.injective.ne hab.ne
    omega

private theorem equiv_of_listing {g : P → ℤ} (l : Listing (· < ·) (Fintype.card P) g) :
    ∃ f : P ≃ Fin (Fintype.card P), KahnSaks.IsLinExt f ∧ ranks f = g := by
  let f (a : P) : Fin (Fintype.card P) := ⟨(g a).toNat, by have := l.bound a; omega⟩
  have val (a : P) : ((f a).val : ℤ) = g a := Int.toNat_of_nonneg (l.bound a).1
  have bij : Function.Bijective f := by
    constructor
    · intro a b h
      exact l.unique (by rw [← val a, ← val b, h])
    · intro k
      obtain ⟨a, ha⟩ := l.full k.val (Int.natCast_nonneg _) (by omega)
      exact ⟨a, Fin.ext (by have := val a; omega)⟩
  refine ⟨Equiv.ofBijective f bij, ?_, funext val⟩
  intro a b hab
  change f a ≤ f b
  rcases hab.eq_or_lt with rfl | h
  · exact le_rfl
  have := l.respects h
  have := val a
  have := val b
  omega

/-- Both enumerations count the same extensions once each, with a signed difference. -/
theorem distance_eq_eCount [DecidableEq P] {E : List (P → ℤ)}
    (l : Enumerates (· < ·) (Fintype.card P) E) (x y : P) (k : ℤ) :
    distance E x y k = KahnSaks.eCount x y k := by
  classical
  unfold distance KahnSaks.eCount
  rw [← List.toFinset_card_of_nodup (l.unique.filter _),
    ← Finset.card_image_of_injective _ (ranks_injective (P := P))]
  apply congrArg Finset.card
  ext g
  rw [List.mem_toFinset, List.mem_filter, decide_eq_true_eq, l.exactList, Finset.mem_image]
  constructor
  · rintro ⟨hg, hk⟩
    obtain ⟨f, hf, rfl⟩ := equiv_of_listing hg
    exact ⟨f, Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hf⟩, hk⟩, rfl⟩
  · rintro ⟨f, h, rfl⟩
    obtain ⟨hf, hk⟩ := Finset.mem_filter.mp h
    exact ⟨listing_of_equiv (Finset.mem_filter.mp hf).2, hk⟩
end

/-- Discharges the universal hypothesis, including the auxiliary orders used by NOTT. -/
theorem logConcavity : Insertion.Thirds.LogConcavity := by
  classical
  intro P R B E o w l _ x y _ k hk
  let _ : PartialOrder P := orderOfStrict o
  let _ : Fintype P := ⟨B.toFinset, fun a => List.mem_toFinset.mpr (w.covers a)⟩
  have card : Fintype.card P = B.length := List.toFinset_card_of_nodup w.unique
  have e : Enumerates (· < ·) (Fintype.card P) E := by rw [card]; exact l
  simp only [distance_eq_eCount e]
  have h := KahnSaks.kahn_saks_logConcave x y (k := k + 1) (Or.inl (by omega))
  rw [show k + 1 - 1 = k by omega, show k + 1 + 1 = k + 2 by omega, pow_two] at h
  exact h

#print axioms logConcavity
end NOTT
