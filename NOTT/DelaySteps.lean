import NOTT.ChildPosition
set_option backward.isDefEq.respectTransparency false
/- Lower bounds for the intervening labels, in millionths. -/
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

def FarBlock (j i : Nat) :=
  ∀ k, i≤k → k<j → Tree.Apart s.R (s.g j) (s.g k)

theorem far_bits (w : j<s.K) (q : digit s.R s.g j<2^i) : s.FarBlock j i :=
  fun _ a b => s.apart b w (fun p => Nat.not_lt.mpr a (small_index q p))

theorem move (w : j<s.K) (q : s.FarBlock j k) (u : k≤i) (a : i≤n) (l : n<j)
    (b : h*s.N<1000000*s.H i) :
    (h+Ranked.outside (n-i))*s.N<1000000*s.H n := by
  have e := s.near_span a (by omega) (s.g j) (fun t y z => q t (by omega) (by omega))
  rw [Int.add_mul]
  omega

theorem gap (l : i<j) (w : j<s.K) (p : k=i ∨ k=j) :
    441600*s.N+93000*s.wait k≤1000000*(s.H j-s.H i) := by
  have h := (s.prof.gaps l w).lines 1000000 441600 (by decide)
    (by have := (s.prof.hyp.waits (s.g i)).1;change 1000000*(s.L.length:Int)≤_;omega)
  change 441600*(s.L.length:Int)+93000*max _ _ ≤ _ at h
  unfold Scene.H Scene.wait Scene.N
  rcases p with rfl|rfl <;> omega

theorem shift_left (l : i<j) (w : j<s.K)
    (p : h*s.N<1000000*s.H i) (e : 1000000*s.last j≤m*s.N)
    (b : 907*c≤1000*(h+441600)-93*m) :
    c*s.N<1000000*s.H j := by
  have q := s.gap l w (Or.inr rfl)
  have f := Int.mul_le_mul_of_nonneg_right b (Int.le_of_lt s.positive)
  rw [Int.mul_assoc,Int.sub_mul,Int.mul_assoc,Int.mul_assoc 93,Int.add_mul] at f
  unfold last at e
  omega

theorem shift_right (l : i<j) (w : j<s.K)
    (p : h*s.N<1000000*s.H i) (e : 1000000*s.last i≤m*s.N)
    (b : 1000*c≤1093*h+441600000-93*m) :
    c*s.N<1000000*s.H j := by
  have q := s.gap l w (Or.inl rfl)
  have f := Int.mul_le_mul_of_nonneg_right b (Int.le_of_lt s.positive)
  rw [Int.mul_assoc,Int.sub_mul,Int.add_mul,Int.mul_assoc,Int.mul_assoc 93] at f
  unfold last at e
  omega

theorem child_far (w : j<s.K) (l : 3≤j) (u : Sole s.R (s.g 0) (s.g j)) :
    s.FarBlock j 1 := by
  have e := (alone_iff s.prof w (by have := s.many;omega) (by omega)).mpr u
  exact s.far_bits w (by rw [e];decide)

theorem second_ub : 1000000*s.H 1≤3360000*s.N := by
  have p := s.plenty
  have h := (s.bounds (by omega : 1<s.K)).2.1
  simp only [Int.natCast_one,Int.mul_one] at h
  omega

#print axioms Insertion.Rows.Scene.shift_left
end Scene
end
end Insertion.Rows
