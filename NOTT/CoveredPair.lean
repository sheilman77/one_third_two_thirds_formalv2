import NOTT.RaceExcess
import NOTT.DuoRanks
set_option backward.isDefEq.respectTransparency false

/- Mode 5. All remaining points require one of the children. -/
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

def skip4 (a b c d : α) := drop (skip3 a b c) d
def Covered (R : α → α → Prop) (a b c d : α) :=
  ∀ t, skip4 a b c d t → R c t ∨ R d t

theorem skip4_eq (a b c d : α) : skip4 a b c d=skip4 a b d c := commute (skip2 a b) c d
theorem exchange3 (a b c : α) : drop (skip2 a c) b=skip3 a b c := commute (skip a) c b

namespace Duo
variable (h : Duo R a b c d) (w : World R A K L)
include h

theorem acd (o : Strict R) : Available R (skip2 a c) d :=
  retain (R:=rev R) (h.ad1 o) (Ne.symm h.cd)

theorem acb : Available R (skip2 a c) b := retain (R:=rev R) h.ab1 h.bc

theorem abcd (o : Strict R) : Available R (skip3 a b c) d :=
  retain (R:=rev R) (h.abd o) (Ne.symm h.cd)

theorem after_b (z : Covered R a b c d) (t : α) (e : Available R (skip b) t) : t=a := by
  apply Classical.byContradiction
  intro v
  have u := h.child a
  have f := h.other a
  have y : ¬R a t := e.2 a ⟨trivial,h.ab⟩
  have tc : t≠c := fun l => y (l.symm ▸ u.mpr rfl)
  have td : t≠d := fun l => y (l.symm ▸ f.mpr rfl)
  rcases z t ⟨⟨⟨⟨trivial,v⟩,e.1.2⟩,tc⟩,td⟩ with p|p
  · exact e.2 _ ⟨trivial,Ne.symm h.bc⟩ p
  exact e.2 _ ⟨trivial,Ne.symm h.bd⟩ p

theorem after_ab (z : Covered R a b c d) (t : α) (e : Available R (skip2 a b) t) : t=c ∨ t=d := by
  by_cases k : t=c
  · exact Or.inl k
  right
  apply Classical.byContradiction
  intro j
  rcases z t ⟨⟨e.1,k⟩,j⟩ with p|p
  · exact e.2 _ ⟨⟨trivial,Ne.symm h.ac⟩,Ne.symm h.bc⟩ p
  exact e.2 _ ⟨⟨trivial,Ne.symm h.ad⟩,Ne.symm h.bd⟩ p

include w
theorem comp (z : Covered R a b c d) :
    let E := remaining R A K L
    E (skip3 a b c)*E (skip3 a b d)≤
      E (skip4 a b c d)*(E (skip3 a b c)+E (skip3 a b d)) :=
  Cuts.competing w.dual_world.counter h.dab (h.abc w.strict) (h.abd w.strict) h.cd z

theorem totals (z : Covered R a b c d) :
    let E := remaining R A K L
    (↑L.length:Int)=2*(E (skip3 a b c)+E (skip3 a b d))+E (skip2 a c)+E (skip2 a d) := by
  have u := one_choice w h.db h.ba1 (h.after_b z)
  rw [flip_skip] at u
  have v := (options w h.dab (h.abc w.strict) (h.abd w.strict) h.cd).2 (h.after_ab z)
  change remaining R A K L (skip2 a b)=
    remaining R A K L (skip3 a b c)+remaining R A K L (skip3 a b d) at v
  rw [h.total w,h.triple w,u,v]
  omega

theorem y_side (r : rare L c d) :
    let E := remaining R A K L
    10000*(2*E (skip3 a b d)+E (skip2 a d))≤3337*↑L.length := by
  have i := Cuts.race_open w everything (avail h.left trivial) (avail h.right trivial) h.ab
    trivial trivial (Ne.symm h.cd) h.ad h.ac h.bd h.bc
  have b := Cuts.race_skip w h.db h.ba1 ⟨trivial,Ne.symm h.bd⟩ ⟨trivial,Ne.symm h.bc⟩
    (Ne.symm h.cd) h.ad h.ac
  rw [flip_skip] at b
  have u := Cuts.race_pair w h.da (h.ad1 w.strict) h.ab1 (Ne.symm h.bd)
    (Ne.symm h.cd) h.bc (h.ac1 w.strict).1
  have p := Cuts.race_first w h.dab (h.abd w.strict) (h.abc w.strict).1 (Ne.symm h.cd)
  have t := race_rare w r
  unfold skip3 skip2 skip at *
  omega

theorem x_side (r : rare L b c) :
    let E := remaining R A K L
    10000*(E (skip2 a c)+race R A K L c b (skip2 a d))≤3337*↑L.length := by
  have v := Cuts.race_skip w everything (avail h.left trivial) trivial trivial
    (Ne.symm h.bc) h.ac h.ab
  have t := Cuts.race_pair w h.da (h.ac1 w.strict) (h.ad1 w.strict) h.cd
    (Ne.symm h.bc) (Ne.symm h.bd) h.ab1.1
  exact Int.le_trans (Int.mul_le_mul_of_nonneg_left (Int.le_trans t v) (by decide)) (race_rare w r)
#print axioms Insertion.Opening.Duo.totals
#print axioms Insertion.Opening.Duo.y_side
end Duo
end
end Insertion.Opening
