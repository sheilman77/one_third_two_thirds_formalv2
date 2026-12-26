import NOTT.PartialClose
import NOTT.ChildErasure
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

theorem rate_after (l : 3≤k) (u : k<j) (e : s.digitAt k=3) :
    Cuts.RateAt s.R s.A s.K s.L (s.g k) (s.g 2) 3326 6674 := by
  intro U h
  have w := p.in_range
  have t := h.has (Ne.symm (s.distinct (by omega : 2<k) (by omega)))
  obtain ⟨d,x,g,_⟩ := p.gate_lives (i:=1) (Or.inl rfl)
  have a : Ideals.Sub (Cuts.after (s.g k) U) (s.onPair 1) := by
    intro y v
    have f := s.wing_pred (k:=1) e y
    exact ⟨⟨trivial,fun c => v.1 (h.ready y (f.mpr (Or.inl c)))⟩,
      fun c => v.1 (h.ready y (f.mpr (Or.inr c)))⟩
  refine ⟨⟨t,fun i b => x.2 _ (a i b)⟩,?_⟩
  exact increasing_floor s.world d h.residual a t x (by decide) g

theorem erase_right (a : i<j) (e : s.Lacks i j) (z : s.digitAt j=5)
    (q : s.Lone i 3) (f : s.digitAt 3=3)
    (u : s.Above i h) (l : 5360000<h)
    (c : (6674*3337)*1000000000000≤(10000*3326)*(h-5360000)*b) :
    1000000*s.missed i j≤b*s.N := by
  have w := p.in_range
  have t := q.1.2.2
  have r := s.distinct (by decide : 2<3) (by omega)
  have m := s.distinct (by omega : 2<i) (by omega)
  have v := p.rate_after (by decide) (by omega) f
  have y := Cuts.erasure_short s.world s.prof (Ne.symm r) (Ne.symm m)
    (p.lone_great a e q) (by decide) v (s.rare (by decide) (by omega))
  rw [s.missed_wing (k:=2) z (s.root_one p.mode (by omega) (by omega)) m]
  apply erasure_algebra (W:=s.wait i) (d:=10000*3326) (h:=6674*3337) (l:=h-5360000)
    s.positive (Cuts.precede_nn _ _ _) (by decide) (by omega) _ _ c
  · rw [Int.mul_assoc 10000,←Int.mul_assoc 3326]
    exact y
  have o : 1000000*s.last i≤5360000*s.N := p.last_lone a e q
  rw [Int.sub_mul]
  unfold Above at u
  unfold last at o;omega

#print axioms Insertion.Rows.Scene.Delayed.erase_right
end Delayed
end Scene
end
end Insertion.Rows
