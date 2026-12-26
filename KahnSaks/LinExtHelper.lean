module

public import Mathlib.Order.Extension.Linear
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Tactic.Linarith

@[expose] public section

open Classical
noncomputable section
namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

abbrev N (α : Type*) [Fintype α] := Fintype.card α

def IsLinExt (f : α ≃ Fin (N α)) : Prop :=
  ∀ a b : α, a ≤ b → f a ≤ f b

/-- An explicit order-preserving bijection to `Fin n` from any finite linear-order relation. -/
def rankEquivOfIsLinearOrder {β : Type*} [Fintype β] [DecidableEq β]
    (s : β → β → Prop) (hs : IsLinearOrder β s) : β ≃ Fin (Fintype.card β) := by
  classical
  let pred : β → Finset β := fun a => Finset.univ.filter (fun b => s b a ∧ ¬ s a b)
  let rk : β → ℕ := fun a => (pred a).card
  have rk_lt : ∀ a, rk a < Fintype.card β := by
    intro a
    have hss : pred a ⊂ (Finset.univ : Finset β) := by
      rw [Finset.ssubset_iff_subset_ne]
      refine ⟨Finset.subset_univ _, ?_⟩
      intro heq
      have hmem : a ∈ pred a := by rw [heq]; simp
      simpa [pred] using hmem
    simpa [rk] using Finset.card_lt_card hss
  let f : β → Fin (Fintype.card β) := fun a => ⟨rk a, rk_lt a⟩
  have rk_lt_of_lt : ∀ {a b : β}, s a b → ¬ s b a → rk a < rk b := by
    intro a b hab hba
    have hsub : pred a ⊆ pred b := by
      intro c hc
      simp only [pred, Finset.mem_filter, Finset.mem_univ, true_and] at hc ⊢
      refine ⟨hs.trans c a b hc.1 hab, ?_⟩
      intro hbc
      exact hba (hs.trans b c a hbc hc.1)
    have hss : pred a ⊂ pred b := by
      rw [Finset.ssubset_iff_subset_ne]
      refine ⟨hsub, ?_⟩
      intro heq
      have hamem : a ∈ pred b := by
        simp only [pred, Finset.mem_filter, Finset.mem_univ, true_and]
        exact ⟨hab, hba⟩
      rw [← heq] at hamem
      simpa [pred] using hamem
    exact Finset.card_lt_card hss
  have f_inj : Function.Injective f := by
    intro a b hab
    have hcard : rk a = rk b := congrArg Fin.val hab
    rcases hs.total a b with h | h
    · by_cases hba : s b a
      · exact hs.antisymm a b h hba
      · have hlt := rk_lt_of_lt h hba
        omega
    · by_cases hab' : s a b
      · exact hs.antisymm a b hab' h
      · have hlt := rk_lt_of_lt h hab'
        omega
  have f_bij : Function.Bijective f :=
    (Fintype.bijective_iff_injective_and_card f).mpr ⟨f_inj, by simp⟩
  exact Equiv.ofBijective f f_bij

lemma rankEquivOfIsLinearOrder_le {β : Type*} [Fintype β] [DecidableEq β]
    (s : β → β → Prop) (hs : IsLinearOrder β s) {a b : β} (hab : s a b) :
    rankEquivOfIsLinearOrder s hs a ≤ rankEquivOfIsLinearOrder s hs b := by
  by_cases heq : a = b
  · subst heq; exact le_refl _
  · have hba : ¬ s b a := fun h => heq (hs.antisymm a b hab h)
    have hlt : (rankEquivOfIsLinearOrder s hs a).val < (rankEquivOfIsLinearOrder s hs b).val := by
      -- unfolding construction
      change (Finset.univ.filter (fun c => s c a ∧ ¬ s a c)).card <
        (Finset.univ.filter (fun c => s c b ∧ ¬ s b c)).card
      have hsub : Finset.univ.filter (fun c => s c a ∧ ¬ s a c) ⊆
          Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
        intro c hc
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hc ⊢
        refine ⟨hs.trans c a b hc.1 hab, ?_⟩
        intro hbc
        exact hba (hs.trans b c a hbc hc.1)
      have hss : Finset.univ.filter (fun c => s c a ∧ ¬ s a c) ⊂
          Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
        rw [Finset.ssubset_iff_subset_ne]
        refine ⟨hsub, ?_⟩
        intro heqset
        have hamem : a ∈ Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
          simp only [Finset.mem_filter, Finset.mem_univ, true_and]
          exact ⟨hab, hba⟩
        rw [← heqset] at hamem
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hamem
        exact hamem.2 (hs.refl a)
      exact Finset.card_lt_card hss
    exact Fin.le_def.mpr (le_of_lt hlt)

