import NOTT.HighInterval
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

def stepD (h m : Int) := (124855*h+33315000000-24855*m)/100000
def stepL (h m : Int) := (1000*(h+441600)-93*m)/907
def stepN (h m : Int) := (1093*h+441600000-93*m)/1000

theorem floor_mul (a : Int) {b : Int} (u : 0<b) : b*(a/b)≤a := by
  have := Int.emod_nonneg a (show b≠0 by omega)
  have := Int.emod_add_mul_ediv a b
  omega

theorem goD (l : i<j) (w : j<s.K) (z : s.Above i h)
    (q : Ideals.Sub (preds s.R (s.g j)) (preds s.R (s.g i)))
    (f : 1000000*s.last j≤m*s.N) : s.Above j (stepD h m) := by
  have e := (Cuts.earlier s.prof s.world l w q).1
  have a := Int.mul_nonneg (Int.ofNat_nonneg (card s.A (Cuts.eligible s.R (s.g i) (s.g j))))
    (Int.le_of_lt s.positive)
  have v := Int.mul_le_mul_of_nonneg_right
    (floor_mul (124855*h+33315000000-24855*m) (by decide : (0:Int)<100000)) (Int.le_of_lt s.positive)
  change 100000*stepD h m*s.N≤_ at v
  rw [Int.sub_mul,Int.add_mul,Int.mul_assoc 124855,Int.mul_assoc 24855,Int.mul_assoc 100000] at v
  unfold Above Scene.last Scene.H Scene.wait Scene.N at *
  omega

theorem goL (l : i<j) (w : j<s.K) (z : s.Above i h) (f : 1000000*s.last j≤m*s.N) :
    s.Above j (stepL h m) :=
  s.shift_left l w z f (floor_mul _ (by decide))

theorem goN (l : i<j) (w : j<s.K) (z : s.Above i h) (f : 1000000*s.last i≤m*s.N) :
    s.Above j (stepN h m) :=
  s.shift_right l w z f (floor_mul _ (by decide))

variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem jump (q : NoSides d) (x : s.Above 8 h) (u : 9≤i) (t : i<j) (f : s.Flat i) :
    s.Above i (stepD (bench h i) 4009380) := by
  have m := s.max_three p.mode f
  have w := p.in_range
  exact s.goD (by omega) (by omega) (p.start x u (by omega))
    (s.contains f (p.above3 q (by omega) (by omega))) (by omega)

#print axioms Insertion.Rows.Scene.goD
end Delayed
end Scene
end
end Insertion.Rows
