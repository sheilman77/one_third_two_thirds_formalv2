import NOTT.ChoiceBound
set_option backward.isDefEq.respectTransparency false
/- The three beginnings, their sharp count bounds, and exclusion of a
   sole successor of the second minimum in the single-child case. -/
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


structure Triad (R : α → α → Prop) (a b c : α) : Prop where
  ab : a≠b
  ac : a≠c
  bc : b≠c
  left : MinPt R a
  right : MinPt R b
  every : ∀ x, MinPt R x → x=a ∨ x=b
  child : Sole R a c
  only : ∀ x, Sole R a x → x=c

structure Three (N x t s : Int) : Prop where
  total : N=x+t+s
  first : 10000*x ≤ 3337*N
  middle : 10000*t ≤ 3337*N
  last : 10000*s ≤ 3337*N

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h

theorem after_a (x : α) (v : Available R (skip a) x) : x=b ∨ x=c := by
  by_cases u : R a x
  · right
    apply h.only
    intro t
    exact ⟨fun p => Classical.byContradiction (fun n => v.2 t ⟨trivial,n⟩ p),
      fun e => e.symm ▸ u⟩
  have m : MinPt R x := by
    intro y t
    by_cases e : y=a
    · subst y;exact u t
    exact v.2 y ⟨trivial,e⟩ t
  exact Or.inl ((h.every x m).resolve_left v.1.2)

theorem da : Below (rev R) (skip a) := above everything (avail h.left trivial)
theorem db : Below (rev R) (skip b) := above everything (avail h.right trivial)
theorem dab : Below (rev R) (skip2 a b) := above h.da (avail h.right ⟨trivial,Ne.symm h.ab⟩)
theorem dac (o : Strict R) : Below (rev R) (skip2 a c) :=
  above h.da (alone_available h.child o)

include w
theorem trio (r : rare L a b) (q : rare L b c) :
    Three (↑L.length) (remaining R A K L (skip b)) (remaining R A K L (skip2 a b))
      (remaining R A K L (skip2 a c)) := by
  have m := (options w everything (avail h.left trivial) (avail h.right trivial) h.ab).2
    (fun x u => h.every x (fun t => u.2 t trivial))
  have v := (options w h.da (avail h.right ⟨trivial,Ne.symm h.ab⟩)
    (alone_available h.child w.strict) h.bc).2 h.after_a
  have t : remaining R A K L (skip2 a b) ≤ remaining R A K L (skip b) := by
    have u := w.dual_world.counter.budget h.db
    let F := remaining R A K L
    have k : tally A (fun i => if i=a then F (skip2 a b) else 0)
        ≤ tally A (Ideals.part F (rev R) (skip b)) := by
      apply Finite.mono
      intro i _
      by_cases e : i=a
      · subst i
        rw [if_pos rfl,active (show Peak (rev R) (skip b) a from avail h.left ⟨trivial,h.ab⟩)]
        unfold skip2 skip
        rw [commute]
        exact Int.le_refl _
      rw [if_neg e];exact w.dual_world.counter.nn h.db i
    rw [pick w.roster.unique,if_pos (w.roster.covers _)] at k
    exact Int.le_trans k u
  have x := before_cap w h.db ⟨trivial,h.ab⟩ (fun s => s.2 rfl) r
  have y := before_cap w (h.dac w.strict) ⟨⟨trivial,Ne.symm h.ab⟩,h.bc⟩
    (fun s => s.2 rfl) q
  change remaining R A K L (fun _ => True) =
    remaining R A K L (skip a)+remaining R A K L (skip b) at m
  rw [w.initial] at m
  change remaining R A K L (skip a)=
    remaining R A K L (skip2 a b)+remaining R A K L (skip2 a c) at v
  exact ⟨by omega,x,by omega,y⟩
end Triad

theorem ban (w : World R A K L) (p : Profile R K L g)
    (h : Triad R a (g 1) c) (r : rare L a (g 1)) (q : rare L (g 1) c) (x : α) :
    ¬Sole R (g 1) x := by
  intro t
  have n : a≠x := by
    intro e
    exact h.left (g 1) (e.symm ▸ (t (g 1)).mpr rfl)
  have v := alone_available t w.strict
  have l := fifty w p h.db v t
  have e := (options w h.db (avail h.left ⟨trivial,h.ab⟩) v n).1
  rw [show drop (skip (g 1)) a=skip2 a (g 1) from commute _ _ _] at e
  obtain ⟨sum,u,b,d⟩ := h.trio w r q
  have z := p.hyp.size
  omega

#print axioms Insertion.Opening.ban
end
end Insertion.Opening
