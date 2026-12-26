module

-- Modified for the Lean 4.37 module system and Palomar in December 2026.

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

Statement: google-deepmind/formal-conjectures,
FormalConjectures/Wikipedia/conjecture_1_3_to_2_3.lean.
The proof and the correspondence with NOTT's extension lists are new here.
-/
public import Bridge
public import Mathlib.Order.Interval.Finset.Nat
public import NOTT.KProof.FromTree
public import NOTT.KProof.Join

@[expose] public section

namespace Conjecture_1_3_to_2_3
open Insertion.Rank

/-- The stated range has as many elements as the domain. No order is needed here. -/
theorem injective_of_range {P : Type} [Finite P] (σ : P → ℕ)
    (h : Set.range σ = Set.Icc 1 (Nat.card P)) : Function.Injective σ := by
  have e : (σ '' Set.univ).ncard = (Set.univ : Set P).ncard := by
    rw [Set.image_univ, h, Set.ncard_univ]
    simpa [← Set.ncard_coe_finset] using Nat.card_Icc 1 (Nat.card P)
  exact Set.injOn_univ.mp (Set.injOn_of_ncard_image_eq e)

section
variable {P : Type} [PartialOrder P]

private def zeroBased (σ : OrderHom P ℕ) (x : P) : ℤ := (σ x : ℤ) - 1

private theorem zeroBased_injective : Function.Injective (zeroBased (P := P)) := by
  intro σ τ h
  ext x
  have e := congrFun h x
  unfold zeroBased at e
  omega

variable [Fintype P]

/-- Subtracting one gives an order-respecting bijective ranking starting at zero. -/
private theorem listing_of_range (σ : OrderHom P ℕ)
    (h : Set.range σ = Set.Icc 1 (Nat.card P)) :
    Listing (· < ·) (Fintype.card P) (zeroBased σ) := by
  have unique := injective_of_range σ h
  rw [Nat.card_eq_fintype_card] at h
  have bound (x : P) : 1 ≤ σ x ∧ σ x ≤ Fintype.card P := by
    have hx : σ x ∈ Set.range σ := ⟨x, rfl⟩
    rwa [h, Set.mem_Icc] at hx
  unfold zeroBased
  refine ⟨Int.natCast_nonneg _, fun x => by have := bound x; omega, ?_, ?_, ?_⟩
  · intro a b e
    exact unique (by omega)
  · intro k lo hi
    have hk : k.toNat + 1 ∈ Set.range σ := by rw [h, Set.mem_Icc]; omega
    obtain ⟨a, ha⟩ := hk
    exact ⟨a, by omega⟩
  · intro a b hab
    have le := σ.monotone hab.le
    have ne := unique.ne hab.ne
    omega

private theorem range_of_listing {g : P → ℤ} (l : Listing (· < ·) (Fintype.card P) g) :
    ∃ σ : OrderHom P ℕ, Set.range σ = Set.Icc 1 (Nat.card P) ∧ zeroBased σ = g := by
  let σ : OrderHom P ℕ := ⟨fun x => (g x).toNat + 1, by
    intro a b hab
    rcases hab.eq_or_lt with rfl | h
    · exact le_rfl
    have := l.respects h
    change (g a).toNat + 1 ≤ (g b).toNat + 1
    omega⟩
  refine ⟨σ, ?_, ?_⟩
  · rw [Nat.card_eq_fintype_card]
    ext k
    rw [Set.mem_Icc]
    constructor
    · rintro ⟨x, rfl⟩
      change 1 ≤ (g x).toNat + 1 ∧ (g x).toNat + 1 ≤ Fintype.card P
      have := l.bound x
      omega
    · intro hk
      obtain ⟨x, hx⟩ := l.full (k - 1 : ℤ) (by omega) (by omega)
      exact ⟨x, by change (g x).toNat + 1 = k; omega⟩
  · funext x
    change (((g x).toNat + 1 : ℕ) : ℤ) - 1 = g x
    have := l.bound x
    omega

