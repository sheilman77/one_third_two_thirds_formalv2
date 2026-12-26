import NOTT.SixStructure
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

theorem rank_ub (w : i<s.K) :
    1000000*s.H i≤(1000000*↑i+2360000)*s.N := by
  have t := (s.bounds w).2.1
  rw [Int.add_mul,Int.mul_assoc 100] at t
  rw [Int.add_mul,Int.mul_assoc 1000000]
  omega

theorem rank_lb (w : i<s.K) :
    (1000000*↑i-360000)*s.N≤1000000*s.H i := by
  have t := (s.bounds w).1
  rw [Int.sub_mul,Int.mul_assoc 100] at t
  rw [Int.sub_mul,Int.mul_assoc 1000000]
  omega

theorem four_bottom (x : Nat) (v : ∀ a, s.R a (s.g x) → ∃ k, k<4 ∧ s.g k=a)
    {f : s.α → Int} (l : f ∈ s.L) :
    bottom s.R f (s.g x)≤f (s.g 0)+f (s.g 1)+f (s.g 2)+f (s.g 3)-2 := by
  have a := (s.world.lists.exactList _).mp l
  have q := s.plenty
  have ne : ∀ i j, i<j → j<4 → f (s.g i)≠f (s.g j) :=
    fun _ _ b c e => s.distinct b (by omega) (a.unique e)
  have n01 := ne 0 1 (by decide) (by decide)
  have n02 := ne 0 2 (by decide) (by decide)
  have n03 := ne 0 3 (by decide) (by decide)
  have n12 := ne 1 2 (by decide) (by decide)
  have n13 := ne 1 3 (by decide) (by decide)
  have n23 := ne 2 3 (by decide) (by decide)
  have a0 := a.bound (s.g 0)
  have a1 := a.bound (s.g 1)
  have a2 := a.bound (s.g 2)
  have a3 := a.bound (s.g 3)
  rcases (s.lower x l).hit with u|⟨t,h,b⟩
  · omega
  obtain ⟨k,w,rfl⟩ := v t h
  rcases (show k=0 ∨ k=1 ∨ k=2 ∨ k=3 by omega) with rfl|rfl|rfl|rfl <;> omega

theorem four_max (q : TwoChildren r) (x : Nat)
    (v : ∀ a, s.R a (s.g x) → ∃ k, k<4 ∧ s.g k=a) :
    1000000*s.last x≤7965000*s.N := by
  have m := s.plenty
  have a := s.mean12 q
  have t := s.rank_ub (by omega : 2<s.K)
  have u := s.rank_ub (by omega : 3<s.K)
  have h : s.last x≤s.H 0+s.H 1+s.H 2+s.H 3-6*s.N := by
    rw [s.as_bottom]
    have e := Finite.mono (fun f l => s.four_bottom x v l)
    rw [minus,plus,plus,plus,const] at e
    unfold Scene.H mean Scene.N;omega
  change 1000000*s.H 2≤4360000*s.N at t
  change 1000000*s.H 3≤5360000*s.N at u
  omega

theorem six_extra (p : SixShape d r) (a : d.length=11)
    (t : ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1)
    (l : 4≤k) (b : k<11) (v : s.R (s.g k) (s.g i)) :
    1≤s.block i j ∧ s.missed i j=0 := by
  have z : Ideals.Sub (preds s.R (s.g j)) (preds s.R (s.g k)) := by
    intro x h
    rcases t _ h with rfl|rfl
    · exact s.named_edge (by omega) (p.above k (by omega) (by omega))
    exact s.named_edge (by omega) (p.both a k l b)
  exact ⟨s.extra v z,s.no_missed (fun x h => s.world.strict.trans (z x h) v)⟩

#print axioms Insertion.Rows.Scene.four_max
end Scene
end
end Insertion.Rows
