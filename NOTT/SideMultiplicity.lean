import NOTT.SideExistence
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

def Other (j z : Nat) := ∃ t, 3≤t ∧ t<s.K ∧ s.digitAt t=z ∧ t≠j

theorem single_if (v : r=7) (m : Middle k) (u : ¬s.Other j (wing k)) :
    Single s.R (s.onPair k) (s.g (3-k)) (s.g j) := by
  intro x p
  by_cases h : x=s.g (3-k)
  · exact Or.inl h
  have z := s.gate v m
  have q : s.outside3 x := by rw [←z.next];exact ⟨p.1,h⟩
  obtain ⟨t,w,rfl⟩ := s.prof.cover x
  have l := s.off_three w q
  have e := s.live_wing v l w m p
  exact Or.inr (congrArg s.g (Classical.byContradiction (fun a => u ⟨t,l,w,e,a⟩)))

theorem later_other (v : r=7) (li : 3≤i) (a : i<j) (w : j<s.K)
    (p : Wing (s.digitAt i)) (q : Wing (s.digitAt j)) (b : s.digitAt i≠s.digitAt j) :
    s.Other j (s.digitAt j) := by
  have t := s.triad v
  have h := s.outside_three li (Nat.lt_trans a w)
  have g := s.outside_three (by omega) w
  have m1 : Middle 1 := Or.inl rfl
  have m2 : Middle 2 := Or.inr rfl
  apply Classical.byContradiction
  intro n
  rcases p with e|e <;> rcases q with f|f
  · exact b (e.trans f.symm)
  · rw [f] at n
    exact t.single_c s.world h g (s.distinct a w) (s.rare a w)
      (s.wing_live li (Nat.lt_trans a w) m1 e) (s.wing_live (by omega) w m2 f)
      (s.single_if v m2 n) (s.prices v).1
  · rw [f] at n
    exact t.single_b s.world h g (s.distinct a w) (s.rare a w)
      (s.wing_live li (Nat.lt_trans a w) m2 e) (s.wing_live (by omega) w m1 f)
      (s.single_if v m1 n) (s.prices v).2
  exact b (e.trans f.symm)

theorem other_code (v : r=7) (li : 3≤i) (a : i<j) (w : j<s.K)
    {p q : Nat} (p1 : Wing p) (p2 : Wing q) (u : s.digitAt i=p) (t : s.digitAt j=q) (b : p≠q) :
    s.Other j q := by
  subst p;subst q
  exact s.later_other v li a w p1 p2 b

theorem three_sides (v : r=7) :
    ∃ i j, (3≤i ∧ i<s.K ∧ s.digitAt i=3) ∧ (3≤j ∧ j<s.K ∧ s.digitAt j=5) ∧
      (s.Other i 3 ∨ s.Other j 5) := by
  have a : Wing 3 := Or.inl rfl
  have b : Wing 5 := Or.inr rfl
  obtain ⟨i,l,u,p⟩ := s.exists_code v a
  obtain ⟨j,k,w,q⟩ := s.exists_code v b
  refine ⟨i,j,⟨l,u,p⟩,⟨k,w,q⟩,?_⟩
  by_cases e : i<j
  · exact Or.inr (s.other_code v l e w a b p q (by decide))
  have d : i≠j := fun h => by subst i;omega
  exact Or.inl (s.other_code v k (by omega) u b a q p (by decide))

#print axioms Insertion.Rows.Scene.three_sides
end Scene
end
end Insertion.Rows
