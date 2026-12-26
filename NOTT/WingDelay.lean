import NOTT.StrongDelay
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

def Above (i : Nat) (h : Int) := h*s.N<1000000*s.H i

theorem Above.lower {s : Scene d r} (a : s.Above i h) (b : m≤h) : s.Above i m :=
  Int.lt_of_le_of_lt (Int.mul_le_mul_of_nonneg_right b (Int.le_of_lt s.positive)) a

theorem Above.false {s : Scene d r} (a : s.Above i h)
    (b : 1000000*s.H i≤h*s.N) : False := Int.not_le_of_gt a b

structure Delayed (j : Nat) : Prop where
  mode : r=7
  size : d.length=9
  low : 9≤j
  high : j≤25
  side : Wing (s.digitAt j)
  first : ∀ i, 9≤i → i<j → ¬Wing (s.digitAt i)

theorem delayed (v : r=7) (u : d.length=9) (p : Demand d z) : ∃ j, s.Delayed j := by
  obtain ⟨i,b,w,c⟩ := s.missing_point v p
  have q : ∃ j, 9≤j ∧ j<s.K ∧ Wing (s.digitAt j) := ⟨i,by omega,w,c.symm ▸ p.side⟩
  obtain ⟨j,⟨l,t,a⟩,g⟩ := first_index q
  have y := s.wing_time v a
  have := s.positive
  exact ⟨j,v,u,l,s.wait_range t (by omega),a,fun i k f e => g _ f ⟨k,by omega,e⟩⟩

def bench (h : Int) (j : Nat) := h+Ranked.outside (j-9)

namespace Delayed
variable {s : Scene d r} (p : s.Delayed j)
include p
theorem room : j+1<s.K := by have := p.high;have := s.plenty;omega
theorem in_range : j<s.K := by have := p.room;omega
theorem far : s.FarBlock j 3 := by
  have a := p.side
  apply s.far_bits p.in_range
  change s.digitAt j<8;unfold Wing at a;omega

theorem time : 1000000*s.last j≤3339220*s.N := by
  have := s.wing_time p.mode p.side;omega

theorem advance (x : s.Above i h) (l : 3≤i) (a : i≤k) (b : k<j) :
    s.Above k (h+Ranked.outside (k-i)) :=
  s.move p.in_range p.far l a b x

theorem start (x : s.Above 8 h) (l : 9≤k) (b : k≤j) :
    s.Above (k-1) (bench h k) := by
  have q := p.advance x (by decide) (by omega) (by omega : k-1<j)
  rw [show k-1-8=k-9 by omega] at q
  exact q

theorem end_test (e : Endpoint j m b 0 h) (x : s.Above (j-1) h)
    (z : 1000000*s.last j≤m*s.N) (u : 1000000*s.missed (j-1) j≤b*s.N) : False := by
  have := p.low
  exact x.false (s.cap_at (by omega) p.room (p.far _ (by omega) (by omega)) e z u)

theorem bonus_test {g : Int} (e : Endpoint j 3339220 0 g h) (x : s.Above (j-1) h)
    (o : s.missed (j-1) j=0) (a : F≤s.block (j-1) j) (q : Strength h F g) : False := by
  have := p.low
  exact x.false (s.cap_strong (by omega) p.room (p.far _ (by omega) (by omega)) e p.time o
    (by unfold Strength at q;omega) a q (Int.le_of_lt x))

theorem direct (e : Endpoint j 3339220 b 0 (bench h j)) (x : s.Above 8 h)
    (u : 1000000*s.missed (j-1) j≤b*s.N) : False :=
  p.end_test e (p.start x p.low (Nat.le_refl _)) p.time u

#print axioms Insertion.Rows.Scene.Delayed.bonus_test
end Delayed
end Scene
end
end Insertion.Rows
