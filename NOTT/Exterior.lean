import NOTT.FirstChoice

/- Prefix recurrences in exact counts. D denotes the named set.
   U is the residual set of all unchosen labels. An empty residual
   has a single completion, counted as an exterior next step. -/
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

noncomputable def pick_next (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (U : α → Prop) (x : α) := part (remaining R A K L) (rev R) U x

noncomputable def named (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (D U : α → Prop) (x : α) := if D x then pick_next R A K L U x else 0

noncomputable def other (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (D U : α → Prop) (x : α) := if D x then 0 else pick_next R A K L U x

noncomputable def exterior (R : α → α → Prop) (A : List α) (K : Nat)
    (L : List (α → Int)) (D U : α → Prop) :=
  remaining R A K L U - tally A (named R A K L D U)

noncomputable def denominator (R : α → α → Prop) (A : List α) (g : Nat → α) (i : Nat) :=
  200*(↑i:Int)+372-100*↑(card A (preds R (g i)))

theorem take_next (K : Nat) (A : List α) (L : List (α → Int)) (h : Available R U t) :
    pick_next R A K L U t=remaining R A K L (drop U t) :=
  active (R:=rev R) h

theorem recursion (R : α → α → Prop) (A : List α) (K : Nat)
    (L : List (α → Int)) (D U : α → Prop) :
    remaining R A K L U = exterior R A K L D U+tally A (named R A K L D U) := by
  unfold exterior;omega

namespace World
variable (w : World R A K L)
include w

theorem initial : remaining R A K L (fun _ => True)=↑L.length := by
  rw [remaining,w.dual_world.all_number,len]

omit w in
theorem sum_next (A : List α) (K : Nat) (L : List (α → Int)) (_d : Below (rev R) U) (D : α → Prop) :
    tally A (named R A K L D U)+tally A (other R A K L D U) =
    tally A (part (remaining R A K L) (rev R) U) := by
  rw [←plus]
  apply equal
  intro x _
  unfold named other pick_next
  split <;> omega

theorem out_eq (d : Below (rev R) U) (u : ∃ x, U x) (D : α → Prop) :
    exterior R A K L D U=tally A (other R A K L D U) := by
  have t := sum_next A K L d D
  have r : tally A (part (remaining R A K L) (rev R) U)=remaining R A K L U :=
    w.dual_world.counter.last d u
  unfold exterior;omega

theorem out_cost (d : Below (rev R) U) (D : α → Prop) :
    tally A (other R A K L D U) ≤ exterior R A K L D U := by
  have t := sum_next A K L d D
  have r : tally A (part (remaining R A K L) (rev R) U) ≤ remaining R A K L U :=
    w.dual_world.counter.budget d
  unfold exterior;omega

theorem other_nn (d : Below (rev R) U) (D : α → Prop) (x : α) :
    0 ≤ other R A K L D U x := by
  unfold other;split
  · omega
  exact w.dual_world.counter.nn d x

theorem denominator_pos (c : Profile R K L g) (v : i<K)
    (d : Below (rev R) U) (p : Available R U (g i)) : 0 < denominator R A g i := by
  have x := w.coefficient c v d p
  have l : 0 < remaining R A K L U := w.dual_world.pos d
  have y : 0 < remaining R A K L (drop U (g i)) := w.dual_world.pos (below_drop d p)
  apply Int.lt_of_not_ge
  intro e
  have u := Int.mul_le_mul_of_nonneg_right e (Int.le_of_lt y)
  unfold denominator at u
  rw [Int.zero_mul] at u
  omega

theorem other_step (c : Profile R K L g) (v : i<K)
    (d : Below (rev R) U) (p : Available R U (g i)) (q : D (g i)) (x : α) :
    100*other R A K L D U x ≤
      denominator R A g i*other R A K L D (drop U (g i)) x := by
  by_cases e : D x
  · simp [other,e]
  by_cases h : Available R U x
  · have n : g i ≠ x := fun z => e (z ▸ q)
    have t := w.coefficient c v (below_drop d h)
      (show Available R (drop U x) (g i) from retain (R:=rev R) p n)
    rw [other,other,if_neg e,if_neg e,take_next _ _ _ h,
      take_next _ _ _ (show Available R (drop U (g i)) x from retain (R:=rev R) h (Ne.symm n)),
      commute U (g i) x]
    exact t
  have z : pick_next R A K L U x=0 := if_neg (show ¬Peak (rev R) U x from h)
  rw [other,if_neg e,z,Int.mul_zero]
  exact Int.mul_nonneg (Int.le_of_lt (w.denominator_pos c v d p))
    (w.other_nn (below_drop d p) D x)

theorem exterior_step (c : Profile R K L g) (v : i<K)
    (d : Below (rev R) U) (p : Available R U (g i)) (q : D (g i)) :
    100*exterior R A K L D U ≤ denominator R A g i*exterior R A K L D (drop U (g i)) := by
  rw [w.out_eq d ⟨_,p.1⟩]
  apply Int.le_trans _ (Int.mul_le_mul_of_nonneg_left (w.out_cost (below_drop d p) D)
    (Int.le_of_lt (w.denominator_pos c v d p)))
  rw [←scale,←scale]
  exact Finite.mono (fun x _ => w.other_step c v d p q x)

#print axioms Insertion.Ideals.World.exterior_step
end World
end Insertion.Ideals
