import NOTT.DenseWords
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev dual)
variable {t : α} {m : Nat}

variable (w : World R A K L)
include w

theorem race_sum_two (h : Below (rev R) H) (p : Available R H a) (q : Available R H b)
    (l : a≠b) (e : ∀ t, Available R H t → t=a ∨ t=b)
    (v : H x) (u : H y) (n : x≠y) (ax : a≠x) (bx : b≠x) :
    let F := race R A K L x y
    F H=(if a=y then 0 else F (drop H a))+(if b=y then 0 else F (drop H b)) := by
  dsimp -failIfUnchanged only
  rw [race_step w h v u n]
  have i : ∀ a m, m=tally A (fun j => if j=a then m else 0) := by
    intro a m;rw [pick w.roster.unique,if_pos (w.roster.covers a)]
  rw [i a (if a=y then _ else _),i b (if b=y then _ else _),←plus]
  apply equal;intro t _
  by_cases d : Available R H t
  · rw [runPart,if_pos d]
    rcases e t d with rfl|rfl
    · simp only [if_true,if_neg ax,if_neg l,if_pos rfl,Int.add_zero]
    simp only [if_true,if_neg bx,if_neg (Ne.symm l),if_pos rfl,Int.zero_add]
  rw [runPart,if_neg d,if_neg (fun (h : t=a) => d (h.symm ▸ p)),
    if_neg (fun (h : t=b) => d (h.symm ▸ q)),Int.zero_add]

theorem race_sum_one (h : Below (rev R) H) (p : Available R H a)
    (e : ∀ t, Available R H t → t=a)
    (v : H x) (u : H y) (n : x≠y) (ax : a≠x) (ay : a≠y) :
    race R A K L x y H=race R A K L x y (drop H a) := by
  rw [race_step w h v u n]
  have i := pick w.roster.unique a (race R A K L x y (drop H a))
  rw [if_pos (w.roster.covers a)] at i
  rw [←i]
  apply equal;intro t _
  by_cases d : Available R H t
  · rw [e t d,runPart,if_pos p,if_neg ax,if_neg ay,if_pos rfl]
  rw [runPart,if_neg d,if_neg (fun (h : t=a) => d (h.symm ▸ p))]

#print axioms Insertion.Cuts.race_sum_two
end
end Insertion.Cuts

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

open Cuts (race)
variable {S V : α → Prop} {t : α}

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h w
theorem competitors (z : skip3 a b c x) (e : ∀ i, ¬Sole R b i) :
    let F := race R A K L x
    F c full=2*F c (skip2 a b) ∧ F b full=F b (skip2 a c) := by
  have v := Ne.symm z.1.1.2
  have u := Ne.symm z.1.2
  have f : ∀ t, Available R full t → t=a ∨ t=b :=
    fun t p => h.every t (fun i => p.2 i trivial)
  have g := Cuts.race_sum_two w everything (avail h.left trivial) (avail h.right trivial) h.ab f
    trivial trivial z.2 v u
  have j := Cuts.race_sum_two w everything (avail h.left trivial) (avail h.right trivial) h.ab f
    trivial trivial z.1.2 v u
  have m := Cuts.race_sum_two w h.da h.right_skip (alone_available h.child w.strict) h.bc h.after_a
    z.1.1 ⟨trivial,Ne.symm h.ac⟩ z.2 u (Ne.symm z.2)
  have r := Cuts.race_sum_two w h.da h.right_skip (alone_available h.child w.strict) h.bc h.after_a
    z.1.1 ⟨trivial,Ne.symm h.ab⟩ z.1.2 u (Ne.symm z.2)
  have l := Cuts.race_sum_one w h.db h.left_skip (h.just_a e)
    ⟨trivial,z.1.2⟩ ⟨trivial,Ne.symm h.bc⟩ z.2 v h.ac
  rw [flip_skip] at l
  simp only [if_true,if_pos rfl,if_neg h.ab,if_neg h.ac,if_neg h.bc,if_neg (Ne.symm h.bc)] at g j m r
  dsimp -failIfUnchanged only
  unfold skip2 skip at *
  constructor <;> omega

#print axioms Insertion.Opening.Triad.competitors
end Triad
end
end Insertion.Opening
