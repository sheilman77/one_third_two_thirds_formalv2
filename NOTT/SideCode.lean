import NOTT.TriadMax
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

def wing (k : Nat) := 1 ||| 2^k
def Middle (k : Nat) := k=1 ∨ k=2
def Wing (z : Nat) := z=3 ∨ z=5

theorem wing_bit : (wing k).testBit i=true ↔ i=0 ∨ i=k := by
  rw [wing,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_one_eq_true_iff_self_eq_zero,
    Nat.testBit_two_pow,decide_eq_true_eq]
  omega

theorem middle_cases (u : Wing z) : ∃ k, Middle k ∧ z=wing k := by
  rcases u with rfl|rfl
  · exact ⟨1,Or.inl rfl,rfl⟩
  exact ⟨2,Or.inr rfl,rfl⟩

namespace Scene
variable (s : Scene d r)
abbrev digitAt (i : Nat) := digit s.R s.g i
abbrev outside3 := skip3 (s.g 0) (s.g 1) (s.g 2)
abbrev onPair (k : Nat) := skip2 (s.g 0) (s.g k)

theorem small_three (g : s.digitAt j<8) :
    ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1 ∨ x=s.g 2 := by
  intro x v
  obtain ⟨i,b,rfl⟩ := s.prof.cover x
  have a : i<3 := small_index g ((pred_actual s.prof b).mpr v)
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;> simp

theorem wing_pred (e : s.digitAt j=wing k) :
    ∀ x, s.R x (s.g j) ↔ x=s.g 0 ∨ x=s.g k := by
  intro x
  constructor
  · intro g
    obtain ⟨i,b,rfl⟩ := s.prof.cover x
    have z : (s.digitAt j).testBit i=true := (pred_actual s.prof b).mpr g
    rw [e,wing_bit] at z
    rcases z with rfl|rfl <;> simp
  have h : ∀ i, i=0 ∨ i=k → s.R (s.g i) (s.g j) :=
    fun i l => (digit_bit.mp (show (s.digitAt j).testBit i=true by rw [e,wing_bit];exact l)).2
  rintro (rfl|rfl)
  · exact h _ (Or.inl rfl)
  exact h _ (Or.inr rfl)

theorem wing_live (l : 3≤j) (w : j<s.K) (m : Middle k) (e : s.digitAt j=wing k) :
    Available s.R (s.onPair k) (s.g j) := by
  refine ⟨⟨(s.outside_three l w).1.1,Ne.symm (s.distinct (by unfold Middle at m;omega) w)⟩,?_⟩
  intro x a b
  exact ((s.wing_pred e x).mp b).elim a.1.2 a.2

theorem live_wing (v : r=7) (l : 3≤j) (w : j<s.K) (m : Middle k)
    (a : Available s.R (s.onPair k) (s.g j)) : s.digitAt j=wing k := by
  have q := s.plenty
  have f : ∀ z, s.R z (s.g j) → z=s.g 0 ∨ z=s.g k :=
    fun z t => or_iff_not_imp_left.mpr (fun h =>
      Classical.byContradiction (fun e => a.2 z ⟨⟨trivial,h⟩,e⟩ t))
  have z : s.R (s.g k) (s.g j) := by
    rcases s.root_two v l w with t|t
    · rw [←(f _ t).resolve_left (Ne.symm (s.distinct (by decide : 0<1) (by omega)))]
      exact t
    rw [←(f _ t).resolve_left (Ne.symm (s.distinct (by decide : 0<2) (by omega)))]
    exact t
  apply Tree.ext
  intro i
  rw [digit_bit,wing_bit]
  unfold Middle at m
  constructor
  · intro h
    rcases f _ h.2 with t|t
    · exact Or.inl (Tree.inject s.prof (by change i<s.K;omega) (by change 0<s.K;omega) t)
    exact Or.inr (Tree.inject s.prof (by change i<s.K;omega) (by change k<s.K;omega) t)
  rintro (rfl|rfl)
  · exact ⟨by omega,s.root_one v l w⟩
  exact ⟨by omega,z⟩

theorem wing_time (v : r=7) (e : Wing (s.digitAt i)) : 100000*s.last i≤333922*s.N := by
  rcases e with u|u
  · have p := s.max_left (i:=i) v (fun x => (s.wing_pred (k:=1) u x).mp)
    have := s.positive
    omega
  exact s.max_right (i:=i) v (fun x => (s.wing_pred (k:=2) u x).mp)

#print axioms Insertion.Rows.Scene.live_wing
#print axioms Insertion.Rows.Scene.wing_time
end Scene
end
end Insertion.Rows
