import NOTT.RaceFlow
import NOTT.PairRace
set_option backward.isDefEq.respectTransparency false

/- D(m) counts the event that y precedes x by more than m places.
   Integrating the rank tail at the states reached strictly before
   the first of x,y gives a first-difference identity for D(m). -/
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

namespace Passage
variable {S : α → Prop} {F Z : Weight α}

def lead (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (x y : α) (m : Nat) (U : α → Prop) :=
  pay R A L U (fun e => if e x+(m:Int)<e y then 1 else 0)

def G (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (S : α → Prop) (x y : α) (F : Weight α) (m : Nat) :=
  integral A R S x y F (survive R A L x m)

abbrev D (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (S : α → Prop) (x y : α) (m : Nat) := lead R A L x y m S

abbrev firstY (R : α → α → Prop) (A : List α) (L : List (α → Int)) (x y : α) (m : Nat) :=
  fun U => survive R A L x m (drop U y)

theorem start_race (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (x y : α) (S : α → Prop) :
    D (rev R) A (dual K L) S x y 0=race R A K L y x S := by
  simp [D,lead,race]

theorem lead_nn (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (S : α → Prop) (x y : α) (m : Nat) : 0≤D R A L S x y m := by
  apply Finite.positive;intro e _
  split <;> omega


variable (w : World R A K L) (p : Start R S x y) (f : Weighting R A S F)
include w p

theorem lead_step (m : Nat) (v : Valid R S x y U) :
    lead R A L x y m U=
      firstY R A L x y m U + advance A R x y (lead R A L x y m) U := by
  have b := pick w.roster.unique y (firstY R A L x y m U)
  rw [if_pos (w.roster.covers y)] at b
  rw [lead,page_recursion w v.down ⟨x,v.left⟩,←b,advance,←plus]
  apply equal;intro i _
  rw [splitAt,cont,draw]
  by_cases h : i=y
  · subst i
    rw [if_pos rfl,if_pos (v.peak p.py),if_neg (fun r => r.2 (Or.inr rfl)),Int.add_zero]
    have k := card_drop w.roster v.right
    apply equal;intro e _
    rw [Ideals.put,Ideals.put,if_neg p.ne,if_pos rfl,rankTime]
    split <;> split <;> omega
  rw [if_neg h,Int.zero_add]
  by_cases a : Peak R U i
  · rw [if_pos a]
    by_cases k : i=x
    · subst i
      rw [if_neg (fun r => r.2 (Or.inl rfl))]
      apply Eq.trans _ (zero (pages R A L (drop U x)))
      apply equal;intro e he
      have h₁ := (((w.book (below_drop v.down a)).lists e).mp he).inRange y ⟨v.right,Ne.symm h⟩
      have h₂ := card_drop w.roster v.left
      rw [Ideals.put,Ideals.put,if_pos rfl,if_neg (Ne.symm h),if_neg (by omega)]
    rw [if_pos ⟨a,fun l => l.elim k h⟩]
    apply equal;intro e _
    rw [Ideals.put,Ideals.put,if_neg (Ne.symm k),if_neg (Ne.symm h)]
  rw [if_neg a,if_neg (fun r => a r.1)]

theorem tail_step (m : Nat) (v : Valid R S x y U) :
    survive R A L x (m+1) U=
      firstY R A L x y m U + advance A R x y (survive R A L x m) U := by
  have b := pick w.roster.unique y (firstY R A L x y m U)
  rw [if_pos (w.roster.covers y)] at b
  rw [survive_step w v.down v.left,←b,advance,←plus]
  apply equal;intro i _
  rw [cont,draw,draw]
  by_cases h : i=y
  · subst i
    rw [if_pos rfl,if_pos ⟨v.peak p.py,Ne.symm p.ne⟩,if_neg (fun r => r.2 (Or.inr rfl)),Int.add_zero]
  simp [h]

include f
theorem lead_sum (m : Nat) :
    D R A L S x y m=integral A R S x y F (firstY R A L x y m) :=
  integrate_step w.strict p f _ _ (fun _ u => lead_step w p m u)

theorem difference (m : Nat) :
    G R A L S x y F (m+1) + survive R A L x m S =
    D R A L S x y m + G R A L S x y F m := by
  have a := lift (Z:=survive R A L x (m+1))
    (H':=fun U => firstY R A L x y m U + advance A R x y (survive R A L x m) U)
    F (fun _ u => tail_step w p m u) A
  rw [split_sum,flow w.strict p f,←lead_sum w p f] at a
  rw [G,G,a];omega

theorem G_pos : 0<G R A L S x y F 0 := by
  apply Int.lt_of_lt_of_le _ (lower_root p f _ (fun _ u => (fixed_tail w x 0).nnTime u.down))
  rw [zero_all w p.down];exact w.pos p.down

#print axioms Insertion.Cuts.Passage.difference
end Passage
end
end Insertion.Cuts
