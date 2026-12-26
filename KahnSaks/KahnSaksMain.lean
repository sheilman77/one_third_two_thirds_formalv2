module

public import Mathlib.Data.Nat.Choose.Basic
public import MixedVolumeBridge
public import KahnSaksAF

@[expose] public section

open MeasureTheory Set Classical
open scoped Pointwise
noncomputable section

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma eCount_swap (x y : α) (k : ℤ) : eCount x y k = eCount y x (-k) := by
  classical
  unfold eCount
  congr 1
  ext f
  simp only [Finset.mem_filter]
  constructor <;> rintro ⟨hf, h⟩ <;> exact ⟨hf, by linarith⟩

lemma eCount_eq_zero_of_card_le (x y : α) {k : ℤ} (hk : (N α : ℤ) ≤ k) :
    eCount x y k = 0 := by
  classical
  unfold eCount
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro f hf h
  simp only [linExtFinset, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  have hy : ((f y : ℕ) : ℤ) < (N α : ℤ) := by
    exact_mod_cast (f y).isLt
  have hx : 0 ≤ ((f x : ℕ) : ℤ) := by positivity
  omega

lemma sum_range_eq_sum_Icc_reflect (d : ℕ) (f : ℕ → ℝ) (hf0 : f 0 = 0) :
    ∑ r ∈ Finset.range (d + 1), f r = ∑ k ∈ Finset.Icc 1 d, f (d + 1 - k) := by
  have h1 : ∑ r ∈ Finset.Icc 1 d, f r = ∑ r ∈ Finset.range (d + 1), f r := by
    refine Finset.sum_subset ?_ ?_
    · intro x hx
      simp only [Finset.mem_Icc] at hx
      simp only [Finset.mem_range]
      omega
    · intro x hx hxnot
      simp only [Finset.mem_range] at hx
      simp only [Finset.mem_Icc] at hxnot
      have hx0 : x = 0 := by omega
      simp [hx0, hf0]
  rw [← h1]
  refine Finset.sum_bij (fun k _ => d + 1 - k) ?_ ?_ ?_ ?_
  · intro k hk
    simp only [Finset.mem_Icc] at hk ⊢
    omega
  · intro a ha b hb hab
    simp only [Finset.mem_Icc] at ha hb
    omega
  · intro r hr
    refine ⟨d + 1 - r, ?_, ?_⟩
    · simp only [Finset.mem_Icc] at hr ⊢
      omega
    · simp only [Finset.mem_Icc] at hr
      omega
  · intro k hk
    simp only [Finset.mem_Icc] at hk
    congr 1
    omega

lemma mv_eq_eCount_div_factorial [NeZero (N α)] {x y : α} (hxy : x ≠ y)
    (hnot : ¬ y ≤ x) (j : ℕ) (hj : j ≤ N α - 1) :
    AFEquality.mv (sliceBody0 (α := α) hxy) (sliceBody1 (α := α) hxy hnot) j =
      (eCount x y ((N α - j : ℕ) : ℤ) : ℝ) / (((N α - 1).factorial : ℝ)) := by
  classical
  set d : ℕ := N α - 1 with hd
  let K := sliceBody0 (α := α) hxy
  let L := sliceBody1 (α := α) hxy hnot
  let v : ℕ → ℝ := fun r =>
    if r ≤ d then (eCount x y ((N α - r : ℕ) : ℤ) : ℝ) / (d.factorial : ℝ) else 0
  have hmain := AFEquality.mv_eq_of_bodyVolume_poly K L j (by simpa [d] using hj) v ?_
  · rw [hmain]
    have hj' : j ≤ d := by simpa [d] using hj
    simp [v, hj', d]
  · intro a b
    have hnsmul_body : ∀ (n : ℕ) (A : AFEquality.Body d), n • A = (n : ℝ) • A := by
      intro n A
      rw [← Nat.cast_smul_eq_nsmul NNReal n A]
      apply ConvexBody.ext
      rw [ConvexBody.coe_smul', ConvexBody.coe_smul]
      simp [NNReal.smul_def]
    have hnsmul : a • K + b • L = ((a : ℝ) • K + (b : ℝ) • L) := by
      rw [hnsmul_body a K, hnsmul_body b L]
    rw [hnsmul, bodyVolume_smul_add_sliceBodies (α := α) hxy hnot (Nat.cast_nonneg a) (Nat.cast_nonneg b)]
    have hf0 : (fun r : ℕ => (d.choose r : ℝ) * (a : ℝ) ^ r * (b : ℝ) ^ (d - r) * v r) 0 = 0 := by
      simp only [v, Nat.zero_le, if_true, Nat.sub_zero]
      have he : eCount x y ((N α : ℕ) : ℤ) = 0 := eCount_eq_zero_of_card_le x y le_rfl
      simp [he]
    have hIcc : Finset.Icc 1 (N α - 1) = Finset.Icc 1 d := by simp [d]
    rw [hIcc, sum_range_eq_sum_Icc_reflect d
      (fun r => (d.choose r : ℝ) * (a : ℝ) ^ r * (b : ℝ) ^ (d - r) * v r) hf0]
    apply Finset.sum_congr rfl
    intro k hk
    simp only [Finset.mem_Icc] at hk
    have hk1 : 1 ≤ k := hk.1
    have hkd : k ≤ d := hk.2
    have hsub1 : d + 1 - k = N α - k := by omega
    have hdsub : d - (N α - k) = k - 1 := by omega
    have hv' : v (N α - k) = (eCount x y (k : ℤ) : ℝ) / (d.factorial : ℝ) := by
      have hle : N α - k ≤ d := by omega
      simp only [v, hle, if_true]
      have hNk : N α - (N α - k) = k := by omega
      rw [hNk]
    rw [hsub1, hdsub, hv']
    have hchoose := Nat.choose_mul_factorial_mul_factorial (show N α - k ≤ d by omega)
    have hchoose' : (d.choose (N α - k) : ℝ) * ((N α - k).factorial : ℝ) *
        ((k - 1).factorial : ℝ) = (d.factorial : ℝ) := by
      have hle : N α - k ≤ d := by omega
      have hthis := hchoose
      -- rewrite index to match
      have h1 : d - (N α - k) = k - 1 := by omega
      rw [h1] at hthis
      -- hthis has factorials order
      have := hthis
      exact_mod_cast this
    have hfacd : (d.factorial : ℝ) ≠ 0 := by positivity
    have hfac1 : ((k - 1).factorial : ℝ) ≠ 0 := by positivity
    have hfac2 : ((N α - k).factorial : ℝ) ≠ 0 := by positivity
    have hcoef : (d.choose (N α - k) : ℝ) / (d.factorial : ℝ) =
        1 / (((k - 1).factorial : ℝ) * ((N α - k).factorial : ℝ)) := by
      rw [div_eq_div_iff hfacd (by positivity)]
      rw [one_mul]
      calc (d.choose (N α - k) : ℝ) *
            (((k - 1).factorial : ℝ) * ((N α - k).factorial : ℝ))
          = (d.choose (N α - k) : ℝ) * ((N α - k).factorial : ℝ) *
              ((k - 1).factorial : ℝ) := by ring
        _ = (d.factorial : ℝ) := hchoose'
    have hlhs : (eCount x y (k : ℤ) : ℝ) * (a : ℝ) ^ (N α - k) * (b : ℝ) ^ (k - 1) /
          (((k - 1).factorial : ℝ) * ((N α - k).factorial : ℝ)) =
        (eCount x y (k : ℤ) : ℝ) * (a : ℝ) ^ (N α - k) * (b : ℝ) ^ (k - 1) *
          (1 / (((k - 1).factorial : ℝ) * ((N α - k).factorial : ℝ))) := by ring
    rw [hlhs, ← hcoef]
    ring

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma eCount_eq_zero_of_le {x y : α} (hyx : y ≤ x) {k : ℤ} (hk : 0 < k) :
    eCount x y k = 0 := by
  classical
  unfold eCount
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro f hf h
  simp only [linExtFinset, Finset.mem_filter, Finset.mem_univ, true_and] at hf
  have hle_fin : f y ≤ f x := hf y x hyx
  have hle_nat : (f y : ℕ) ≤ (f x : ℕ) := Fin.le_def.mp hle_fin
  have hle_int : ((f y : ℕ) : ℤ) ≤ ((f x : ℕ) : ℤ) := by exact_mod_cast hle_nat
  omega

lemma mv_af' {d : ℕ} (hd : 2 ≤ d) (K L : AFEquality.Body d) (j : ℕ)
    (hj1 : 1 ≤ j) (hj2 : j ≤ d - 1) :
    AFEquality.mv K L (j - 1) * AFEquality.mv K L (j + 1) ≤ (AFEquality.mv K L j) ^ 2 := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
  exact AFEquality.mv_af K L j hj1 (by omega)


variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

theorem kahnSaks_pos (x y : α) : ∀ k : ℤ, 2 ≤ k →
    (eCount x y k) ^ 2 ≥ eCount x y (k - 1) * eCount x y (k + 1) := by
  intro k hk
  by_cases hle : y ≤ x
  · have h1 : eCount x y k = 0 := eCount_eq_zero_of_le hle (by omega)
    have h2 : eCount x y (k + 1) = 0 := eCount_eq_zero_of_le hle (by omega)
    rw [h1, h2]
    simp
  · by_cases hbig : (N α : ℤ) - 1 ≤ k
    · have hzero : eCount x y (k + 1) = 0 := by
        apply eCount_eq_zero_of_card_le x y
        omega
      rw [hzero, mul_zero]
      exact Nat.zero_le _
    · have hk_le : k ≤ (N α : ℤ) - 2 := by omega
      have hNpos : 0 < N α := by
        rw [N]
        exact Fintype.card_pos_iff.mpr ⟨x⟩
      haveI : NeZero (N α) := ⟨hNpos.ne'⟩
      have hxy : x ≠ y := by
        intro h; exact hle (le_of_eq h.symm)
      have hk0 : 0 ≤ k := by omega
      obtain ⟨m, rfl⟩ : ∃ m : ℕ, k = (m : ℤ) :=
        ⟨k.toNat, (Int.toNat_of_nonneg hk0).symm⟩
      have hm2 : 2 ≤ m := by exact_mod_cast hk
      have hmle : m ≤ N α - 2 := by omega
      have hN4 : 4 ≤ N α := by omega
      have hd2 : 2 ≤ N α - 1 := by omega
      set j : ℕ := N α - m with hj_def
      have hj1 : 1 ≤ j := by omega
      have hj2 : j ≤ (N α - 1) - 1 := by omega
      have hj_le : j ≤ N α - 1 := by omega
      have haf := mv_af' (d := N α - 1) hd2
        (sliceBody0 (α := α) hxy) (sliceBody1 (α := α) hxy hle) j hj1 hj2
      have h1 := mv_eq_eCount_div_factorial (α := α) hxy hle (j - 1) (by omega)
      have h2 := mv_eq_eCount_div_factorial (α := α) hxy hle j hj_le
      have h3 := mv_eq_eCount_div_factorial (α := α) hxy hle (j + 1) (by omega)
      have hj1eq : N α - (j - 1) = m + 1 := by omega
      have hj0eq : N α - j = m := by omega
      have hj2eq : N α - (j + 1) = m - 1 := by omega
      rw [hj1eq] at h1
      rw [hj0eq] at h2
      rw [hj2eq] at h3
      rw [h1, h2, h3] at haf
      have he1 : ((m : ℤ) - 1) = ((m - 1 : ℕ) : ℤ) := by omega
      have he2 : ((m : ℤ) + 1) = ((m + 1 : ℕ) : ℤ) := by omega
      rw [he1, he2]
      have hreal : ((eCount x y (m : ℤ) : ℝ)) ^ 2 ≥
          (eCount x y ((m - 1 : ℕ) : ℤ) : ℝ) * (eCount x y ((m + 1 : ℕ) : ℤ) : ℝ) := by
        have hcne : (((N α - 1).factorial : ℝ)) ≠ 0 := by positivity
        have htmp := haf
        field_simp [hcne] at htmp
        nlinarith [htmp]
      exact_mod_cast hreal


variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

theorem kahnSaks_neg (x y : α) {k : ℤ} (hk : k ≤ -2) :
    (eCount x y k) ^ 2 ≥ eCount x y (k - 1) * eCount x y (k + 1) := by
  have h := kahnSaks_pos (α := α) y x (-k) (by omega)
  have h1 : eCount y x (-k) = eCount x y k := (eCount_swap x y k).symm
  have h2 : eCount y x (-k - 1) = eCount x y (k + 1) := by
    have hh := eCount_swap x y (k + 1)
    rw [show -(k + 1) = -k - 1 by ring] at hh
    exact hh.symm
  have h3 : eCount y x (-k + 1) = eCount x y (k - 1) := by
    have hh := eCount_swap x y (k - 1)
    rw [show -(k - 1) = -k + 1 by ring] at hh
    exact hh.symm
  rw [h1, h2, h3, mul_comm] at h
  exact h

theorem kahn_saks_logConcave (x y : α) {k : ℤ} (hk : 2 ≤ k ∨ k ≤ -2) :
    (eCount x y k) ^ 2 ≥ eCount x y (k - 1) * eCount x y (k + 1) := by
  rcases hk with hk | hk
  · exact kahnSaks_pos x y k hk
  · exact kahnSaks_neg x y hk

end KahnSaks