lemma rankEquivOfIsLinearOrder_lt {β : Type*} [Fintype β] [DecidableEq β]
    (s : β → β → Prop) (hs : IsLinearOrder β s) {a b : β} (hab : s a b) (hne : a ≠ b) :
    rankEquivOfIsLinearOrder s hs a < rankEquivOfIsLinearOrder s hs b := by
  have hba : ¬ s b a := fun h => hne (hs.antisymm a b hab h)
  change (Finset.univ.filter (fun c => s c a ∧ ¬ s a c)).card <
    (Finset.univ.filter (fun c => s c b ∧ ¬ s b c)).card
  have hsub : Finset.univ.filter (fun c => s c a ∧ ¬ s a c) ⊆
      Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
    intro c hc
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hc ⊢
    refine ⟨hs.trans c a b hc.1 hab, ?_⟩
    intro hbc
    exact hba (hs.trans b c a hbc hc.1)
  have hss : Finset.univ.filter (fun c => s c a ∧ ¬ s a c) ⊂
      Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
    rw [Finset.ssubset_iff_subset_ne]
    refine ⟨hsub, ?_⟩
    intro heqset
    have hamem : a ∈ Finset.univ.filter (fun c => s c b ∧ ¬ s b c) := by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨hab, hba⟩
    rw [← heqset] at hamem
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hamem
    exact hamem.2 (hs.refl a)
  exact Finset.card_lt_card hss

lemma exists_linExt_xy {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) :
    ∃ f : α ≃ Fin (N α), IsLinExt f ∧ f x < f y := by
  classical
  let r : α → α → Prop := fun a b => a ≤ b ∨ (a ≤ x ∧ y ≤ b)
  have hr : IsPartialOrder α r :=
    { refl := fun a => Or.inl (le_refl a)
      trans := by
        intro a b c hab hbc
        rcases hab with hab | ⟨hax, hyb⟩
        · rcases hbc with hbc | ⟨hbx, hyc⟩
          · exact Or.inl (le_trans hab hbc)
          · exact Or.inr ⟨le_trans hab hbx, hyc⟩
        · rcases hbc with hbc | ⟨hbx, hyc⟩
          · exact Or.inr ⟨hax, le_trans hyb hbc⟩
          · exact Or.inr ⟨hax, hyc⟩
      antisymm := by
        intro a b hab hba
        rcases hab with hab | ⟨hax, hyb⟩
        · rcases hba with hba | ⟨hbx, hya⟩
          · exact le_antisymm hab hba
          · exact absurd (le_trans hya (le_trans hab hbx)) hnot
        · rcases hba with hba | ⟨hbx, hya⟩
          · exact absurd (le_trans hyb (le_trans hba hax)) hnot
          · exact absurd (le_trans hya hax) hnot }
  obtain ⟨s, hs, hrs⟩ := extend_partialOrder r
  let f := rankEquivOfIsLinearOrder s hs
  refine ⟨f, ?_, ?_⟩
  · intro a b hab
    exact rankEquivOfIsLinearOrder_le s hs (hrs a b (Or.inl hab))
  · have hxyr : s x y := hrs x y (Or.inr ⟨le_refl x, le_refl y⟩)
    exact rankEquivOfIsLinearOrder_lt s hs hxyr hxy

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

