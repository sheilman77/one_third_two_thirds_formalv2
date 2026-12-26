import NOTT.SideFlow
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

theorem all_three (v : r=7) (p : NoSides d) (u : z∈ideals d) (a : z.testBit 0=true)
    (b : z.testBit 1=true) (c : z.testBit 2=true) : 3*s.start z≤45*s.stop z := by
  obtain ⟨i,j,k,x,y,t⟩ := s.missing_three v p
  have g := s.out_diff x y (by decide)
  have m1 : Middle 1 := Or.inl rfl
  have m2 : Middle 2 := Or.inr rfl
  have l := s.pays_side v u m1 x a b
  have r := s.pays_side v u m2 y a c
  rcases t with ⟨f,n⟩|⟨f,n⟩
  · exact s.few3 u g (s.out_ne x f (Ne.symm n)) (s.out_diff y f (by decide)) l r
      (s.pays_side v u m1 f a b)
  exact s.few3 u g (s.out_diff x f (by decide)) (s.out_ne y f (Ne.symm n)) l r
    (s.pays_side v u m2 f a c)

theorem absent_two (v : r=7) (u : z∈ideals d) (m : Middle k) (p : Wing (wing k))
    (w : Wing n) (h : Seen d n) (a : Absent d (wing k)) (e : n≠wing k)
    (l : z.testBit 0=true) (o : z.testBit k=true) : 2*s.start z≤45*s.stop z := by
  obtain ⟨i,j,x,y,t⟩ := s.two_missing v p a w h e
  exact s.few2 u (s.out_ne x y (Ne.symm t)) (s.pays_side v u m x l o) (s.pays_side v u m y l o)

theorem absent_one (v : r=7) (u : z∈ideals d) (m : Middle k) (p : Demand d (wing k))
    (l : z.testBit 0=true) (o : z.testBit k=true) : s.start z≤45*s.stop z := by
  obtain ⟨i,x⟩ := s.missing_point v p
  exact s.few1 u (s.pays_side v u m x l o)

theorem both_missing (v : r=7) (p : NoSides d) (u : 3∈ideals d) (h : 5∈ideals d) :
    1967*s.N≤90000*(s.stop 3+s.stop 5) := by
  obtain ⟨i,j,k,x,y,t⟩ := s.missing_three v p
  have m1 : Middle 1 := Or.inl rfl
  have m2 : Middle 2 := Or.inr rfl
  have l := s.pays_side v u m1 x (by decide) (by decide)
  have r := s.pays_side v h m2 y (by decide) (by decide)
  obtain ⟨sz,eq,a,b,_,_,_,_,_,_⟩ := s.three v
  rcases t with ⟨f,n⟩|⟨f,n⟩
  · have t := s.few2 u (s.out_ne x f (Ne.symm n)) l (s.pays_side v u m1 f (by decide) (by decide))
    have g := s.few1 h r
    omega
  have t := s.few2 h (s.out_ne y f (Ne.symm n)) r (s.pays_side v h m2 f (by decide) (by decide))
  have g := s.few1 u l
  omega

#print axioms Insertion.Rows.Scene.all_three
#print axioms Insertion.Rows.Scene.both_missing
end Scene
end
end Insertion.Rows
