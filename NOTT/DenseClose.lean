import NOTT.DenseTests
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

theorem sole_extra (q : NoSides d) (x : s.Above 8 8985000)
    (a : s.Prior i (j-1)) : Cuts.Greatest s.R (s.g i) (s.g (j-1)) := by
  have w := p.in_range
  have u := a.2.2
  have t := p.above3 q a.1 (by omega)
  refine ⟨a.2.1,?_⟩
  intro y f
  obtain ⟨k,v,rfl⟩ := s.prof.cover y
  by_cases l : k<3
  · exact Or.inr (s.edge_high t k l)
  have b : s.Prior k (j-1) := ⟨by omega,f,Tree.increasing s.prof v f⟩
  exact Or.inl (congrArg _ (p.no_two q x b a))

theorem small_extra (q : NoSides d) (x : s.Above 8 8985000)
    (e : DenseShape d n) (a : s.Prior i (j-1)) (b : s.Flat i) (u : j≤13) :
    i<n ∧ 1000000*s.last (j-1)≤6360000*s.N := by
  have g := p.in_range
  have f := a.2.2
  have t := p.size
  have l : i<9 := by
    apply Nat.lt_of_not_ge
    intro z
    have d := p.jump q x z (by omega) b
    have y := p.advance d (by omega) (by omega) (by omega : j-1<j)
    exact p.end_test (dense_late (by omega) u z (by omega)) y p.time (by rw [p.nested q];simp)
  have c := s.high_bit (by omega) (p.above3 q a.1 (by omega)) b
  have m := e.small i a.1 l ((s.letter (by omega)).trans c)
  constructor
  · apply Nat.lt_of_not_ge
    intro z
    have y := e.size
    have r := p.dense_cover e z l 3 (by omega)
    have no := (s.outside_three (by decide : 3≤3) (by omega))
    rcases b _ r with h|h|h
    · exact no.1.1.2 h
    · exact no.1.2 h
    exact no.2 h
  rw [s.last_great (p.sole_extra q x a)]
  exact Int.le_trans (s.rank_ub (by omega))
    (Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt s.positive))

theorem dense (q : NoSides d) (e : DenseShape d n) : 1000000*s.H 8≤8985000*s.N := by
  apply Int.le_of_not_gt
  intro x
  obtain ⟨l,u,i,a,b⟩ := p.dense_data q x e.toDenseNine
  obtain ⟨m,c⟩ := p.small_extra q x e a b u
  have w := p.in_range
  have count := p.count_one q a
  have y : s.Covers (j-2) n → False := by
    intro f
    have g := p.sole_extra q x a
    have t : Ideals.Sub (preds s.R (s.g (j-1))) (preds s.R (s.g (j-2))) := by
      intro z h
      rcases g.all z h with rfl|d
      · exact f _ m
      exact s.world.strict.trans d (f _ m)
    have z := p.start x (by omega : 9≤j-1) (by omega)
    rw [show j-1-1=j-2 by omega] at z
    have k := s.goD (by omega) (by omega) z t c
    obtain ⟨a,u⟩ := dense_end l u
    exact p.bonus_test a k (p.nested q) count u
  have t := e.size
  have r : 9≤j-2 := by
    by_cases h : j-2<9
    · exact False.elim (y (p.dense_cover e (by omega) h))
    omega
  obtain ⟨k,⟨g,f,o⟩,a⟩ := first_index
    (show ∃ k, 9≤k ∧ k≤j-2 ∧ ¬s.Covers k n from ⟨j-2,r,Nat.le_refl _,y⟩)
  have z := p.first_bound q x e o g (by omega) (fun i l t =>
    Classical.byContradiction (fun u => a i t ⟨l,by omega,u⟩))
  have h := p.advance z (by omega) f (by omega)
  have d := s.goL (by omega) (by omega) h c
  obtain ⟨b,y1⟩ := dense_early (by omega) u g (by omega)
  exact p.bonus_test b d (p.nested q) count y1

#print axioms Insertion.Rows.Scene.Delayed.dense
end Delayed
end Scene
end
end Insertion.Rows
