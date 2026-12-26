import NOTT.DelaySteps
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

theorem extra {x : s.α} (a : s.R x (s.g i))
    (b : Ideals.Sub (preds s.R (s.g j)) (preds s.R x)) : 1≤s.block i j := by
  have e : Cuts.eligible s.R (s.g i) (s.g j) x := ⟨a,b⟩
  have t := card_drop s.roster e
  unfold block
  omega

theorem delay_bonus (l : i<j) (w : j+1<s.K) (a : Tree.Apart s.R (s.g j) (s.g i))
    (s0 : s.missed i j=0)
    (e : Threshold j D m u v)
    (q : Cap (Delay.limit (↑j) (↑v)) D m (33370000*F*D) 0 h 0)
    (f : D*s.last j≤m*s.N) (p : 0≤F) (g : F≤s.block i j) :
    D*s.H i≤h*s.N := by
  have t := s.comparison l (by omega) a p g
  dsimp -failIfUnchanged only at t
  rw [s0] at t
  have r := Delay.erase (weak t (s.rare l (by omega))) t.adj t.total (by have := t.total;omega)
  have z := use_cap q t.total t.missing (by simp) f (by
    rw [Int.mul_assoc (33370000*F),Int.mul_left_comm D]
    exact Int.le_refl _) r (s.endpoint w e q.den f)
  simpa using z

theorem gain (l : i<j) (w : j+1<s.K) (a : Tree.Apart s.R (s.g j) (s.g i))
    (s0 : s.missed i j=0) (e : Threshold j 1000000 m u v)
    (q : Cap (Delay.limit (↑j) (↑v)) 1000000 m 33370000000000 0 h 0)
    (f : 1000000*s.last j≤m*s.N) (g : 1≤s.block i j) :
    1000000*s.H i≤h*s.N :=
  s.delay_bonus l w a s0 e q f (by decide : (0:Int)≤1) g

#print axioms Insertion.Rows.Scene.gain
end Scene
end
end Insertion.Rows