/-- One count lemma handles both the event and the full sample space. -/
private theorem ncard_filter {L : List (P → ℤ)} (l : Enumerates (· < ·) (Fintype.card P) L)
    {s : Set (OrderHom P ℕ)} (hs : ∀ σ, σ ∈ s ↔ Set.range σ = Set.Icc 1 (Nat.card P))
    (p : (P → ℤ) → Prop) [DecidablePred p] :
    {σ ∈ s | p (zeroBased σ)}.ncard = (L.filter (fun f => decide (p f))).length := by
  classical
  have image : zeroBased '' {σ ∈ s | p (zeroBased σ)} =
      ↑(L.filter (fun f => decide (p f))).toFinset := by
    ext g
    rw [Set.mem_image, Finset.mem_coe, List.mem_toFinset, List.mem_filter,
      decide_eq_true_eq, l.exactList]
    constructor
    · rintro ⟨σ, ⟨h, hp⟩, rfl⟩
      exact ⟨listing_of_range σ ((hs σ).mp h), hp⟩
    · rintro ⟨hg, hp⟩
      obtain ⟨σ, h, rfl⟩ := range_of_listing hg
      exact ⟨σ, ⟨(hs σ).mpr h, hp⟩, rfl⟩
  rw [← Set.ncard_image_of_injective _ zeroBased_injective, image,
    Set.ncard_coe_finset, List.toFinset_card_of_nodup (l.unique.filter _)]
end

-- Keep the binder names of the universally quantified upstream statement.
set_option linter.unusedVariables false in
theorem ofCertificates (checks : NOTTKernel.Obligations) : ∀ (P : Type) [Finite P] [PartialOrder P]
 (not_total : ¬ Std.Total (α := P) (· ≤ ·)) (total_ext : Set <| OrderHom P ℕ)
 (total_ext_def : ∀ σ, σ ∈ total_ext ↔ Set.range σ = Set.Icc 1 (Nat.card P)),
 ∃ x y : P, ({σ ∈ total_ext | σ x < σ y}.ncard / total_ext.ncard : ℚ)
 ∈ Set.Icc (1/3) (2/3) := by
  intro P _ _ not_total total_ext total_ext_def
  classical
  let _ := Fintype.ofFinite P
  have o : Strict (fun a b : P => a < b) := ⟨lt_irrefl, fun h g => lt_trans h g⟩
  let A := (Finset.univ : Finset P).toList
  have w : Roster A := ⟨Finset.nodup_toList _, fun a => by simp [A]⟩
  have nc : ∃ x y : P, Insertion.Thirds.Apart (· < ·) x y := by
    by_contra no
    apply not_total
    constructor
    intro x y
    by_contra! h
    exact no ⟨x, y, fun e => h.1 (le_of_eq e), fun a => h.1 a.le, fun a => h.2 a.le⟩
  obtain ⟨L, l, ne⟩ := enumerate A w o
  obtain ⟨x, y, _, lo, hi⟩ :=
    NOTTKernel.countBounds NOTT.logConcavity (NOTTKernel.joinGroups checks) o w l ne nc
  have e : Enumerates (· < ·) (Fintype.card P) L := by simpa [A] using l
  have total : total_ext.ncard = L.length := by
    simpa using ncard_filter e total_ext_def (fun _ => True)
  have event : {σ ∈ total_ext | σ x < σ y}.ncard = Insertion.Thirds.number L x y := by
    simpa [zeroBased, Insertion.Thirds.number] using
      ncard_filter e total_ext_def (fun f => f x < f y)
  refine ⟨x, y, ?_⟩
  rw [Set.mem_Icc, event, total]
  have pos : 0 < (L.length : ℚ) := by exact_mod_cast List.length_pos_of_ne_nil ne
  constructor
  · rw [div_le_div_iff₀ (by norm_num) pos, one_mul, mul_comm _ (3 : ℚ)]
    exact_mod_cast lo
  · rw [div_le_div_iff₀ pos (by norm_num), mul_comm _ (3 : ℚ)]
    exact_mod_cast hi

#check @ofCertificates
#print axioms ofCertificates
end Conjecture_1_3_to_2_3
