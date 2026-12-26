import NOTT.PrefixSplit

/- Computing the numerator of lambda for a specified named listing.
   Ranks here start at zero, so rank |H| is the next position. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Ranked
variable {g : Nat → α} {i : Nat} {D : α → Prop}

variable {e f u : α → Int}

def nextNamed (A : List α) (D H : α → Prop) (f : α → Int) :=
  ∃ t, D t ∧ f t=↑(card A H)

noncomputable def nextCost (A : List α) (D H : α → Prop) (f : α → Int) (t : α) : Int :=
  if D t ∧ f t=↑(card A H) then 1 else 0

noncomputable def quit (A : List α) (D H : α → Prop) (f : α → Int) : Int :=
  if nextNamed A D H f then 0 else 1

theorem nextCost_sum (w : Roster A) (D H : α → Prop) (d : Listing R (↑K) f) :
    quit A D H f=1-tally A (nextCost A D H f) := by
  by_cases e : nextNamed A D H f
  · rw [quit,if_pos e]
    obtain ⟨x,q,t⟩ := e
    have v : nextCost A D H f=mark x := by
      funext y
      by_cases z : y=x
      · subst y;simp [nextCost,mark,q,t]
      have p : ¬(D y ∧ f y=↑(card A H)) := fun h => z (d.unique (h.2.trans t.symm))
      rw [nextCost,if_neg p,mark,if_neg z]
    rw [v,marked w];omega
  rw [quit,if_neg e]
  have t : tally A (nextCost A D H f)=0 := by
    apply Eq.trans _ (zero A)
    apply equal;intro x _
    exact if_neg (fun q => e ⟨x,q⟩)
  rw [t];omega

theorem at_next (s : A.length=K) (v : Word R A H e) (D : α → Prop)
    (u : α → Int) (t : α) :
    nextCost A D H (join K H e u) t = if D t then finish A (rest H) u t else 0 := by
  unfold nextCost
  by_cases q : D t
  · rw [if_pos q]
    by_cases x : H t
    · have r := (v.inRange _ x).2
      rw [join,if_pos x,if_neg (by omega),finish,if_neg (fun h => h.1 x)]
    have z := rest_card (H:=H) s
    rw [join,if_neg x,finish]
    have b : rest H t := x
    simp only [b,q,true_and];split <;> split <;> omega
  rw [if_neg (fun e => q e.1),if_neg q]

namespace World
variable (w : World R A K L)
include w

theorem next_sum (d : Below R H) (v : Word R A H e) (D : α → Prop) (t : α) :
    tally (pages (rev R) A (dual K L) (rest H))
      (fun u => nextCost A D H (join K H e u) t) = named R A K L D (rest H) t := by
  by_cases q : D t
  · rw [named,if_pos q]
    apply Eq.trans _ (w.dual_world.count_last (rest_below d) t)
    apply equal;intro u _
    rw [at_next w.size v,if_pos q]
  rw [named,if_neg q]
  apply Eq.trans _ (zero (pages (rev R) A (dual K L) (rest H)))
  apply equal;intro u _
  rw [at_next w.size v,if_neg q]

theorem specified_quit (d : Below R H) (v : Word R A H e) (D : α → Prop) :
    tally L (fun f => if snip H f=e then quit A D H f else 0) =
      exterior R A K L D (rest H) := by
  obtain ⟨q,t⟩ := w.starts d v
  rw [Finite.slice (snip H) e (quit A D H) w.lists.unique q t,mapped]
  have b := w.dual_world.book (rest_below d)
  let B := pages (rev R) A (dual K L) (rest H)
  have r : tally B (fun u => quit A D H (join K H e u)) =
      tally B (fun u => 1-tally A (nextCost A D H (join K H e u))) := by
    apply equal;intro u hu
    exact nextCost_sum w.roster D H (joined w.size d v ((b.lists _).mp hu)).1
  rw [r,minus,const,Int.mul_one,
      swap B A (fun u => nextCost A D H (join K H e u)),exterior]
  congr 1
  exact equal (fun x _ => w.next_sum d v D x)

/-- A specified set H is the entire initial run of named labels. -/
def run (A : List α) (D H : α → Prop) (f : α → Int) :=
  (∀ x, H x ↔ f x < ↑(card A H)) ∧ ¬nextNamed A D H f

theorem run_count (d : Below R H) (D : α → Prop) :
    tally L (fun f => if run A D H f then 1 else 0) =
      number R A L H*exterior R A K L D (rest H) := by
  let B := pages R A L H
  let r := fun e f => if snip H f=e then quit A D H f else 0
  have b : tally B (fun e => tally L (r e)) = number R A L H*exterior R A K L D (rest H) := by
    apply Eq.trans _ (const B (exterior R A K L D (rest H)))
    apply equal;intro e he
    exact w.specified_quit d (((w.book d).lists _).mp he) D
  rw [←b,swap B L r]
  apply equal;intro f hf
  have m : (fun e => r e f)=(fun e => if e=snip H f then quit A D H f else 0) := by
    funext e;unfold r
    by_cases t : e=snip H f
    · simp [t]
    simp [t,Ne.symm t]
  have v := (w.lists.exactList _).mp hf
  have j : snip H f ∈ B ↔ ∀ x, H x ↔ f x < ↑(card A H) :=
    ⟨fun t => at_front (((w.book d).lists _).mp t) v rfl,
      fun q => ((w.book d).lists _).mpr (restriction w.size v q)⟩
  rw [m,pick (w.book d).unique]
  unfold run quit
  by_cases p : snip H f ∈ B
  · simp [j.mp p]
    exact fun hn => (hn p).elim
  rw [if_neg (fun t => p (j.mpr t.1)),if_neg p]

#print axioms Insertion.Ideals.World.specified_quit
#print axioms Insertion.Ideals.World.run_count
end World
end Insertion.Ideals
