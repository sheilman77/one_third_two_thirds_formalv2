import NOTT.PrefixSplit
import NOTT.LabelWord
set_option backward.isDefEq.respectTransparency false

/- Counts on a residual order. Two specified legal choices have disjoint
   contributions, exhausting all completions if they are the only choices. -/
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


def full (_ : α) := True
def skip (a : α) := drop full a
def skip2 (a b : α) := drop (skip a) b
def skip3 (a b c : α) := drop (skip2 a b) c
def MinPt (R : α → α → Prop) (a : α) := ∀ t, ¬R t a

theorem avail (v : MinPt R a) (h : U a) : Available R U a := ⟨h,fun t _ => v t⟩
theorem above (d : Below (rev R) U) (h : Available R U a) :
    Below (rev R) (drop U a) := below_drop d h
theorem everything : Below (rev R) full := fun _ _ _ _ => trivial

variable (w : World R A K L)
include w

theorem options (d : Below (rev R) U) (a1 : Available R U a)
    (b1 : Available R U b) (n : a≠b) :
    let F := remaining R A K L
    F (drop U a) + F (drop U b) ≤ F U ∧
    ((∀ t, Available R U t → t=a ∨ t=b) → F U = F (drop U a) + F (drop U b)) := by
  let F := remaining R A K L
  let p := fun x => if x=a then F (drop U a) else 0
  let q := fun x => if x=b then F (drop U b) else 0
  have eq : F (drop U a) + F (drop U b) = tally A (fun x => p x + q x) := by
    rw [plus]
    unfold p q
    rw [pick w.roster.unique,if_pos (w.roster.covers _),pick w.roster.unique,
        if_pos (w.roster.covers _)]
  have s : tally A (part F (rev R) U) = F U := w.dual_world.counter.last d ⟨a,a1.1⟩
  have t : ∀ x, Available R U x → x=a ∨ x=b → p x + q x = part F (rev R) U x := by
    intro x v e
    rw [active (show Peak (rev R) U x from v)]
    rcases e with rfl|rfl <;> simp [p,q,n,Ne.symm n]
  change _ ≤ F U ∧ (_ → F U = _)
  rw [eq,←s]
  constructor
  · apply Finite.mono
    intro x _
    by_cases h : x=a ∨ x=b
    · rw [t x (by rcases h with rfl|rfl <;> assumption) h];exact Int.le_refl _
    have v : 0 ≤ part F (rev R) U x := w.dual_world.counter.nn d x
    simpa [p,q,(not_or.mp h).1,(not_or.mp h).2] using v
  intro f
  symm
  apply equal
  intro x _
  by_cases h : Available R U x
  · exact t x h (f x h)
  have u : x≠a := fun e => h (e.symm ▸ a1)
  have v : x≠b := fun e => h (e.symm ▸ b1)
  have z : ¬Peak (rev R) U x := h
  simp [p,q,u,v,Ideals.part,z]

theorem before_cap (d : Below (rev R) U) (ha : U a) (hb : ¬U b)
    (v : rare L a b) : 10000*remaining R A K L U ≤ 3337*↑L.length := by
  let H := rest U
  have e : Below R H := fun i j h r s => h (d j i s r)
  have dh : rest H=U := by funext i;simp [H,rest]
  obtain ⟨f,l⟩ := exists_word w.strict w.roster e
  have t := w.specified e l
  rw [dh] at t
  have bound : remaining R A K L U ≤ (Law.ofPair L a b).P := by
    rw [←t,Law.P,Law.tail,Law.ofPair,mapped]
    apply Finite.mono
    intro g k
    by_cases u : snip H g=f
    · have p := at_front l ((w.lists.exactList _).mp k) u
      have r := (p b).mp hb
      have s : ¬ g a < ↑(card A H) := fun z => (p a).mpr z ha
      rw [if_pos u,V]
      split <;> omega
    rw [if_neg u];split <;> omega
  unfold rare at v
  omega

#print axioms Insertion.Opening.options
#print axioms Insertion.Opening.before_cap
end
end Insertion.Opening
