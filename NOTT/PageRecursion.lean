import NOTT.FirstTime
set_option backward.isDefEq.respectTransparency false
/- First-letter recursion for any additive statistic. The pages are
   stored in reverse order, so removing this letter leaves all other
   page coordinates unchanged. -/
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

abbrev Stats (α : Type) := (α → Int) → Int
abbrev pay (R : α → α → Prop) (A : List α) (L : List (α → Int)) (H : α → Prop) (F : Stats α) :=
  tally (pages R A L H) F

def splitAt (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) (F : Stats α) (t : α) :=
  if Peak R H t then pay R A L (drop H t) (fun f => F (Ideals.put A H t f)) else 0

variable (w : World R A K L)
include w

theorem page_step (d : Below R H) (t : α) (F : Stats α) :
    pay R A L H (fun f => if finish A H f t=1 then F f else 0)=splitAt R A L H F t := by
  by_cases p : Peak R H t
  · obtain ⟨v,b⟩ := w.fiber d p
    have k := Finite.slice (fun f => finish A H f t) 1 F (w.book d).unique v b
    rw [mapped] at k
    rw [splitAt,if_pos p]
    apply Eq.trans _ k
    apply equal;intro f _
    by_cases q : finish A H f t=1 <;> simp [q]
  rw [splitAt,if_neg p]
  apply Eq.trans _ (zero (pages R A L H))
  apply equal;intro f hf
  have u : finish A H f t ≠ 1 := by
    intro g
    obtain ⟨r,q⟩ := end_test.mp g
    exact p (last_peak (((w.book d).lists _).mp hf) r q)
  exact if_neg u

theorem page_recursion (d : Below R H) (e : ∃ t, H t) (F : Stats α) :
    pay R A L H F=tally A (splitAt R A L H F) := by
  have k : pay R A L H F=pay R A L H (fun f =>
      tally A (fun t => if finish A H f t=1 then F f else 0)) := by
    apply equal
    intro f h
    have z := one w.roster (((w.book d).lists _).mp h) e
    have y : F f=tally A (fun t => F f*finish A H f t) := by
      rw [scale,z,Int.mul_one]
    refine y.trans ?_
    apply equal
    intro t _
    unfold finish
    split <;> simp
  rw [k,pay,swap]
  exact equal (fun t _ => page_step w d t F)

def survive (R : α → α → Prop) (A : List α) (L : List (α → Int)) (a : α) (m : Nat)
    (H : α → Prop) :=
  pay R A L H (fun f => if (m:Int)<rankTime A H a f then 1 else 0)

theorem survive_zero (d : Below R H) (h : H a) :
    survive R A L a 0 H=number R A L H := by
  have p : (↑(pages R A L H).length:Int)=tally (pages R A L H) (fun _ => 1) := by
    rw [const,Int.mul_one]
  rw [number,p]
  apply equal
  intro f t
  have q := (((w.book d).lists f).mp t).inRange a h
  exact if_pos (by unfold rankTime;omega)

theorem survive_step (d : Below R H) (h : H a) (m : Nat) :
    survive R A L a (m+1) H=tally A (draw R (survive R A L a m) (fun i => i=a) H) := by
  rw [survive,page_recursion w d ⟨a,h⟩]
  apply equal
  intro t _
  rw [splitAt,draw]
  by_cases p : Peak R H t
  · rw [if_pos p]
    have e := card_drop w.roster p.1
    by_cases z : t=a
    · subst t
      rw [if_neg (fun l => l.2 rfl)]
      apply Eq.trans _ (zero (pages R A L (drop H a)))
      apply equal;intro f _
      rw [rankTime,Ideals.put,if_pos rfl,if_neg (by omega)]
    rw [if_pos ⟨p,z⟩]
    apply equal;intro f _
    rw [rankTime,Ideals.put,if_neg (Ne.symm z),rankTime]
    split <;> split <;> omega
  rw [if_neg p,if_neg (fun u => p u.1)]

#print axioms Insertion.Cuts.page_recursion
#print axioms Insertion.Cuts.survive_step
end
end Insertion.Cuts
