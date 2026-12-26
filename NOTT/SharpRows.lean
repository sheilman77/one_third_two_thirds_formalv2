import NOTT.SharpShape
import NOTT.CoreRows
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

theorem child_sharp (v : Children r) (x : StrongChild d) :
    1000000*s.H (d.length-1)≤8850000*s.N := by
  obtain ⟨_,p,_⟩ := s.children_info v
  obtain ⟨j,l,w,k,e⟩ := s.child_point v
  have z : j+1<s.K := by have := s.plenty;omega
  have n := x.1
  rw [n] at l ⊢
  have q := s.child_far w (by omega) e
  apply Int.le_of_not_gt
  intro fail
  have back : ∀ i, 9≤i → i≤j → sharp i*s.N<1000000*s.H (i-1) := by
    intro i a b
    have u := s.move w q (by omega) (by omega) (by omega : i-1<j) fail
    rw [show i-1-(9-1)=i-9 by omega] at u
    exact u
  have jump : ∀ i, 9≤i → i<j → Sole s.R (s.g 1) (s.g i) →
      raised i*s.N<1000000*s.H i := by
    intro i a b h
    exact s.shift_left (by omega : i-1<i) (by omega) (back i a (by omega))
      (by rw [s.earliest_last h];exact s.second_ub) (sharp_raised i)
  have no : ∀ i, 9≤i → i<j → ¬Sole s.R (s.g 1) (s.g i) := by
    intro i a b h
    by_cases t : i=j-1
    · subst i
      obtain ⟨B,T,g,r⟩ := sole_test (by omega) k
      have u := jump _ a b h
      have o := s.child_erasure p e (by omega) (by omega) h u g r
      have := s.child_apply p e (by omega) z T o
      omega
    have f : ¬Sole s.R (s.g 1) (s.g (j-1)) := by
      intro f
      obtain ⟨B,T,g,r⟩ := sole_test (by omega) k
      have u := jump (j-1) (by omega) (by omega) f
      have o := s.child_erasure p e (by omega) (by omega) f u g r
      have := s.child_apply p e (by omega) z T o
      omega
    have u := s.move w q (by omega) (by omega) (by omega : j-1<j) (jump i a b h)
    have r := (s.child_miss p e (by omega : 2≤j-1) (by omega)).2 f
    have o := s.child_apply p e (by omega) z (earlier_test a (by omega) k) (by omega)
    omega
  obtain ⟨r,o⟩ := s.child_clean p x no w e (by omega : 2≤j-1) (by omega)
  have u := back j l (by omega)
  rcases clean_test l k with t|⟨a,⟨u1,v1,f,b⟩,m,g,y⟩
  · have := s.child_apply p e (by omega) z t (by simp [r]);omega
  rcases o with i|i
  · have ma := s.first_max p
    have t := s.gain (by omega) z (q (j-1) (by omega) (by omega)) r f b
      (by rw [s.earliest_last e];omega) i
    omega
  have d1 := s.shift_left (by omega : j-1-1<j-1) (by omega) (back (j-1) (by omega)
    (by omega)) i g
  have := s.child_apply p e (by omega) z y (by simp [r])
  omega

end Scene

inductive SharpRule (d : List Nat) (r : Nat) : Form → Prop
  | upper {i : Nat} {D h : Int} (v : Children r) (a : StrongChild d)
      (l : 1≤i) (u : i<d.length) (e : 0<D)
      (z : D*(8850000-Ranked.outside (d.length-1-i))≤1000000*h) :
      SharpRule d r [(H i,D),(T,-h)]

theorem sharp_standard (d : List Nat) (r : Nat) : Standard (SharpRule d r) d r := by
  intro s _ w
  cases w with
  | upper v a l u e z =>
    have t := s.child_bound v l u (s.child_sharp v a) e z
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total,Int.neg_mul]
    omega

#print axioms Insertion.Rows.sharp_standard
end
end Insertion.Rows
