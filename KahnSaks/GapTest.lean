module

public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.Order.Interval.Finset.Fin
public import SimplexVolume

@[expose] public section

open MeasureTheory Matrix Set
noncomputable section
namespace Gap

variable {n : ℕ}

abbrev K (n : ℕ) (fy : Fin n) := {r : Fin n // r ≠ fy}

variable {fy : Fin n}

def isMid (fx fy : Fin n) (r : K n fy) : Prop := fx < r.1 ∧ r.1 < fy

instance (fx fy : Fin n) (r : K n fy) : Decidable (isMid fx fy r) := by
  unfold isMid; infer_instance

def gapMatrix (fx fy : Fin n) : Matrix (K n fy) (K n fy) ℝ :=
  fun r c =>
    if c = r then 1
    else if c.1.val + 1 = r.1.val then -1
    else if r.1.val = fy.val + 1 ∧ c.1.val = fx.1 then -1
    else 0

theorem diag_gapMatrix (fx fy : Fin n) (r : K n fy) : gapMatrix fx fy r r = 1 := by
  simp [gapMatrix]

theorem det_gapMatrix (fx fy : Fin n) (hxy : fx < fy) :
    (gapMatrix fx fy).det = 1 := by
  classical
  have hlow : (gapMatrix fx fy).IsLowerTriangular := by
    intro i j hij
    -- hij : toDual j < toDual i => i < j
    change i < j at hij
    have hne : j ≠ i := ne_of_gt hij
    have hlt : i.1.val < j.1.val := by exact hij
    have h1 : j.1.val + 1 ≠ i.1.val := by omega
    have h2 : ¬ (i.1.val = fy.val + 1 ∧ j.1.val = fx.val) := by
      intro hh
      have hfx : fx.val < fy.val := hxy
      omega
    simp [gapMatrix, hne, h1, h2]
  rw [Matrix.det_of_isLowerTriangular _ hlow]
  simp [diag_gapMatrix]

end Gap

namespace Gap

variable {n : ℕ} {fx fy : Fin n}

def gapLinearEquiv (hxy : fx < fy) : (K n fy → ℝ) ≃ₗ[ℝ] (K n fy → ℝ) :=
  LinearMap.equivOfDetNeZero (Matrix.toLin' (gapMatrix fx fy))
    (by rw [LinearMap.det_toLin', det_gapMatrix fx fy hxy]; exact one_ne_zero)

theorem gapLinearEquiv_apply (hxy : fx < fy) (u : K n fy → ℝ) :
    gapLinearEquiv hxy u = fun r => ∑ c, gapMatrix fx fy r c * u c := by
  funext r
  rfl

theorem volume_preserving_gapLinearEquiv (hxy : fx < fy) :
    MeasurePreserving (gapLinearEquiv hxy) volume volume := by
  refine ⟨(gapLinearEquiv hxy).toLinearMap.continuous_on_pi.measurable, ?_⟩
  have hdet : (gapMatrix fx fy).det ≠ 0 := by rw [det_gapMatrix fx fy hxy]; exact one_ne_zero
  have hfun : ⇑(gapLinearEquiv hxy) = ⇑((gapMatrix fx fy).mulVecLin) := by
    funext u; rfl
  rw [hfun, Real.map_matrix_volume_pi_eq_smul_volume_pi hdet, det_gapMatrix fx fy hxy]
  simp

end Gap


namespace Gap

variable {n : ℕ}

def gapSimplexSet (fx fy : Fin n) (lam : ℝ) : Set (K n fy → ℝ) :=
  (MeasurableEquiv.piEquivPiSubtypeProd (fun _ : K n fy => ℝ) (isMid fx fy)) ⁻¹'
    (standardSimplex {r : K n fy // isMid fx fy r} lam ×ˢ
      standardSimplex {r : K n fy // ¬ isMid fx fy r} (1 - lam))

theorem volume_real_gapSimplexSet (fx fy : Fin n) {lam : ℝ} (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    volume.real (gapSimplexSet fx fy lam) =
      (lam ^ Fintype.card {r : K n fy // isMid fx fy r} /
        (Fintype.card {r : K n fy // isMid fx fy r}).factorial) *
      ((1 - lam) ^ Fintype.card {r : K n fy // ¬ isMid fx fy r} /
        (Fintype.card {r : K n fy // ¬ isMid fx fy r}).factorial) := by
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : K n fy => ℝ) (isMid fx fy)
  have he : MeasurePreserving e volume volume :=
    volume_preserving_piEquivPiSubtypeProd (fun _ : K n fy => ℝ) (isMid fx fy)
  have hS : MeasurableSet (standardSimplex {r : K n fy // isMid fx fy r} lam ×ˢ
      standardSimplex {r : K n fy // ¬ isMid fx fy r} (1 - lam)) :=
    (measurableSet_standardSimplex _ _).prod (measurableSet_standardSimplex _ _)
  have hv : volume (gapSimplexSet fx fy lam) =
      volume (standardSimplex {r : K n fy // isMid fx fy r} lam) *
      volume (standardSimplex {r : K n fy // ¬ isMid fx fy r} (1 - lam)) := by
    calc
      volume (gapSimplexSet fx fy lam)
          = volume (standardSimplex {r : K n fy // isMid fx fy r} lam ×ˢ
              standardSimplex {r : K n fy // ¬ isMid fx fy r} (1 - lam)) := by
              change volume (e ⁻¹' _) = _
              rw [he.measure_preimage hS.nullMeasurableSet]
      _ = _ := by rw [Measure.volume_eq_prod, Measure.prod_prod]
  rw [measureReal_def, hv, ENNReal.toReal_mul,
    ← measureReal_def, ← measureReal_def,
    volume_real_standardSimplex _ h0, volume_real_standardSimplex _ (sub_nonneg.mpr h1)]

end Gap
