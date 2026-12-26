import NOTT.Peel
set_option backward.isDefEq.respectTransparency false
/- The three positions of the isolated point give the three extensions
   of a block with exactly one strict relation. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

structure Triple (R : α → α → Prop) (a b c : α) : Prop where
  ab : a≠b
  ac : a≠c
  bc : b≠c
  cover : ∀ x, x=a ∨ x=b ∨ x=c
  rel : ∀ x y, R x y ↔ x=a ∧ y=c

def put (a b : α) (i j k : Int) (x : α) :=
  if x=a then i else if x=b then j else k

def three (a b : α) := [put a b 0 1 2, put a b 1 0 2, put a b 0 2 1]

namespace Triple
variable (h : Triple R a b c)
include h

theorem size (w : Roster A) : A.length=3 := by
  have q : [a,b,c].Nodup := by simp [h.ab,h.ac,h.bc]
  exact sizes w.unique q (fun i => by simp [w.covers i,h.cover i])

theorem slots {f : α → Int} : Listing R 3 f ↔
    (f a=0 ∧ f b=1 ∧ f c=2) ∨ (f a=1 ∧ f b=0 ∧ f c=2) ∨
    (f a=0 ∧ f b=2 ∧ f c=1) := by
  constructor
  · intro u
    have p := u.bound a
    have q := u.bound b
    have r := u.bound c
    have j := u.respects ((h.rel a c).mpr ⟨rfl,rfl⟩)
    have y : f a≠f b := fun e => h.ab (u.unique e)
    have z : f b≠f c := fun e => h.bc (u.unique e)
    omega
  intro z
  refine ⟨by decide,?_,?_,?_,?_⟩
  · intro i
    rcases h.cover i with rfl|rfl|rfl <;> omega
  · intro i j e
    rcases h.cover i with u|u|u <;> rcases h.cover j with v|v|v <;>
      rw [u,v] at e ⊢ <;> first | rfl | omega
  · intro k u v
    have e : f a=k ∨ f b=k ∨ f c=k := by omega
    rcases e with e|e|e
    · exact ⟨a,e⟩
    · exact ⟨b,e⟩
    exact ⟨c,e⟩
  intro i j e
  obtain ⟨rfl,rfl⟩ := (h.rel i j).mp e
  omega

theorem match_put (f : α → Int) (i j k : Int) :
    f=put a b i j k ↔ f a=i ∧ f b=j ∧ f c=k := by
  constructor
  · rintro rfl
    simp [put,Ne.symm h.ab,Ne.symm h.ac,Ne.symm h.bc]
  rintro ⟨p,q,r⟩
  funext z
  rcases h.cover z with t|t|t <;>
    simp [t,put,Ne.symm h.ab,Ne.symm h.ac,Ne.symm h.bc,p,q,r]

theorem extensions : Enumerates R 3 (three a b) := by
  constructor
  · simp only [three,List.nodup_cons,List.mem_cons,List.not_mem_nil,or_false,
      List.nodup_nil,and_true,not_or,not_false_eq_true]
    refine ⟨⟨fun e => ?_,fun e => ?_⟩,fun e => ?_⟩
    · have t := congrFun e a
      simp [put] at t
    · have t := congrFun e b
      simp [put,Ne.symm h.ab] at t
    have t := congrFun e a
    simp [put] at t
  intro f
  simp only [three,List.mem_cons,List.not_mem_nil,or_false,h.match_put,h.slots]
end Triple
#print axioms Insertion.Thirds.Triple.extensions
end
end Insertion.Thirds
