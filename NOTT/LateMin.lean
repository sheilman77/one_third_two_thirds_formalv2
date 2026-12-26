import NOTT.DelayRanks
set_option backward.isDefEq.respectTransparency false
/- Delay test for an exterior minimum. Each possible later label
   requires just one threshold and one endpoint certificate. -/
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

def splitSpan (n i j : Nat) := Ranked.outside (n-1-i)+Ranked.outside (j-n)
def LateTest (n i : Nat) (D h : Int) :=
  0<D ∧ ∀ j, n≤j → j≤22 → ∃ u v,
    Threshold j (1000000*D) 0 u v ∧
    Cap (Delay.limit (↑j) (↑v)) (1000000*D) 0 0 0 (1000000*h+D*splitSpan n i j) 0

namespace Scene
variable (s : Scene d r)

theorem min_last (a : Opening.MinPt s.R (s.g j)) : s.last j=0 := by
  have l : s.wait j=s.H j := by
    unfold Scene.wait Scene.H W mean Scene.N
    have t : (s.L.length:Int)=tally s.L (fun _ => 1) := by rw [const,Int.mul_one]
    rw [t,←plus]
    apply equal
    intro f _
    have u : Lower s.R id f (s.g j) 0 :=
      ⟨Int.le_refl _,fun y v => False.elim (a y v),Or.inl rfl⟩
    rw [Rank.wait,u.eq]
    omega
  rw [last,l,Int.sub_self]

theorem late (w : j<s.K) :
    100*(↑j*s.N)<2161*s.N+100*s.last j := by
  obtain ⟨p,_,u,_⟩ := s.bounds w
  rw [Int.sub_mul,Int.mul_assoc] at p
  unfold last;omega

theorem wait_range (w : j<s.K) (f : s.last j≤4*s.N) : j≤25 := by
  have a := s.late w
  apply Nat.le_of_not_gt
  intro e
  have b := Int.mul_le_mul_of_nonneg_right (show (26:Int)≤↑j by omega)
    (Int.le_of_lt s.positive)
  have := s.positive;omega

theorem split_span (u : i<d.length) (l : d.length≤j) (w : j<s.K)
    (f : ∀ k, i≤k → k<j → Tree.Apart s.R (s.g j) (s.g k)) :
    splitSpan d.length i j*s.N ≤ 1000000*(s.H (j-1)-s.H i) := by
  have a := s.near_span (show i≤d.length-1 by omega)
    (s.valid (by omega)) (s.g j) (fun k b t => f k b (by omega))
  have q := s.near_span (show d.length-1≤j-1 by omega) (by omega)
    (s.g j) (fun k b t => f k (by omega) (by omega))
  rw [show j-1-(d.length-1)=j-d.length by omega] at q
  rw [splitSpan,Int.add_mul]
  omega

theorem finish_split (p : 0<D) (u : i<d.length) (l : d.length≤j) (w : j<s.K)
    (f : ∀ k, i≤k → k<j → Tree.Apart s.R (s.g j) (s.g k))
    (g : 1000000*D*s.H (j-1)≤(1000000*h+D*splitSpan d.length i j)*s.N) :
    D*s.H i≤h*s.N := by
  have q := Int.mul_le_mul_of_nonneg_left (s.split_span u l w f) (Int.le_of_lt p)
  rw [Int.mul_left_comm D 1000000,Int.mul_sub D,←Int.mul_assoc D] at q
  rw [Int.mul_assoc 1000000,Int.add_mul,Int.mul_assoc 1000000] at g
  omega

theorem no_missed (e : Ideals.Sub (preds s.R (s.g j)) (preds s.R (s.g i))) :
    s.missed i j=0 :=
  Cuts.no_missing s.L e (fun _ f => (s.world.lists.exactList _).mp f)

theorem late_min (q : r=0) (a : i<d.length) (x : LateTest d.length i D h) :
    D*s.H i≤h*s.N := by
  obtain ⟨j,l,w,v⟩ := s.outside_min q
  have z := s.min_last (j:=j) v
  have y : j≤22 := by
    have t := s.late w
    apply Nat.le_of_not_gt
    intro b
    have := Int.mul_le_mul_of_nonneg_right (show (23:Int)≤↑j by omega) (Int.le_of_lt s.positive)
    have := s.positive
    omega
  have t : j+1<s.K := by have := s.plenty;omega
  have g : ∀ k, i≤k → k<j → Tree.Apart s.R (s.g j) (s.g k) :=
    fun k _ p => s.apart p w (fun u => v _ (digit_bit.mp u).2)
  obtain ⟨u,b,e,k⟩ := x.2 j l y
  have o : s.missed (j-1) j=0 := s.no_missed (fun _ d => False.elim (v _ d))
  have bnd := s.delay (by omega : j-1<j) t (g _ (by omega) (by omega)) e k
    (by simp [z]) (by simp [o])
  apply s.finish_split x.1 a l w g
  simpa using bnd
end Scene

inductive LateRule (d : List Nat) (r : Nat) : Form → Prop
  | ext {i : Nat} {D h : Int} (q : r=0) (u : i<d.length) (e : LateTest d.length i D h) :
      LateRule d r [(H i,D),(T,-h)]

theorem late_standard (d : List Nat) (r : Nat) : Standard (LateRule d r) d r := by
  intro s _ w
  cases w with
  | ext q u e =>
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total,Int.neg_mul]
    have := s.late_min q u e
    omega

#print axioms Insertion.Rows.late_standard
end
end Insertion.Rows
