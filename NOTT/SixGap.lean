import NOTT.SixTable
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
variable (s : Scene d r)

theorem separated (l : i<j) (w : j<s.K) : 664650*s.N≤1000000*(s.H j-s.H i) := by
  have t := (s.prof.gaps l w).basic
  unfold Scene.N Scene.H
  omega

theorem comparable (v : s.R (s.g i) (s.g j)) : s.N≤s.H j-s.H i := by
  have := s.prof.hyp.compar v
  unfold Scene.N Scene.H;omega

theorem six_gap (p : SixShape d r) (a : d.length=11) (l : j=12 ∨ j=13) (w : j<s.K)
    (g : ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1)
    (f : 10840000*s.N<1000000*s.H 10) :
    (1≤s.block (j-1) j ∧ s.missed (j-1) j=0) ∨
      760000*s.N≤1000000*(s.H (j-1)-s.H (j-2)) := by
  by_cases b : ∃ k, 4≤k ∧ k<11 ∧ s.R (s.g k) (s.g (j-1))
  · obtain ⟨k,u,v,r⟩ := b
    exact Or.inl (s.six_extra p a g u v r)
  right
  have z := s.positive
  by_cases e : s.R (s.g (j-2)) (s.g (j-1))
  · have := s.comparable e;omega
  have t : ∀ x, s.R x (s.g (j-1)) → ∃ k, k<4 ∧ s.g k=x := by
    intro x q
    obtain ⟨i,v,rfl⟩ := s.prof.cover x
    have h := Tree.increasing s.prof v q
    have n : i≠j-2 := fun a => e (a ▸ q)
    have i1 : i<4 := Nat.lt_of_not_ge (fun o => b ⟨i,o,by omega,q⟩)
    exact ⟨i,i1,rfl⟩
  have s1 := s.four_max (Or.inr (Or.inr p.mode)) _ t
  have s2 := s.separated (by omega : 10<j-1) (by omega)
  have s3 := s.gap (by omega : j-2<j-1) (by omega) (Or.inr rfl)
  unfold last at s1
  omega

theorem six_high (p : SixShape d r) (q : 180000*s.N≤1000000*s.escaped) :
    1000000*s.H (d.length-1)≤sixBase d.length*s.N+1000000*sixRate d.length*s.escaped := by
  have t := s.rank_ub (s.valid (by have := p.lower;omega : d.length-1<d.length))
  have a := p.lower
  have b := p.upper
  have c := s.positive
  rcases (show d.length=7 ∨ d.length=8 ∨ d.length=9 ∨ d.length=10 ∨ d.length=11 by omega)
    with h|h|h|h|h <;> rw [h] at t ⊢ <;>
    simp [sixBase,sixRate] at t ⊢ <;> omega

theorem six_low (p : SixShape d r) (l : d.length≤j) (w : j+1<s.K) (q : s.FarBlock j 2)
    (m : 1000000*s.last j≤3245000*s.N) (g : s.missed (j-1) j≤s.escaped)
    (t : 1000000*s.escaped≤180000*s.N) (u : SixBound d.length j h) :
    1000000*s.H (j-1)≤h*s.N+1000000*sixRate d.length*s.escaped := by
  have a := p.lower
  obtain ⟨k,c,e,b⟩ := u
  have r := s.delay (by omega : j-1<j) w (q _ (by omega) (by omega)) e b m (by omega)
  exact Int.le_trans r (Int.add_le_add_left (Int.mul_le_mul_of_nonneg_left g b.slope) _)

#print axioms Insertion.Rows.Scene.six_gap
end Scene
end
end Insertion.Rows
