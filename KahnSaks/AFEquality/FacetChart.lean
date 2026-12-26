module

-- Modified for the Lean 4.37 module system and Palomar in December 2026.

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
public import AFEquality.PolytopeFormula

@[expose] public section

/-! Orthonormal normal and tangential coordinates for an exposed face. -/

noncomputable section
namespace AFEquality

open Set
open scoped RealInnerProductSpace
variable {m : ℕ}

theorem coe_projectedFace_eq_image_tangentCoordinates (K : Body (m+1)) (u : Sphere (m+1)) :
    (projectedFace K u : Set (Space m)) = tangentCoordinates u '' exposedFace K u.val := rfl

/-- The Euclidean inner product in the tangential chart is the ambient inner
product with the product of the two normal coordinates removed. -/
theorem tangentCoordinates_inner (u : Sphere (m+1)) (v x : Space (m+1)) :
    ⟪tangentCoordinates u v,tangentCoordinates u x⟫ = ⟪v,x⟫ - ⟪u.val,v⟫ * ⟪u.val,x⟫ := by
  have split : ⟪rotateNormal u v,rotateNormal u x⟫ =
      (normalCoordinates u v).1 * (normalCoordinates u x).1 +
        ⟪tangentCoordinates u v,tangentCoordinates u x⟫ := by
    rw [PiLp.inner_apply, Fin.sum_univ_succAbove _ (0 : Fin (m+1)),PiLp.inner_apply]
    change ⟪(rotateNormal u v) 0,(rotateNormal u x) 0⟫ +
      (∑ j : Fin m, ⟪(rotateNormal u v) ((0 : Fin (m+1)).succAbove j),
        (rotateNormal u x) ((0 : Fin (m+1)).succAbove j)⟫) = _
    rw [Real.inner_apply ((rotateNormal u v) 0) ((rotateNormal u x) 0)]
    rfl
  rw [(rotateNormal u).inner_map_map,normalCoordinates_fst,normalCoordinates_fst] at split
  linarith

end AFEquality
