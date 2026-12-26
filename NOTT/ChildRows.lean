import NOTT.ChildTable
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
theorem child_apply (p : ExactlyTwo d r) (e : Sole s.R (s.g 0) (s.g j))
    (a : 3≤j) (w : j+1<s.K) (t : ChildBound j b h)
    (f : 1000000*s.missed (j-1) j≤b*s.N) : 1000000*s.H (j-1)≤h*s.N := by
  have k := s.first_max p
  have g := s.earliest_last e
  obtain ⟨u,v,l,q⟩ := t
  have m := s.child_far (by omega) a e (j-1) (by omega) (by omega)
  have z := s.delay (by omega) w m l q (by omega) f
  simpa using z

theorem child_height (v : Children r) (a : 7≤d.length) (b : d.length≤9) :
    1000000*s.H (d.length-1)≤childHeight d.length*s.N := by
  obtain ⟨_,p,_⟩ := s.children_info v
  obtain ⟨j,l,w,k,e⟩ := s.child_point v
  have q := s.child_far w (by omega) e
  have z : j+1<s.K := by have := s.plenty;omega
  have m := s.child_miss p e (by omega : 2≤j-1) (by omega)
  apply Int.le_of_not_gt
  intro fail
  have u := s.move w q (by omega) (by omega) (by omega : j-1<j) fail
  rw [show j-1-(d.length-1)=j-d.length by omega] at u
  rcases child_table a b l k with t|⟨t,y,hg,i,c⟩
  · have := s.child_apply p e (by omega) z t (by omega)
    omega
  by_cases h : Sole s.R (s.g 1) (s.g (j-1))
  · have g := s.move w q (by omega) (by omega) (by omega : j-2<j) fail
    rw [show j-2-(d.length-1)=j-1-d.length by omega] at g
    have r := s.shift_left (by omega : j-2<j-1) (by omega)
      g (by rw [s.earliest_last h];exact s.second_ub) i
    have := s.child_apply p e (by omega) z c (by omega)
    omega
  have j1 := m.2 h
  have := s.child_apply p e (by omega) z y (by omega)
  omega

theorem lift_span (i0 : k≤i) (u : i<d.length)
    (q : s.FarBlock j k) (l : d.length≤j) (_w : j<s.K)
    (a : 1000000*s.H (d.length-1)≤m*s.N)
    (e : 0<D) (z : D*(m-Ranked.outside (d.length-1-i))≤1000000*h) :
    D*s.H i≤h*s.N := by
  have u1 := s.near_span (by omega : i≤d.length-1) (s.valid (by omega))
    (s.g j) (fun t b c => q t (by omega) (by omega))
  have y := Int.mul_le_mul_of_nonneg_right z (Int.le_of_lt s.positive)
  rw [Int.mul_assoc,Int.sub_mul,Int.mul_assoc 1000000] at y
  have t := Int.mul_le_mul_of_nonneg_left
    (show 1000000*s.H i≤m*s.N-Ranked.outside (d.length-1-i)*s.N by omega) (Int.le_of_lt e)
  rw [Int.mul_left_comm D 1000000] at t
  omega

theorem child_bound (v : Children r) (i0 : 1≤i) (u : i<d.length)
    (a : 1000000*s.H (d.length-1)≤m*s.N)
    (e : 0<D) (z : D*(m-Ranked.outside (d.length-1-i))≤1000000*h) :
    D*s.H i≤h*s.N := by
  obtain ⟨q,_⟩ := s.children_info v
  obtain ⟨j,l,w,_,f⟩ := s.child_point v
  exact s.lift_span i0 u (s.child_far w (by omega) f) l w a e z
end Scene

inductive ChildRule (d : List Nat) (r : Nat) : Form → Prop
  | out {i : Nat} {D h : Int} (v : Children r) (a : 7≤d.length) (b : d.length≤9)
      (l : 1≤i) (u : i<d.length) (e : 0<D)
      (z : D*(childHeight d.length-Ranked.outside (d.length-1-i))≤1000000*h) :
      ChildRule d r [(H i,D),(T,-h)]

theorem child_standard (d : List Nat) (r : Nat) : Standard (ChildRule d r) d r := by
  intro s _ w
  cases w with
  | out v a b l u e z =>
    have t := s.child_bound v l u (s.child_height v a b) e z
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total,Int.neg_mul]
    omega

#print axioms Insertion.Rows.child_standard
end
end Insertion.Rows
