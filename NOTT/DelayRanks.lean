import NOTT.DelayCap
import NOTT.SpanRows
import NOTT.TwoMinima
set_option backward.isDefEq.respectTransparency false

/- A terminal line can use any verified waiting-time threshold.
   Here j is the zero-based label of the delayed point. -/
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

def Threshold (j : Nat) (D m : Int) (u v : Nat) :=
  (u,v) ∈ thresholds ∧ (u=1000000 ∨
    D*(↑u+360000)+1000000*m≤1000000*(D*↑j))

namespace Scene
variable (s : Scene d r)

def last (j : Nat) := s.H j-s.wait j
def missed (i j : Nat) := Cuts.unfinished s.R s.L (s.g i) (s.g j)
def block (i j : Nat) := (↑(card s.A (Cuts.eligible s.R (s.g i) (s.g j))):Int)

theorem bounds (w : i<s.K) : (100*↑i-36)*s.N≤100*s.H i ∧
    100*s.H i≤(100*↑i+236)*s.N ∧ 4*s.wait i<81*s.N ∧ s.N≤s.wait i := by
  obtain ⟨⟨a,b⟩,t,_⟩ := s.prof.bounds w
  have p := s.positive
  have l := (s.prof.hyp.waits (s.g i)).1
  unfold Ranked.error at a b
  unfold Scene.H Scene.N Scene.wait
  unfold Scene.N at p
  rw [Int.sub_mul,Int.add_mul,Int.mul_assoc 100]
  omega

theorem threshold (w : j<s.K) (e : Threshold j D m u v) (p : 0<D)
    (f : D*s.last j≤m*s.N) : ↑u*s.N≤1000000*s.wait j := by
  have a := s.bounds w
  rcases e.2 with z|z
  · subst u;omega
  have t := Int.mul_le_mul_of_nonneg_right z (Int.le_of_lt s.positive)
  apply Int.le_of_mul_le_mul_left _ p
  have l := Int.mul_le_mul_of_nonneg_left a.1 (Int.le_of_lt p)
  rw [Int.add_mul,Int.mul_assoc D,Int.add_mul,Int.mul_assoc 1000000,
      Int.mul_assoc 1000000,Int.mul_assoc D] at t
  rw [Int.sub_mul,Int.mul_assoc 100,Int.mul_sub,Int.mul_left_comm D 100,
    Int.mul_left_comm D 36,Int.mul_left_comm D 100] at l
  rw [last,Int.mul_sub] at f
  rw [Int.mul_add D,Int.mul_left_comm D 360000] at t
  rw [Int.mul_left_comm D 1000000]
  omega

theorem endpoint (w : j+1<s.K) (e : Threshold j D m u v) (p : 0<D)
    (f : D*s.last j≤m*s.N) :
    1093000*s.H j≤Delay.limit (↑j) (↑v)*s.N+93000*s.last j := by
  have l := s.threshold (by omega) e p f
  have t := (s.prof.gaps (show j<j+1 by omega) w).lines u v e.1
    (Int.le_trans l (Int.mul_le_mul_of_nonneg_left (Int.le_max_left _ _) (by decide)))
  have z := (s.bounds w).2.1
  have q := Int.le_max_left (s.wait j) (s.wait (j+1))
  unfold Scene.last Scene.H Scene.wait Scene.N at *
  rw [Int.natCast_succ,Int.mul_add 100 (↑j),Int.mul_one,Int.add_mul,Int.add_mul,
    Int.mul_assoc 100] at z
  rw [Delay.limit,Int.sub_mul,Int.add_mul,Int.mul_assoc 1000000]
  omega

theorem comparison (_l : i<j) (_w : j<s.K) (a : Tree.Apart s.R (s.g j) (s.g i))
    (p : 0≤F) (f : F≤s.block i j) :
    let q := Law.ofPair s.L (s.g i) (s.g j)
    Cuts.Compare s.N q.P q.b (s.missed i j) F (s.H i-s.last j) (s.H j-s.H i) := by
  have z := Cuts.comparison s.prof.hyp.ks s.world s.prof.hyp.nonempty
    (Ne.symm a.1) a.2.2 a.2.1 p f
  dsimp -failIfUnchanged only at z
  rw [Cuts.offset_eq] at z
  have b : s.H i-s.last j = mean s.L (s.g i)-mean s.L (s.g j)+One.W s.R s.L (s.g j) := by
    unfold last Scene.H Scene.wait;omega
  rw [b,show s.H j-s.H i=mean s.L (s.g j)-mean s.L (s.g i) by unfold Scene.H;omega]
  exact z

theorem delay (l : i<j) (w : j+1<s.K) (a : Tree.Apart s.R (s.g j) (s.g i))
    (e : Threshold j D m u v) (q : Cap (Delay.limit (↑j) (↑v)) D m 0 b h c)
    (f : D*s.last j≤m*s.N) (g : D*s.missed i j≤b*s.N) :
    D*s.H i≤h*s.N+c*s.missed i j :=
  Delay.delay q g f (s.comparison l (by omega) a (Int.le_refl 0) (Int.ofNat_nonneg _))
    (s.rare l (by omega)) (s.endpoint w e q.den f)

#print axioms Insertion.Rows.Scene.delay
end Scene
end
end Insertion.Rows
