module

public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import AFEquality.OrdinaryInequality
public import SliceMinkowski

@[expose] public section

open MeasureTheory Set Classical
open scoped Pointwise
noncomputable section

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma card_subtype_ne (y : α) : Fintype.card {z : α // z ≠ y} = N α - 1 := by
  classical
  rw [Fintype.card_subtype_compl (fun z : α => z = y)]
  simp [N]

def coordEquiv (y : α) : ({z : α // z ≠ y} → ℝ) ≃ₗ[ℝ] AFEquality.Space (N α - 1) := by
  classical
  let e : {z : α // z ≠ y} ≃ Fin (N α - 1) := Fintype.equivFinOfCardEq (card_subtype_ne y)
  exact (LinearEquiv.piCongrLeft ℝ (fun _ : Fin (N α - 1) => ℝ) e).trans
    (WithLp.linearEquiv 2 ℝ (Fin (N α - 1) → ℝ)).symm

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma coordEquiv_measurePreserving (y : α) :
    MeasurePreserving (coordEquiv (α := α) y) volume volume := by
  classical
  let d := N α - 1
  let e : {z : α // z ≠ y} ≃ Fin d := Fintype.equivFinOfCardEq (card_subtype_ne y)
  let M1 : MeasurableEquiv ({z : α // z ≠ y} → ℝ) (Fin d → ℝ) :=
    MeasurableEquiv.piCongrLeft (fun _ : Fin d => ℝ) e
  have hM1 : MeasurePreserving M1 volume volume :=
    MeasureTheory.volume_measurePreserving_piCongrLeft (fun _ : Fin d => ℝ) e
  have hM2 : MeasurePreserving (WithLp.toLp 2 : (Fin d → ℝ) → AFEquality.Space d) volume volume :=
    PiLp.volume_preserving_toLp (Fin d)
  have hcomp : MeasurePreserving
      ((WithLp.toLp 2 : (Fin d → ℝ) → AFEquality.Space d) ∘ M1) volume volume :=
    hM2.comp hM1
  have hfun : ⇑(coordEquiv (α := α) y) =
      (WithLp.toLp 2 : (Fin d → ℝ) → AFEquality.Space d) ∘ M1 := by
    funext u
    rfl
  rwa [hfun]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma volume_image_coordEquiv (y : α) (S : Set ({z : α // z ≠ y} → ℝ)) :
    volume (coordEquiv (α := α) y '' S) = volume S := by
  classical
  let homeo := (coordEquiv (α := α) y).toContinuousLinearEquiv.toHomeomorph
  let eM : ({z : α // z ≠ y} → ℝ) ≃ᵐ AFEquality.Space (N α - 1) := homeo.toMeasurableEquiv
  have hfun : ⇑eM = ⇑(coordEquiv (α := α) y) := rfl
  have hp : MeasurePreserving eM volume volume := by
    rw [hfun]
    exact coordEquiv_measurePreserving y
  calc
    volume (coordEquiv (α := α) y '' S) = volume (eM '' S) := by rw [hfun]
    _ = volume (eM.symm ⁻¹' S) := by rw [MeasurableEquiv.image_eq_preimage_symm]
    _ = volume S := (MeasurePreserving.symm eM hp).measure_preimage_equiv S

def sliceBody0 {x y : α} (hxy : x ≠ y) : AFEquality.Body (N α - 1) :=
  { carrier := coordEquiv (α := α) y '' sliceCoord hxy 0
    convex' := (convex_sliceCoord hxy 0).linear_image (coordEquiv (α := α) y).toLinearMap
    isCompact' := (isCompact_sliceCoord hxy 0).image
      (coordEquiv (α := α) y).toLinearMap.continuous_of_finiteDimensional
    nonempty' := ⟨coordEquiv (α := α) y (fun _ => 0), ⟨fun _ => 0, sliceZero_nonempty x y hxy, rfl⟩⟩ }

def sliceBody1 {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) :
    AFEquality.Body (N α - 1) :=
  { carrier := coordEquiv (α := α) y '' sliceCoord hxy 1
    convex' := (convex_sliceCoord hxy 1).linear_image (coordEquiv (α := α) y).toLinearMap
    isCompact' := (isCompact_sliceCoord hxy 1).image
      (coordEquiv (α := α) y).toLinearMap.continuous_of_finiteDimensional
    nonempty' := by
      obtain ⟨u, hu⟩ := sliceOne_nonempty hxy hnot
      exact ⟨coordEquiv (α := α) y u, ⟨u, hu, rfl⟩⟩ }

lemma bodyVolume_sliceBody0 {x y : α} (hxy : x ≠ y) :
    AFEquality.bodyVolume (sliceBody0 (α := α) hxy) = volume.real (sliceCoord hxy 0) := by
  unfold AFEquality.bodyVolume sliceBody0
  change volume.real (coordEquiv (α := α) y '' sliceCoord hxy 0) = volume.real (sliceCoord hxy 0)
  rw [measureReal_def, volume_image_coordEquiv, ← measureReal_def]

lemma bodyVolume_sliceBody1 {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x) :
    AFEquality.bodyVolume (sliceBody1 (α := α) hxy hnot) = volume.real (sliceCoord hxy 1) := by
  unfold AFEquality.bodyVolume sliceBody1
  change volume.real (coordEquiv (α := α) y '' sliceCoord hxy 1) = volume.real (sliceCoord hxy 1)
  rw [measureReal_def, volume_image_coordEquiv, ← measureReal_def]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma volume_sliceCoord_ne_top {x y : α} (hxy : x ≠ y) (lam : ℝ) :
    volume (sliceCoord hxy lam) ≠ ⊤ := by
  classical
  have hsub := sliceCoord_subset_Icc hxy lam
  have hle : volume (sliceCoord hxy lam) ≤
      volume (Set.Icc (0 : {z : α // z ≠ y} → ℝ) (fun _ => 1)) :=
    measure_mono hsub
  have hvol : volume (Set.Icc (0 : {z : α // z ≠ y} → ℝ) (fun _ => 1)) = 1 := by
    rw [Real.volume_Icc_pi]
    simp
  rw [hvol] at hle
  exact ne_top_of_le_ne_top ENNReal.one_ne_top hle

lemma volume_real_smul_sliceCoord {x y : α} (hxy : x ≠ y) (lam : ℝ) {c : ℝ} (hc : 0 ≤ c) :
    volume.real (c • sliceCoord hxy lam) =
      c ^ (N α - 1) * volume.real (sliceCoord hxy lam) := by
  classical
  rw [measureReal_def, Measure.addHaar_smul_of_nonneg volume hc,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), ← measureReal_def]
  congr 2
  rw [Module.finrank_fintype_fun_eq_card]
  exact card_subtype_ne y

lemma carrier_add_smul_sliceBodies {x y : α} (hxy : x ≠ y) (hnot : ¬ y ≤ x)
    (a b : ℝ) :
    ((a • sliceBody0 (α := α) hxy + b • sliceBody1 (α := α) hxy hnot :
        AFEquality.Body (N α - 1)) : Set (AFEquality.Space (N α - 1))) =
      coordEquiv (α := α) y '' (a • sliceCoord hxy 0 + b • sliceCoord hxy 1) := by
  classical
  ext z
  constructor
  · intro hz
    rw [ConvexBody.coe_add, Set.mem_add] at hz
    obtain ⟨z0, hz0, z1, hz1, rfl⟩ := hz
    rw [ConvexBody.coe_smul, Set.mem_smul_set] at hz0 hz1
    obtain ⟨x0, hx0, rfl⟩ := hz0
    obtain ⟨x1, hx1, rfl⟩ := hz1
    change x0 ∈ coordEquiv (α := α) y '' sliceCoord hxy 0 at hx0
    change x1 ∈ coordEquiv (α := α) y '' sliceCoord hxy 1 at hx1
    rw [Set.mem_image] at hx0 hx1
    obtain ⟨u0, hu0, rfl⟩ := hx0
    obtain ⟨u1, hu1, rfl⟩ := hx1
    refine ⟨a • u0 + b • u1, ?_, ?_⟩
    · rw [Set.mem_add]
      refine ⟨a • u0, ?_, b • u1, ?_, rfl⟩
      · rw [Set.mem_smul_set]; exact ⟨u0, hu0, rfl⟩
      · rw [Set.mem_smul_set]; exact ⟨u1, hu1, rfl⟩
    · simp [map_add, map_smul]
  · intro hz
    rw [Set.mem_image] at hz
    obtain ⟨w, hw, rfl⟩ := hz
    rw [Set.mem_add] at hw
    obtain ⟨w0, hw0, w1, hw1, rfl⟩ := hw
    rw [Set.mem_smul_set] at hw0 hw1
    obtain ⟨u0, hu0, rfl⟩ := hw0
    obtain ⟨u1, hu1, rfl⟩ := hw1
    rw [ConvexBody.coe_add, Set.mem_add]
    refine ⟨a • coordEquiv (α := α) y u0, ?_, b • coordEquiv (α := α) y u1, ?_, ?_⟩
    · rw [ConvexBody.coe_smul, Set.mem_smul_set]
      refine ⟨coordEquiv (α := α) y u0, ?_, rfl⟩
      change coordEquiv (α := α) y u0 ∈ coordEquiv (α := α) y '' sliceCoord hxy 0
      exact ⟨u0, hu0, rfl⟩
    · rw [ConvexBody.coe_smul, Set.mem_smul_set]
      refine ⟨coordEquiv (α := α) y u1, ?_, rfl⟩
      change coordEquiv (α := α) y u1 ∈ coordEquiv (α := α) y '' sliceCoord hxy 1
      exact ⟨u1, hu1, rfl⟩
    · simp [map_add, map_smul]

end KahnSaks

namespace KahnSaks

variable {α : Type*} [Fintype α] [PartialOrder α] [DecidableEq α]

lemma bodyVolume_smul_add_sliceBodies [NeZero (N α)] {x y : α} (hxy : x ≠ y)
    (hnot : ¬ y ≤ x) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    AFEquality.bodyVolume
        (a • sliceBody0 (α := α) hxy + b • sliceBody1 (α := α) hxy hnot) =
      ∑ k ∈ Finset.Icc 1 (N α - 1),
        (eCount x y (k : ℤ) : ℝ) * a ^ (N α - k) * b ^ (k - 1) /
          (((k - 1).factorial : ℝ) * ((N α - k).factorial : ℝ)) := by
  classical
  have hvol : AFEquality.bodyVolume
        (a • sliceBody0 (α := α) hxy + b • sliceBody1 (α := α) hxy hnot) =
      volume.real (a • sliceCoord hxy 0 + b • sliceCoord hxy 1) := by
    unfold AFEquality.bodyVolume
    rw [carrier_add_smul_sliceBodies hxy hnot a b, measureReal_def, volume_image_coordEquiv,
      ← measureReal_def]
  rcases eq_or_lt_of_le (add_nonneg ha hb) with hsum | hpos
  · have ha0 : a = 0 := by linarith
    have hb0 : b = 0 := by linarith
    subst a; subst b
    rw [hvol]
    have hzero : volume.real ((0 : ℝ) • sliceCoord hxy 0 + (0 : ℝ) • sliceCoord hxy 1) = 0 := by
      have hne1 : (sliceCoord hxy 1).Nonempty := sliceOne_nonempty hxy hnot
      have hs0 : (0 : ℝ) • sliceCoord hxy 0 = ({0} : Set ({z : α // z ≠ y} → ℝ)) := by
        ext u; simp only [Set.mem_smul_set, Set.mem_singleton_iff]
        constructor
        · rintro ⟨v, hv, rfl⟩; simp
        · intro hu; exact ⟨0, sliceZero_nonempty x y hxy, by simpa [hu]⟩
      have hs1 : (0 : ℝ) • sliceCoord hxy 1 = ({0} : Set ({z : α // z ≠ y} → ℝ)) := by
        ext u; simp only [Set.mem_smul_set, Set.mem_singleton_iff]
        constructor
        · rintro ⟨v, hv, rfl⟩; simp
        · intro hu; obtain ⟨v, hv⟩ := hne1; exact ⟨v, hv, by simpa [hu]⟩
      rw [hs0, hs1]
      haveI : Nonempty {z : α // z ≠ y} := ⟨⟨x, hxy⟩⟩
      haveI : NullSingletonClass (volume : Measure ({z : α // z ≠ y} → ℝ)) := by
        infer_instance
      have hset : ({0} : Set ({z : α // z ≠ y} → ℝ)) + {0} = {0} := by simp
      rw [hset, measureReal_def, measure_singleton]
      simp
    rw [hzero]
    symm
    apply Finset.sum_eq_zero
    intro k hk
    simp only [Finset.mem_Icc] at hk
    have hkpos : N α - k ≠ 0 := by omega
    simp [zero_pow hkpos]
  · let c : ℝ := a + b
    have hc : 0 < c := by simpa [c] using hpos
    let lam : ℝ := b / c
    have hlam0 : 0 ≤ lam := div_nonneg hb hc.le
    have hlam1 : lam ≤ 1 := by rw [div_le_one hc]; linarith
    rw [hvol, minkowski_sliceCoord hxy hnot ha hb hpos]
    rw [volume_real_smul_sliceCoord hxy lam hc.le]
    rw [volume_real_sliceCoord_eq_sum hxy hnot hlam0 hlam1]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k hk
    simp only [Finset.mem_Icc] at hk
    have hk1 : 1 ≤ k := hk.1
    have hkn : k ≤ N α - 1 := hk.2
    simp only [gapVolumeTerm, if_pos hk1]
    have hcne : c ≠ 0 := hc.ne'
    have hne : 1 - lam = a / c := by
      simp only [lam]
      field_simp [hcne]
      simp [c]
    rw [hne]
    have hlam' : lam = b / c := rfl
    rw [hlam']
    have hexp : N α - 1 = (k - 1) + (N α - k) := by omega
    have hpow : c ^ (N α - 1) = c ^ (k - 1) * c ^ (N α - k) := by
      rw [hexp, pow_add]
    rw [hpow]
    have hca : c = a + b := rfl
    rw [hca, div_pow, div_pow]
    have hcne' : a + b ≠ 0 := by positivity
    field_simp [hcne', (by have := Nat.factorial_ne_zero (k - 1); positivity : (((k - 1).factorial : ℝ) ≠ 0)),
      (by have := Nat.factorial_ne_zero (N α - k); positivity : (((N α - k).factorial : ℝ) ≠ 0))]
