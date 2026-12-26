import NOTT.Alternatives
import NOTT.TwinAlgebra
import NOTT.Erasure
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Opening
open Rank Rank.One Ideals Classical Finite
open Ranked (rev)
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}
variable {U H : α → Prop} {a b c : α}

variable {d : α}
open Cuts (race)

structure Duo (R : α → α → Prop) (a b c d : α) : Prop where
  ab : a≠b
  ac : a≠c
  ad : a≠d
  bc : b≠c
  bd : b≠d
  cd : c≠d
  left : MinPt R a
  right : MinPt R b
  every : ∀ t, MinPt R t → t=a ∨ t=b
  child : Sole R a c
  other : Sole R a d
  only : ∀ t, Sole R a t → t=c ∨ t=d

theorem three_sum (w : World R A K L) (e : Below (rev R) U)
    (p : Available R U b) (q : Available R U c) (r : Available R U d)
    (l : b≠c) (m : b≠d) (n : c≠d) (f : ∀ i, Available R U i → i=b ∨ i=c ∨ i=d) :
    let E := remaining R A K L
    E U=E (drop U b)+E (drop U c)+E (drop U d) := by
  let E := remaining R A K L
  have j : ∀ x m, m=tally A (fun i => if i=x then m else 0) := by
    intro x m;rw [pick w.roster.unique,if_pos (w.roster.covers x)]
  have v : E U=tally A (Ideals.part E (rev R) U) := (w.dual_world.counter.last e ⟨_,p.1⟩).symm
  change E U=E (drop U b)+E (drop U c)+E (drop U d)
  rw [v,j b (E (drop U b)),j c (E (drop U c)),j d (E (drop U d)),←plus,←plus]
  apply equal
  intro i _
  by_cases h : Available R U i
  · rw [active (show Peak (rev R) U i from h)]
    rcases f i h with k|k|k
    · subst i;simp [l,m]
    · subst i;simp [Ne.symm l,n]
    subst i;simp [Ne.symm m,Ne.symm n]
  have ib : i≠b := fun k => h (k.symm ▸ p)
  have ic : i≠c := fun k => h (k.symm ▸ q)
  have id : i≠d := fun k => h (k.symm ▸ r)
  simp [Ideals.part,show ¬Peak (rev R) U i from h,ib,ic,id]

theorem race_rare (w : World R A K L) (q : rare L y x) :
    10000*race R A K L x y full≤3337*↑L.length := by
  rw [Cuts.race_full w]
  exact Cuts.precede_rare q

theorem flip_skip (a b : α) : drop (skip b) a=skip2 a b := commute full b a

namespace Duo
variable (h : Duo R a b c d) (w : World R A K L)
include h

theorem ab1 : Available R (skip a) b := avail h.right ⟨trivial,Ne.symm h.ab⟩
theorem ba1 : Available R (skip b) a := avail h.left ⟨trivial,h.ab⟩
theorem ac1 (o : Strict R) : Available R (skip a) c := alone_available h.child o
theorem ad1 (o : Strict R) : Available R (skip a) d := alone_available h.other o
theorem abc (o : Strict R) : Available R (skip2 a b) c :=
  retain (R:=rev R) (h.ac1 o) (Ne.symm h.bc)
theorem abd (o : Strict R) : Available R (skip2 a b) d :=
  retain (R:=rev R) (h.ad1 o) (Ne.symm h.bd)
theorem adb : Available R (skip2 a d) b := retain (R:=rev R) h.ab1 h.bd
theorem adc (o : Strict R) : Available R (skip2 a d) c := retain (R:=rev R) (h.ac1 o) h.cd

theorem da : Below (rev R) (skip a) := above everything (avail h.left trivial)
theorem db : Below (rev R) (skip b) := above everything (avail h.right trivial)
theorem dab : Below (rev R) (skip2 a b) := above h.da h.ab1
theorem dad (o : Strict R) : Below (rev R) (skip2 a d) := above h.da (h.ad1 o)

theorem minima (x : α) (t : Available R full x) : x=a ∨ x=b :=
  h.every x (fun i => t.2 i trivial)

theorem after_first (x : α) (t : Available R (skip a) x) : x=b ∨ x=c ∨ x=d := by
  by_cases l : R a x
  · exact Or.inr (h.only _ (fun i => ⟨fun p => Classical.byContradiction
      (fun n => t.2 i ⟨trivial,n⟩ p),fun r => r.symm ▸ l⟩))
  refine Or.inl ((h.every x ?_).resolve_left t.1.2)
  intro i u
  by_cases j : i=a
  · exact l (j ▸ u)
  exact t.2 i ⟨trivial,j⟩ u

include w

theorem total :
    (↑L.length:Int)=remaining R A K L (skip a)+remaining R A K L (skip b) :=
  w.initial.symm.trans ((options w everything (avail h.left trivial) (avail h.right trivial)
      h.ab).2 h.minima)

theorem triple : remaining R A K L (skip a)=remaining R A K L (skip2 a b)+
    remaining R A K L (skip2 a c)+remaining R A K L (skip2 a d) :=
  three_sum w h.da h.ab1 (h.ac1 w.strict) (h.ad1 w.strict) h.bc h.bd h.cd h.after_first

theorem switch : remaining R A K L (skip2 a b)≤remaining R A K L (skip b) := by
  rw [←flip_skip]
  have v := w.dual_world.counter.budget h.db
  have t := pick w.roster.unique a (remaining R A K L (drop (skip b) a))
  rw [if_pos (w.roster.covers a)] at t
  rw [←t]
  apply Int.le_trans _ v
  apply Finite.mono
  intro i _
  by_cases q : i=a
  · subst i;rw [if_pos rfl,active (show Peak (rev R) (skip b) a from h.ba1)]
    exact Int.le_refl _
  rw [if_neg q]
  exact w.dual_world.counter.nn h.db i
#print axioms Insertion.Opening.Duo.triple
end Duo
end
end Insertion.Opening