theorem rankEquivOfIsLinearOrder_le_iff {β : Type*} [Fintype β] [DecidableEq β]
    (s : β → β → Prop) (hs : IsLinearOrder β s) (a b : β) :
    rankEquivOfIsLinearOrder s hs a ≤ rankEquivOfIsLinearOrder s hs b ↔ s a b := by
  constructor
  · intro hle
    by_cases heq : a = b
    · subst heq; exact hs.refl a
    · rcases hs.total a b with hab | hba
      · exact hab
      · have hlt := rankEquivOfIsLinearOrder_lt s hs hba (Ne.symm heq)
        exact absurd hle (not_le_of_gt hlt)
  · exact rankEquivOfIsLinearOrder_le s hs

lemma exists_linExt_sorted {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) {t : α → ℝ}
    (htmono : ∀ a b : α, a ≤ b → t a ≤ t b) (htxy : t x ≤ t y) :
    ∃ f : α ≃ Fin (N α), IsLinExt f ∧ f x < f y ∧
      ∀ a b : α, f a ≤ f b → t a ≤ t b := by
  classical
  obtain ⟨f0, hf0_ext, hf0_xy⟩ := exists_linExt_xy hxy hnot
  let s : α → α → Prop := fun a b => t a < t b ∨ (t a = t b ∧ f0 a ≤ f0 b)
  have hs : IsLinearOrder α s :=
    { refl := fun a => Or.inr ⟨rfl, le_refl _⟩
      trans := by
        intro a b c hab hbc
        rcases hab with hab | ⟨habt, habf⟩
        · rcases hbc with hbc | ⟨hbct, hbcf⟩
          · exact Or.inl (lt_trans hab hbc)
          · exact Or.inl (by rw [hbct] at hab; exact hab)
        · rcases hbc with hbc | ⟨hbct, hbcf⟩
          · exact Or.inl (by rw [habt]; exact hbc)
          · exact Or.inr ⟨by rw [habt, hbct], le_trans habf hbcf⟩
      antisymm := by
        intro a b hab hba
        rcases hab with hab | ⟨habt, habf⟩
        · rcases hba with hba | ⟨hbat, hbaf⟩
          · exact absurd (lt_asymm hab hba) (fun h => h)
          · exact absurd hbat.symm (ne_of_lt hab)
        · rcases hba with hba | ⟨hbat, hbaf⟩
          · exact absurd habt.symm (ne_of_lt hba)
          · have hfeq : f0 a = f0 b := le_antisymm habf hbaf
            exact f0.injective hfeq
      total := by
        intro a b
        rcases lt_trichotomy (t a) (t b) with hlt | heq | hgt
        · exact Or.inl (Or.inl hlt)
        · rcases le_total (f0 a) (f0 b) with hle | hle
          · exact Or.inl (Or.inr ⟨heq, hle⟩)
          · exact Or.inr (Or.inr ⟨heq.symm, hle⟩)
        · exact Or.inr (Or.inl hgt) }
  let f := rankEquivOfIsLinearOrder s hs
  have hsxy : s x y := by
    rcases lt_or_eq_of_le htxy with hlt | heq
    · exact Or.inl hlt
    · exact Or.inr ⟨heq, le_of_lt hf0_xy⟩
  refine ⟨f, ?_, ?_, ?_⟩
  · intro a b hab
    apply (rankEquivOfIsLinearOrder_le_iff s hs a b).mpr
    have hta : t a ≤ t b := htmono a b hab
    rcases lt_or_eq_of_le hta with hlt | heq
    · exact Or.inl hlt
    · exact Or.inr ⟨heq, hf0_ext a b hab⟩
  · exact rankEquivOfIsLinearOrder_lt s hs hsxy hxy
  · intro a b hle
    have hsab : s a b := (rankEquivOfIsLinearOrder_le_iff s hs a b).mp hle
    rcases hsab with hlt | ⟨heq, _⟩
    · exact le_of_lt hlt
    · exact le_of_eq heq

end KahnSaks
