module

public import Mathlib.Analysis.Convex.Body
public import PosetSliceVolume

@[expose] public section

open MeasureTheory Set Classical
open scoped Pointwise
noncomputable section

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

def liftZero {x y : α} (hxy : x ≠ y) : ({z : α // z ≠ y} → ℝ) →ₗ[ℝ] (α → ℝ) where
  toFun u z := if hz : z = y then u ⟨x, hxy⟩ else u ⟨z, hz⟩
  map_add' u v := by
    funext z
    by_cases hz : z = y <;> simp [hz]
  map_smul' c u := by
    funext z
    by_cases hz : z = y <;> simp [hz]

def deltaY (y : α) : α → ℝ := fun z => if z = y then 1 else 0

lemma extendCoord_eq_liftZero_add {x y : α} (hxy : x ≠ y) (lam : ℝ)
    (u : {z : α // z ≠ y} → ℝ) :
    extendCoord hxy lam u = liftZero hxy u + lam • deltaY y := by
  funext z
  by_cases hz : z = y
  · subst z
    simp [extendCoord, liftZero, deltaY, hxy]
  · simp [extendCoord, liftZero, deltaY, hz]

lemma orderPolytope_convex : Convex ℝ (orderPolytope α) := by
  intro t ht s hs a b ha hb hab
  constructor
  · intro i j hij
    have htij := ht.1 i j hij
    have hsij := hs.1 i j hij
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    nlinarith
  · intro i
    have hti := ht.2 i
    have hsi := hs.2 i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    constructor <;> nlinarith

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma t0_core_identity (a0 lam r : ℝ) (hlam : 0 < lam) :
    r - lam * max 0 (min 1 ((r - a0) / lam)) = max (min r a0) (r - lam) := by
  by_cases h1 : r ≤ a0
  · have hdiv : (r - a0) / lam ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) hlam.le
    have hmin : min 1 ((r - a0) / lam) = (r - a0) / lam := min_eq_right (hdiv.trans (by norm_num))
    have hmax : max 0 ((r - a0) / lam) = 0 := max_eq_left hdiv
    rw [hmin, hmax, mul_zero, sub_zero]
    rw [min_eq_left h1]
    have hmax2 : max r (r - lam) = r := max_eq_left (by linarith)
    exact hmax2.symm
  · have ha0r : a0 < r := lt_of_not_ge h1
    by_cases h2 : r ≤ a0 + lam
    · have hdiv0 : 0 ≤ (r - a0) / lam := div_nonneg (by linarith) hlam.le
      have hdiv1 : (r - a0) / lam ≤ 1 := by
        rw [div_le_one hlam]
        linarith
      have hmin : min 1 ((r - a0) / lam) = (r - a0) / lam := min_eq_right hdiv1
      have hmax : max 0 ((r - a0) / lam) = (r - a0) / lam := max_eq_right hdiv0
      rw [hmin, hmax]
      have hmul : lam * ((r - a0) / lam) = r - a0 := by field_simp [hlam.ne']
      rw [hmul]
      have hlhs : r - (r - a0) = a0 := by ring
      rw [hlhs, min_eq_right (le_of_lt ha0r)]
      have hmax2 : max a0 (r - lam) = a0 := max_eq_left (by linarith)
      exact hmax2.symm
    · have h2lt : a0 + lam < r := lt_of_not_ge h2
      have hdiv1 : 1 ≤ (r - a0) / lam := by
        rw [le_div_iff₀ hlam]
        linarith
      have hmin : min 1 ((r - a0) / lam) = 1 := min_eq_left hdiv1
      have hmax : max 0 (1 : ℝ) = 1 := max_eq_right (by norm_num)
      rw [hmin, hmax, mul_one]
      rw [min_eq_right (le_of_lt ha0r)]
      have hmax2 : max a0 (r - lam) = r - lam := max_eq_right (by linarith)
      exact hmax2.symm

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

def clamp (r : ℝ) : ℝ := max 0 (min 1 r)

lemma clamp_nonneg (r : ℝ) : 0 ≤ clamp r := le_max_left _ _
lemma clamp_le_one (r : ℝ) : clamp r ≤ 1 := max_le (by norm_num) (min_le_left _ _)
lemma clamp_mono : Monotone clamp := by
  intro a b hab
  exact max_le_max (le_refl 0) (min_le_min (le_refl 1) hab)
lemma clamp_zero : clamp 0 = 0 := by simp [clamp]
lemma clamp_one : clamp 1 = 1 := by simp [clamp]
lemma clamp_eq_div (r : ℝ) : clamp r = max 0 (min 1 r) := rfl

lemma sliceZero_nonempty (x y : α) (hxy : x ≠ y) :
    (fun _ : {z : α // z ≠ y} => (0 : ℝ)) ∈ sliceCoord hxy 0 := by
  constructor
  · intro a b hab
    simp [extendCoord]
  · intro a
    by_cases ha : a = y
    · simp [extendCoord, ha]
    · simp [extendCoord, ha]

lemma sliceOne_nonempty {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) :
    ∃ u : {z : α // z ≠ y} → ℝ, u ∈ sliceCoord hxy 1 := by
  classical
  let t : α → ℝ := fun z => if y ≤ z then 1 else 0
  have htC : t ∈ orderPolytope α := by
    constructor
    · intro a b hab
      by_cases hya : y ≤ a
      · have hyb : y ≤ b := le_trans hya hab
        simp [t, hya, hyb]
      · by_cases hyb : y ≤ b <;> simp [t, hya, hyb]
    · intro a
      by_cases hya : y ≤ a <;> simp [t, hya]
  let u : {z : α // z ≠ y} → ℝ := fun z => t z.1
  refine ⟨u, ?_⟩
  have hux : u ⟨x, hxy⟩ = 0 := by simp [u, t, hnot]
  have ht_ext : extendCoord hxy 1 u = t := by
    funext z
    by_cases hz : z = y
    · subst z
      simp [extendCoord, u, t, hux]
    · simp [extendCoord, u, t, hz]
  change extendCoord hxy 1 u ∈ orderPolytope α
  rw [ht_ext]
  exact htC

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma sliceCoord_decomp {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x)
    {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1)
    {u : {z : α // z ≠ y} → ℝ} (hu : u ∈ sliceCoord hxy lam) :
    ∃ u0 ∈ sliceCoord hxy 0, ∃ u1 ∈ sliceCoord hxy 1,
      u = (1 - lam) • u0 + lam • u1 := by
  classical
  rcases eq_or_lt_of_le h0 with rfl | hlam0
  · obtain ⟨u1, hu1⟩ := sliceOne_nonempty hxy hnot
    refine ⟨u, hu, u1, hu1, ?_⟩
    ext z
    simp
  · rcases eq_or_lt_of_le h1 with rfl | hlam1
    · let u0 : {z : α // z ≠ y} → ℝ := fun _ => 0
      have hu0 : u0 ∈ sliceCoord hxy 0 := sliceZero_nonempty x y hxy
      refine ⟨u0, hu0, u, hu, ?_⟩
      ext z
      simp [u0]
    · have htC : extendCoord hxy lam u ∈ orderPolytope α := hu
      let t := extendCoord hxy lam u
      let a0 : ℝ := t x
      let t1 : α → ℝ := fun z => clamp ((t z - a0) / lam)
      let t0 : α → ℝ := fun z => (t z - lam * t1 z) / (1 - lam)
      have ht_yx : t y = t x + lam := by
        simp [t, extendCoord, hxy]
      have hden : 0 < 1 - lam := sub_pos.mpr hlam1
      have ha0_nonneg : 0 ≤ a0 := (htC.2 x).1
      have ha0_le : a0 ≤ 1 - lam := by
        have hy := (htC.2 y).2
        linarith
      have ht1C : t1 ∈ orderPolytope α := by
        constructor
        · intro a b hab
          have htab := htC.1 a b hab
          apply clamp_mono
          exact div_le_div_of_nonneg_right (by linarith) hlam0.le
        · intro z
          exact ⟨clamp_nonneg _, clamp_le_one _⟩
      have ht0C : t0 ∈ orderPolytope α := by
        have hnum_bounds : ∀ z, 0 ≤ t z - lam * t1 z ∧ t z - lam * t1 z ≤ 1 - lam := by
          intro z
          rw [show t z - lam * t1 z = max (min (t z) a0) (t z - lam) by
            exact t0_core_identity a0 lam (t z) hlam0]
          constructor
          · exact le_trans (le_min (htC.2 z).1 (htC.2 x).1) (le_max_left _ _)
          · apply max_le
            · exact le_trans (min_le_right _ _) ha0_le
            · have hz := (htC.2 z).2
              linarith
        constructor
        · intro a b hab
          have htab := htC.1 a b hab
          have hna : t a - lam * t1 a = max (min (t a) a0) (t a - lam) :=
            t0_core_identity a0 lam (t a) hlam0
          have hnb : t b - lam * t1 b = max (min (t b) a0) (t b - lam) :=
            t0_core_identity a0 lam (t b) hlam0
          have hle_num : t a - lam * t1 a ≤ t b - lam * t1 b := by
            rw [hna, hnb]
            exact max_le_max (min_le_min htab (le_refl a0)) (by linarith)
          exact div_le_div_of_nonneg_right hle_num hden.le
        · intro z
          have hb := hnum_bounds z
          constructor
          · exact div_nonneg hb.1 hden.le
          · rw [div_le_one hden]
            exact hb.2
      have ht1_x : t1 x = 0 := by simp [t1, a0, clamp_zero]
      have ht1_y : t1 y = 1 := by
        have hdiv : (t y - a0) / lam = 1 := by
          rw [ht_yx]
          simp only [a0]
          field_simp [hlam0.ne']
          ring
        simp [t1, hdiv, clamp_one]
      have ht0_xy : t0 x = t0 y := by
        simp only [t0, ht1_x, ht1_y, mul_zero, mul_one, sub_zero, a0]
        rw [ht_yx]
        have h1l : (1 - lam) ≠ 0 := hden.ne'
        field_simp [h1l]
        ring
      have ht_recon : t = (1 - lam) • t0 + lam • t1 := by
        funext z
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, t0]
        have h1l : (1 - lam) ≠ 0 := hden.ne'
        field_simp [h1l]
        ring
      let u0 : {z : α // z ≠ y} → ℝ := fun z => t0 z.1
      let u1 : {z : α // z ≠ y} → ℝ := fun z => t1 z.1
      have hu0C : extendCoord hxy 0 u0 = t0 := by
        funext z
        by_cases hz : z = y
        · subst z
          simp [extendCoord, u0, ht0_xy]
        · simp [extendCoord, u0, hz]
      have hu1C : extendCoord hxy 1 u1 = t1 := by
        funext z
        by_cases hz : z = y
        · subst z
          simp [extendCoord, u1, ht1_x, ht1_y]
        · simp [extendCoord, u1, hz]
      have hu0 : u0 ∈ sliceCoord hxy 0 := by
        change extendCoord hxy 0 u0 ∈ orderPolytope α
        rw [hu0C]
        exact ht0C
      have hu1 : u1 ∈ sliceCoord hxy 1 := by
        change extendCoord hxy 1 u1 ∈ orderPolytope α
        rw [hu1C]
        exact ht1C
      refine ⟨u0, hu0, u1, hu1, ?_⟩
      ext z
      have hz : t z.1 = u z := by
        by_cases hz : z.1 = y
        · exact absurd hz z.2
        · simp [t, extendCoord, hz]
      have hrecon := congrFun ht_recon z.1
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hrecon
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, u0, u1]
      rw [← hrecon, hz]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma mem_sliceCoord_of_extend {x y : α} (hxy : x ≠ y) {lam : ℝ}
    {u : {z : α // z ≠ y} → ℝ}
    (h : extendCoord hxy lam u ∈ orderPolytope α) : u ∈ sliceCoord hxy lam := h

lemma extendCoord_linear_combo {x y : α} (hxy : x ≠ y) (a b lam1 lam2 : ℝ)
    (u1 u2 : {z : α // z ≠ y} → ℝ) :
    extendCoord hxy (a * lam1 + b * lam2) (a • u1 + b • u2) =
      a • extendCoord hxy lam1 u1 + b • extendCoord hxy lam2 u2 := by
  funext z
  by_cases hz : z = y
  · subst z
    simp [extendCoord]
    ring
  · simp [extendCoord, hz]

lemma minkowski_sliceCoord {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b) :
    a • sliceCoord hxy 0 + b • sliceCoord hxy 1 =
      (a + b) • sliceCoord hxy (b / (a + b)) := by
  classical
  ext u
  constructor
  · intro hu
    rw [Set.mem_add] at hu
    obtain ⟨x, hx, y, hy, hxy_eq⟩ := hu
    rw [Set.mem_smul_set] at hx hy
    obtain ⟨u0, hu0, rfl⟩ := hx
    obtain ⟨u1, hu1, rfl⟩ := hy
    rw [Set.mem_smul_set]
    let c : ℝ := a + b
    have hc : 0 < c := by simpa [c] using hab
    have hcne : c ≠ 0 := hc.ne'
    let lam : ℝ := b / c
    have hlam0 : 0 ≤ lam := div_nonneg hb hc.le
    have hlam1 : lam ≤ 1 := by
      rw [div_le_one hc]
      linarith
    let v : {z : α // z ≠ y} → ℝ := (a / c) • u0 + (b / c) • u1
    have hv : v ∈ sliceCoord hxy lam := by
      have h0C : extendCoord hxy 0 u0 ∈ orderPolytope α := hu0
      have h1C : extendCoord hxy 1 u1 ∈ orderPolytope α := hu1
      have hv_ext : extendCoord hxy lam v =
          (a / c) • extendCoord hxy 0 u0 + (b / c) • extendCoord hxy 1 u1 := by
        have hlam : lam = (a / c) * 0 + (b / c) * 1 := by
          simp [lam]
        rw [hlam]
        exact extendCoord_linear_combo hxy (a / c) (b / c) 0 1 u0 u1
      change extendCoord hxy lam v ∈ orderPolytope α
      rw [hv_ext]
      apply orderPolytope_convex h0C h1C
      · positivity
      · positivity
      · field_simp [hcne]
        simp [c]
    refine ⟨v, hv, ?_⟩
    ext z
    rw [← hxy_eq]
    simp only [v, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp [hcne]
    ring
  · intro hu
    rw [Set.mem_smul_set] at hu
    obtain ⟨v, hv, rfl⟩ := hu
    have hc : 0 < a + b := hab
    have hcne : a + b ≠ 0 := hc.ne'
    let lam : ℝ := b / (a + b)
    have hlam0 : 0 ≤ lam := div_nonneg hb hc.le
    have hlam1 : lam ≤ 1 := by
      rw [div_le_one hc]
      linarith
    obtain ⟨v0, hv0, v1, hv1, hv_eq⟩ := sliceCoord_decomp hxy hnot hlam0 hlam1 hv
    rw [Set.mem_add]
    refine ⟨a • v0, ?_, b • v1, ?_, ?_⟩
    · rw [Set.mem_smul_set]; exact ⟨v0, hv0, rfl⟩
    · rw [Set.mem_smul_set]; exact ⟨v1, hv1, rfl⟩
    · ext z
      rw [hv_eq]
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, lam]
      field_simp [hcne]
      ring

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma isClosed_orderPolytope : IsClosed (orderPolytope α) := by
  classical
  have hord : IsClosed {t : α → ℝ | ∀ a b : α, a ≤ b → t a ≤ t b} := by
    have hset : {t : α → ℝ | ∀ a b : α, a ≤ b → t a ≤ t b} =
        ⋂ a : α, ⋂ b : α, ⋂ (_ : a ≤ b), {t : α → ℝ | t a ≤ t b} := by
      ext t; simp
    rw [hset]
    exact isClosed_iInter fun a => isClosed_iInter fun b =>
      isClosed_iInter fun _ => isClosed_le (continuous_apply a) (continuous_apply b)
  have hbound : IsClosed {t : α → ℝ | ∀ a : α, 0 ≤ t a ∧ t a ≤ 1} := by
    have hset : {t : α → ℝ | ∀ a : α, 0 ≤ t a ∧ t a ≤ 1} =
        (⋂ a : α, {t : α → ℝ | 0 ≤ t a}) ∩ (⋂ a : α, {t : α → ℝ | t a ≤ 1}) := by
      ext t
      simp only [Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter]
      constructor
      · intro h; exact ⟨fun a => (h a).1, fun a => (h a).2⟩
      · intro h a; exact ⟨h.1 a, h.2 a⟩
    rw [hset]
    exact (isClosed_iInter fun a => isClosed_le continuous_const (continuous_apply a)).inter
      (isClosed_iInter fun a => isClosed_le (continuous_apply a) continuous_const)
  exact hord.inter hbound

lemma continuous_extendCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) :
    Continuous (extendCoord hxy lam) := by
  have hlift : Continuous (liftZero hxy) := (liftZero hxy).continuous_of_finiteDimensional
  have hfun : extendCoord hxy lam = fun u => liftZero hxy u + lam • deltaY y := by
    funext u
    exact extendCoord_eq_liftZero_add hxy lam u
  rw [hfun]
  exact hlift.add continuous_const

lemma sliceCoord_subset_Icc {x y : α} (hxy : x ≠ y) (lam : ℝ) :
    sliceCoord hxy lam ⊆ Set.Icc (0 : {z : α // z ≠ y} → ℝ) (fun _ => 1) := by
  intro u hu
  have huC : extendCoord hxy lam u ∈ orderPolytope α := hu
  obtain ⟨_, hb⟩ := huC
  have hpoint : ∀ z : {z : α // z ≠ y}, 0 ≤ u z ∧ u z ≤ 1 := by
    intro z
    have hz := hb z.1
    simpa [extendCoord, z.2] using hz
  rw [Set.mem_Icc]
  constructor
  · exact fun z => (hpoint z).1
  · exact Pi.le_def.mpr fun z => (hpoint z).2

lemma convex_sliceCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) :
    Convex ℝ (sliceCoord hxy lam) := by
  intro u hu v hv a b ha hb hab
  change extendCoord hxy lam (a • u + b • v) ∈ orderPolytope α
  have hlin := extendCoord_linear_combo hxy a b lam lam u v
  have hlam : a * lam + b * lam = lam := by
    rw [← add_mul, hab, one_mul]
  rw [hlam] at hlin
  rw [hlin]
  exact orderPolytope_convex hu hv ha hb hab

lemma isCompact_sliceCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) :
    IsCompact (sliceCoord hxy lam) :=
  isCompact_Icc.of_isClosed_subset
    (isClosed_orderPolytope.preimage (continuous_extendCoord hxy lam))
    (sliceCoord_subset_Icc hxy lam)

end KahnSaks
