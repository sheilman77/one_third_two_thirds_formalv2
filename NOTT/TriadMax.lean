import NOTT.SideOrder
import NOTT.FourMax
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

theorem triad (v : r=7) : Triad s.R (s.g 0) (s.g 1) (s.g 2) :=
  Tree.triad s.prof (by have := s.many;omega) (s.valid_seven v).2

theorem root_one (v : r=7) (l : 3≤i) (w : i<s.K) : s.R (s.g 0) (s.g i) :=
  Tree.base s.prof s.world (s.valid_seven v).2 l w

theorem root_two (v : r=7) (l : 3≤i) (w : i<s.K) :
    s.R (s.g 1) (s.g i) ∨ s.R (s.g 2) (s.g i) :=
  Tree.middle s.prof (s.valid_seven v).2 l w

theorem outside_three (l : 3≤i) (w : i<s.K) :
    skip3 (s.g 0) (s.g 1) (s.g 2) (s.g i) :=
  ⟨⟨⟨trivial,Ne.symm (s.distinct (by omega) w)⟩,Ne.symm (s.distinct (by omega) w)⟩,
    Ne.symm (s.distinct (by omega) w)⟩

theorem off_three (_w : i<s.K) (h : skip3 (s.g 0) (s.g 1) (s.g 2) (s.g i)) : 3≤i := by
  have j : i≠0 := fun e => h.1.1.2 (congrArg _ e)
  have k : i≠1 := fun e => h.1.2 (congrArg _ e)
  have l : i≠2 := fun e => h.2 (congrArg _ e)
  omega

theorem max_three (v : r=7) (q : ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 1 ∨ x=s.g 2) :
    100000*s.last i≤400938*s.N := by
  have t : s.last i≤s.H 0+s.H 1+s.H 2-3*s.N := by
    rw [s.as_bottom]
    have g : s.H 0+s.H 1+s.H 2-3*s.N=tally s.L (fun f => f (s.g 0)+f (s.g 1)+f (s.g 2)) := by
      rw [plus,plus];unfold Scene.H mean;omega
    rw [g]
    apply Finite.mono
    intro f h
    have a := (s.world.lists.exactList _).mp h
    have p := s.triad v
    have ab : f (s.g 0)≠f (s.g 1) := fun z => p.ab (a.unique z)
    have ac : f (s.g 0)≠f (s.g 2) := fun z => p.ac (a.unique z)
    have bc : f (s.g 1)≠f (s.g 2) := fun z => p.bc (a.unique z)
    have := a.bound (s.g 0)
    have := a.bound (s.g 1)
    have := a.bound (s.g 2)
    rcases (s.lower i h).hit with e|⟨x,k,e⟩
    · omega
    rcases q x k with rfl|rfl|rfl <;> omega
  have a := (s.three v).one
  have e := (s.three v).means.2.2
  omega

theorem max_left (v : r=7) (q : ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 1) :
    100000*s.last i≤267016*s.N := by
  have t := s.at_most_pair q
  have e := (s.three v).one
  have a := (s.three v).means.1
  omega

theorem max_right (v : r=7) (q : ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 2) :
    100000*s.last i≤333922*s.N := by
  have t : s.last i≤s.H 2 := by
    rw [s.as_bottom]
    have g : s.H 2=tally s.L (fun f => f (s.g 2)+1) := by
      rw [plus,const,Int.mul_one];rfl
    rw [g];apply Finite.mono;intro f h
    have a := (s.world.lists.exactList _).mp h
    have b := a.respects (((s.triad v).child _).mpr rfl)
    have := a.bound (s.g 2)
    rcases (s.lower i h).hit with e|⟨x,k,e⟩
    · omega
    rcases q x k with rfl|rfl <;> omega
  have a := (s.three v).means.2.1
  omega

#print axioms Insertion.Rows.Scene.max_three
#print axioms Insertion.Rows.Scene.max_right
end Scene
end
end Insertion.Rows
