import NOTT.SideMultiplicity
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

def Absent (d : List Nat) (z : Nat) := ∀ i, 3≤i → i<d.length → d.getD i 0≠z
def Seen (d : List Nat) (z : Nat) := ∃ i, 3≤i ∧ i<d.length ∧ d.getD i 0=z

def Second (d : List Nat) (z : Nat) :=
  ∃ i j, 3≤i ∧ i<j ∧ j<d.length ∧ Wing (d.getD i 0) ∧ d.getD i 0≠z ∧
    d.getD j 0=z ∧ ∀ k, 3≤k → k<d.length → d.getD k 0=z → k=j

structure Demand (d : List Nat) (z : Nat) : Prop where
  side : Wing z
  reason : Absent d z ∨ Second d z

def NoSides (d : List Nat) := Absent d 3 ∧ Absent d 5

namespace Scene
variable (s : Scene d r)
def Out (i z : Nat) := d.length≤i ∧ i<s.K ∧ s.digitAt i=z

theorem absent_out (a : Absent d z) (l : 3≤i) (w : i<s.K) (c : s.digitAt i=z) : s.Out i z :=
  ⟨Nat.le_of_not_gt (fun t => a i l t ((s.letter t).trans c)),w,c⟩

theorem missing_point (v : r=7) (m : Demand d z) : ∃ i, s.Out i z := by
  rcases m.reason with a|⟨i,j,l,t,b,h,e,p,u⟩
  · obtain ⟨i,l,w,f⟩ := s.exists_code v m.side
    exact ⟨i,s.absent_out a l w f⟩
  have q : s.digitAt i=d.getD i 0 := (s.letter (by omega)).symm
  have o : s.digitAt j=z := (s.letter b).symm.trans p
  obtain ⟨k,r,w,g,n⟩ := s.other_code v l t (s.valid b) h m.side q o e
  exact ⟨k,Nat.le_of_not_gt (fun b => n (u k r b ((s.letter b).trans g))),w,g⟩

theorem two_missing (v : r=7) (w : Wing z) (a : Absent d z)
    (m : Wing k) (b : Seen d k) (n : k≠z) :
    ∃ i j, s.Out i z ∧ s.Out j z ∧ j≠i := by
  obtain ⟨i,l,u,c⟩ := s.exists_code v w
  have t := s.absent_out a l u c
  obtain ⟨j,e,h,g⟩ := b
  have z1 := t.1
  obtain ⟨q,p,r,f,v⟩ := s.other_code v e (by omega : j<i) u m w ((s.letter h).symm.trans g) c n
  exact ⟨i,q,t,s.absent_out a p r f,v⟩

theorem missing_three (v : r=7) (p : NoSides d) :
    ∃ i j k, s.Out i 3 ∧ s.Out j 5 ∧ ((s.Out k 3 ∧ k≠i) ∨ (s.Out k 5 ∧ k≠j)) := by
  obtain ⟨i,j,⟨l,u,c⟩,⟨k,w,f⟩,z⟩ := s.three_sides v
  have a := s.absent_out p.1 l u c
  have b := s.absent_out p.2 k w f
  rcases z with ⟨t,y,o,g,n⟩|⟨t,y,o,g,n⟩
  · exact ⟨i,j,t,a,b,Or.inl ⟨s.absent_out p.1 y o g,n⟩⟩
  exact ⟨i,j,t,a,b,Or.inr ⟨s.absent_out p.2 y o g,n⟩⟩

theorem span_seven (v : r=7) (m : Demand d z) (a : i≤j) (u : j<d.length) (b : 3≤i) :
    value s.data (spanForm i j)≤0 := by
  obtain ⟨k,l,w,e⟩ := s.missing_point v m
  have p : 8≤2^i := Nat.pow_le_pow_right (by decide : 0<2) b
  have q : z<8 := by have := m.side;unfold Wing at this;omega
  exact s.outside_span a u ⟨k,l,w,by change s.digitAt k<2^i;omega⟩

#print axioms Insertion.Rows.Scene.span_seven
#print axioms Insertion.Rows.Scene.missing_three
end Scene
end
end Insertion.Rows
