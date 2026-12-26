import NOTT.SixGap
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

theorem delayed_rank (p : SixShape d r) :
    1000000*s.H (d.length-1)≤sixBase d.length*s.N+1000000*sixRate d.length*s.escaped := by
  by_cases h : 180000*s.N≤1000000*s.escaped
  · exact s.six_high p h
  have z := s.escaped_nn
  have n := s.positive
  have a := p.lower
  have b := p.upper
  obtain ⟨j,l,u,w,q,t,m,g⟩ := s.six_data p
  have span : ∀ i, d.length≤i → i≤j →
      Ranked.outside (i-d.length)*s.N≤1000000*(s.H (i-1)-s.H (d.length-1)) := by
    intro i x y
    have z := s.near_span (by omega : d.length-1≤i-1) (by omega)
      (s.g j) (fun k b c => q k (by omega) (by omega))
    rwa [show i-1-(d.length-1)=i-d.length by omega] at z
  have z1 := span j l (by omega)
  rcases six_table a b l u with v|⟨e,j1,⟨u1,v1,k1,k2⟩,v⟩
  · have o := s.six_low p l w q m g (by omega) v
    rw [Int.add_mul] at o
    omega
  apply Int.le_of_not_gt
  intro fail
  have p1 : sixRate d.length=9 := by rw [e];rfl
  have p2 : sixBase d.length=10840000 := by rw [e];rfl
  have i1 : 10840000*s.N<1000000*s.H 10 := by
    rw [p1,p2,e] at fail
    change 10840000*s.N+1000000*9*s.escaped<1000000*s.H 10 at fail
    omega
  rcases s.six_gap p e j1 (by omega) t i1 with ⟨x,y⟩|y
  · have o := s.gain (by omega) w (q (j-1) (by omega) (by omega)) y k1 k2 m x
    rw [Int.add_mul] at o
    rw [p1] at fail
    omega
  have z2 := span (j-1) (by omega) (by omega)
  rw [show j-1-1=j-2 by omega] at z2
  have o := s.six_low p l w q m g (by omega) v
  rw [Int.add_mul,Int.add_mul] at o
  omega

end Scene

def delayForm (d : List Nat) (h : Int) : Form :=
  (H (d.length-1),1000)::(T,-h)::(omissions d).map (fun z => (run z,-(1000*sixRate d.length)))

inductive SixRule (d : List Nat) (r : Nat) : Form → Prop
  | delay {h : Int} (p : SixShape d r) (v : sixBase d.length≤1000*h) :
      SixRule d r (delayForm d h)

theorem six_standard (d : List Nat) (r : Nat) : Standard (SixRule d r) d r := by
  intro s _ w
  cases w with
  | @delay h p v =>
    have i := s.delayed_rank p
    have j := Int.mul_le_mul_of_nonneg_right v (Int.le_of_lt s.positive)
    rw [Int.mul_assoc] at j
    rw [Int.mul_assoc 1000000] at i
    rw [value,delayForm,Finite.cons,Finite.cons,mapped]
    change 1000*s.data (.field (.rank (d.length-1)))+(-h*s.data T+
      tally (omissions d) (fun z => -(1000*sixRate d.length)*s.data (run z)))≤0
    rw [s.count_rank,s.total,Int.neg_mul,scale,Int.neg_mul,Int.mul_assoc 1000]
    unfold Scene.escaped at i
    omega

#print axioms Insertion.Rows.six_standard
end
end Insertion.Rows
