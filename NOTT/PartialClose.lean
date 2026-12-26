import NOTT.OppositeWing
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

namespace Scene
variable {s : Scene d r}


namespace Delayed
variable (p : s.Delayed j)
include p

theorem not_side (b : ¬Wing (d.getD 8 0)) : ¬Wing (s.digitAt (j-1)) := by
  have := p.low
  by_cases e : j=9
  · subst j
    rw [s.letter (by have := p.size;omega)] at b
    exact b
  exact p.first _ (by omega) (by omega)

theorem ordinary (b : ¬Wing (d.getD 8 0)) : 1000000*s.H 8≤10238000*s.N := by
  have l := p.low
  apply Int.le_of_not_gt
  intro x
  apply p.end_test (common10 p.side p.low p.high) (p.start x p.low (Nat.le_refl _)) p.time_cap
  by_cases e : s.Lacks (j-1) j
  · obtain ⟨k,a⟩ := p.requires (by omega) (by omega) e (p.not_side b)
    exact p.miss_one (by omega) (by omega) a
  rw [p.complete (by omega) (by omega) e,Int.mul_zero]
  exact Int.mul_nonneg (by unfold capB;split <;> omega) (Int.le_of_lt s.positive)

theorem partial_bound (b : PartialNine d) : 1000000*s.H 8≤9970000*s.N := by
  have l := p.low
  have t := p.size
  have g := p.in_range
  apply Int.le_of_not_gt
  intro x
  have z := p.start x p.low (Nat.le_refl _)
  by_cases e : s.Lacks (j-1) j
  · obtain ⟨k,a⟩ := p.requires (by omega) (by omega) e
      (p.not_side (b.avoids _ (by decide) (by decide)))
    by_cases f : ∃ u, s.Prior u (j-1) ∧ k≠u
    · obtain ⟨u,h,v⟩ := f
      exact p.end_test (common9 p.side p.low p.high) z p.time_cap (p.miss_two (by omega) (by omega) a h v)
    have m : s.Lone (j-1) k := ⟨a,fun u h => Classical.byContradiction
      (fun n => f ⟨u,h,Ne.symm n⟩)⟩
    have y := p.miss_one (by omega) (by omega) a
    rcases p.side with v|v
    · have q := p.time_cap
      rw [v] at y q
      exact p.end_test (left9 p.low p.high) z q y
    have i : 10≤j := by
      by_cases h : j=9
      · subst j
        unfold Lacks at e
        rw [v] at e
        exact False.elim (e (s.named_edge (by omega) b.last))
      omega
    have r := p.last_lone (by omega) e m
    obtain ⟨w,u,_⟩ := p.extra_wing (by omega) e m
    have k1 : k<5 := Nat.lt_of_not_ge (fun o => b.avoids k o w (by
      rw [s.letter (by omega)];exact u))
    have d1 : 1000000*s.last (j-1)≤6360000*s.N :=
      Int.le_trans r (Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt s.positive))
    have l1 := p.start x (by omega : 9≤j-1) (by omega)
    have a1 := s.goL (by omega : j-1-1<j-1) (by omega) l1 d1
    rw [v] at y
    exact p.end_test (right9 i p.high) a1 p.time y
  apply p.end_test (common9 p.side p.low p.high) z p.time_cap
  rw [p.complete (by omega) (by omega) e,Int.mul_zero]
  exact Int.mul_nonneg (by unfold capC;split <;> omega) (Int.le_of_lt s.positive)

#print axioms Insertion.Rows.Scene.Delayed.partial_bound
end Delayed
end Scene
end
end Insertion.Rows
