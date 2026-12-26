import NOTT.SideRows
set_option backward.isDefEq.respectTransparency false

/- The assumed lower bound on h_x tightens the adjacency bound
   before the exact correction is used. All gains here are millionths. -/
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

def Endpoint (j : Nat) (m b g h : Int) :=
  ∃ u v, Threshold j 1000000 m u v ∧
    Cap (Delay.limit (↑j) (↑v)) 1000000 m (200000000*g) b h 0

def Strength (h k g : Int) :=
  (k=1 ∧ g=255000 ∧ 8985000≤h) ∨
  (k=2 ∧ g=440000 ∧ 8985000≤h) ∨
  (k=2 ∧ g=460000 ∧ 9649650≤h)

theorem strengthens {N p a k X delta g : Int} (e : Cuts.Compare N p a 0 k X delta)
    (u : 10000*p≤3337*N) (f : (h-3339220)*N≤1000000*X) (r : Strength h k g) :
    200000000*g*N ≤ 1000000*Delay.bonus N a k := by
  have n := Int.le_of_lt e.total
  have t := (Delay.weak e u).1
  unfold Delay.Q at t
  have l : (200*(h-3339220)+33370000*k)*a≤89011138*N := by
    apply Int.le_of_mul_le_mul_left _ e.total
    have y := Int.mul_le_mul_of_nonneg_right
      (Int.mul_le_mul_of_nonneg_left f (show (0:Int)≤200 by decide)) (Int.le_of_lt e.adj)
    have z : N*((200*(h-3339220)+33370000*k)*a)=
        200*((h-3339220)*N)*a+a*(33370000*k*N) := by ipoly
    rw [z]
    rw [Int.add_zero,Int.mul_add a,Int.mul_zero,Int.sub_zero,
      show a*(200000000*X)=200*(1000000*X)*a by ipoly] at t
    omega
  rcases r with ⟨rfl,rfl,d⟩|⟨rfl,rfl,d⟩|⟨rfl,rfl,d⟩
  all_goals
    have j := Int.mul_le_mul_of_nonneg_right d (Int.le_of_lt e.adj)
    rw [Int.add_mul,Int.mul_assoc 200,Int.sub_mul,Int.mul_sub 200] at l
    unfold Delay.bonus
    omega

namespace Scene
variable (s : Scene d r)
theorem cap_at (l : i<j) (w : j+1<s.K) (a : Tree.Apart s.R (s.g j) (s.g i))
    (q : Endpoint j m b 0 h)
    (f : 1000000*s.last j≤m*s.N) (g : 1000000*s.missed i j≤b*s.N) :
    1000000*s.H i≤h*s.N := by
  obtain ⟨u,v,z,r⟩ := q
  have t := s.delay l w a z r f g
  simpa using t

theorem cap_strong {g : Int} (l : i<j) (w : j+1<s.K)
    (a : Tree.Apart s.R (s.g j) (s.g i)) (q : Endpoint j 3339220 0 g h)
    (f : 1000000*s.last j≤3339220*s.N) (o : s.missed i j=0)
    (p : 0≤F) (k : F≤s.block i j)
    (b : Strength t F g) (v : t*s.N≤1000000*s.H i) :
    1000000*s.H i≤h*s.N := by
  obtain ⟨u,c,z,r⟩ := q
  have x := s.comparison l (by omega) a p k
  dsimp -failIfUnchanged only at x
  rw [o] at x
  have e := s.rare l (by omega)
  have y := Delay.erase (exact_raw x e) x.adj x.total (by have := x.total;omega)
  have j := strengthens x e (by rw [Int.sub_mul,Int.mul_sub];omega) b
  have i := use_cap r x.total x.missing (by simp) f j y (s.endpoint w z r.den f)
  simpa using i

#print axioms Insertion.Rows.Scene.cap_strong
end Scene
end
end Insertion.Rows
