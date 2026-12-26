import NOTT.IdealScale
import NOTT.PrefixFiber

/- Gluing any extension of the initial ideal to the observed suffix
   gives exactly one full extension, and every completion arises so. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Prefix
variable {f g : α → Int} {i : Nat}

theorem below_cut (d : Listing R (↑K) f) (i : Nat) : Below R (Prefix.cut f i) := by
  intro x y u r
  exact Int.le_trans (Int.le_of_lt (d.respects r)) u

theorem cut_card (w : Roster A) (d : Listing R (↑K) f) (v : i<K) :
    card A (Prefix.cut f i) = i+1 := by
  induction i with
  | zero =>
    obtain ⟨x,e⟩ := d.full 0 (by decide) (by omega)
    have q : drop (Prefix.cut f 0) x=(fun _ => False) := by
      funext y;apply propext
      refine ⟨?_,False.elim⟩
      rintro ⟨h,n⟩
      have t := d.bound y
      unfold Prefix.cut at h
      exact n (d.unique (by omega))
    have g := card_drop w (show Prefix.cut f 0 x by unfold Prefix.cut;omega)
    rw [q] at g
    have t := card_eq A (fun _ => False)
    simp only [if_false,Finite.zero] at t
    omega
  | succ i ih =>
    obtain ⟨x,e⟩ := d.full (↑(i+1)) (by omega) (by omega)
    have q : drop (Prefix.cut f (i+1)) x=Prefix.cut f i := by
      funext y;apply propext
      constructor
      · rintro ⟨h,n⟩
        have t : f y ≠ f x := fun b => n (d.unique b)
        unfold Prefix.cut at h ⊢;omega
      · intro h
        unfold Prefix.cut at h
        exact ⟨by unfold Prefix.cut;omega,by intro b;subst y;omega⟩
    have g := card_drop w (show Prefix.cut f (i+1) x by unfold Prefix.cut;omega)
    rw [q,ih (by omega)] at g
    exact g.symm

theorem as_word (w : Roster A) (d : Listing R (↑K) f) (v : i<K) :
    Word R A (Prefix.cut f i) (snip (Prefix.cut f i) f) := by
  have c := cut_card w d v
  constructor
  · intro x h;rw [snip,if_neg h]
  · intro x h
    rw [snip,if_pos h,c]
    unfold Prefix.cut at h
    have := d.bound x;omega
  · intro x y hx hy e
    rw [snip,snip,if_pos hx,if_pos hy] at e
    exact d.unique e
  · intro k u b
    obtain ⟨x,t⟩ := d.full k u (by omega)
    have h : Prefix.cut f i x := by unfold Prefix.cut;omega
    exact ⟨x,h,by rw [snip,if_pos h,t]⟩
  · intro x y hx hy e
    rw [snip,snip,if_pos hx,if_pos hy]
    exact d.respects e

def splice (f : α → Int) (i : Nat) (g : α → Int) (x : α) :=
  if f x ≤ ↑i then g x else f x

theorem glued (w : Roster A) (d : Listing R (↑K) f) (v : i<K) (e : Word R A (Prefix.cut f i) g) :
    Listing R (↑K) (splice f i g) ∧ suffix i (splice f i g)=suffix i f := by
  have t := cut_card w d v
  have l : ∀ x, f x ≤ ↑i → 0 ≤ g x ∧ g x ≤ ↑i := fun x u => by
    have := e.inRange x u;omega
  have s : ∀ x, f x ≤ ↑i → splice f i g x=g x := fun x u => if_pos u
  have b : ∀ x, ¬f x ≤ ↑i → splice f i g x=f x := fun x u => if_neg u
  refine ⟨⟨d.size,?_,?_,?_,?_⟩,?_⟩
  · intro x
    by_cases u : f x ≤ ↑i
    · rw [s x u];have := l x u;omega
    rw [b x u];exact d.bound _
  · intro x y p
    by_cases u : f x ≤ ↑i <;> by_cases r : f y ≤ ↑i
    · rw [s x u,s y r] at p;exact e.inject x y u r p
    · rw [s x u,b y r] at p;have := l x u;omega
    · rw [b x u,s y r] at p;have := l y r;omega
    · rw [b x u,b y r] at p;exact d.unique p
  · intro k z h
    by_cases q : k ≤ ↑i
    · obtain ⟨x,u,p⟩ := e.onto k z (by omega)
      exact ⟨x,by rw [s x u,p]⟩
    obtain ⟨x,p⟩ := d.full k z h
    exact ⟨x,by rw [b x (by omega),p]⟩
  · intro x y p
    have q := d.respects p
    by_cases r : f y ≤ ↑i
    · have u : f x ≤ ↑i := by omega
      rw [s x u,s y r];exact e.order _ _ u r p
    rw [b y r]
    by_cases u : f x ≤ ↑i
    · rw [s x u];have := l x u;omega
    rw [b x u];exact q
  · funext x;unfold suffix
    by_cases u : f x ≤ ↑i
    · rw [s x u];have := l x u;omega
    rw [b x u]

theorem last_splice (w : Roster A) (d : Listing R (↑K) f) (v : i<K) (g : α → Int) (x : α) :
    Prefix.last x (splice f i g) i = finish A (Prefix.cut f i) g x := by
  unfold Prefix.last finish splice
  rw [cut_card w d v]
  by_cases q : f x ≤ ↑i
  · rw [if_pos q]
    have h : Prefix.cut f i x := q
    simp [h,Int.natCast_succ]
  · rw [if_neg q,if_neg (by omega)]
    exact (if_neg (fun r => q r.1)).symm

#print axioms Insertion.Ideals.glued
end Insertion.Ideals
