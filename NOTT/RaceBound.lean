import NOTT.PairRace
set_option backward.isDefEq.respectTransparency false
/- If y has a persistent next-step lower bound c/d, charge each
   opportunity to choose x before y to the same listing with x first. -/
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

variable {c d : Int}
variable (w : World R A K L)
include w

theorem race_upper (e : Below (rev R) H) (px : Available R H x)
    (py : Available R H y) (n : x≠y) (l : 0≤d)
    (r : c*remaining R A K L H≤d*remaining R A K L (drop H y)) :
    c*race R A K L x y H≤d*remaining R A K L (drop H x) := by
  let E := remaining R A K L
  suffices ∀ k (U : α → Prop), card A U=k → Below (rev R) U →
      Available R U x → Available R U y → c*E U≤d*E (drop U y) →
      c*race R A K L x y U≤d*E (drop U x) from this _ H rfl e px py r
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro U s a b g i
    let X := drop U x
    have u := Opening.above a b
    have v : Peak (rev R) X y := retain (R:=rev R) g (Ne.symm n)
    have t := Opening.increasing_floor w a u (fun _ h => h.1) v.1 g l i
    let Y := drop X y
    have j : c*race R A K L x y U+d*E Y ≤ c*E X+d*E X := by
      have z : d*E Y = tally A (fun m => if m=y then d*E Y else 0) := by
        rw [pick w.roster.unique,if_pos (w.roster.covers y)]
      have k : c*E X = tally A (fun m => if m=x then c*E X else 0) := by
        rw [pick w.roster.unique,if_pos (w.roster.covers x)]
      have f : E X=tally A (Ideals.part E (rev R) X) :=
        (w.dual_world.counter.last u ⟨y,v.1⟩).symm
      have f' := congrArg (fun r => d*r) f
      change d*E X=d*tally A (Ideals.part E (rev R) X) at f'
      rw [race_step w a b.1 g.1 n,z,k,f',←scale,←scale,←plus,←plus]
      apply Finite.mono
      intro m _
      by_cases h : m=x
      · subst m
        rw [runPart,if_pos b,if_pos rfl,if_neg n,if_pos rfl]
        rw [show Ideals.part E (rev R) X x=0 from removed _ _ _ _,Int.mul_zero]
        exact Int.le_refl _
      rw [if_neg h]
      by_cases o : m=y
      · subst m
        rw [runPart,if_pos g,if_neg h,if_pos rfl,if_pos rfl,active v,Int.mul_zero]
        exact Int.le_refl _
      rw [if_neg o,Int.zero_add,Int.add_zero,runPart]
      by_cases p : Available R U m
      · have m1 : Peak (rev R) X m := retain (R:=rev R) p h
        rw [if_pos p,if_neg h,if_neg o,active m1]
        have m2 := Opening.above a p
        have x1 := retain (R:=rev R) b (Ne.symm h)
        have y1 := retain (R:=rev R) g (Ne.symm o)
        have m3 := Opening.increasing_floor w a m2 (fun _ q => q.1) y1.1 g l i
        rw [show drop X m=drop (drop U m) x from commute U x m]
        exact ih (card A (drop U m)) (by have := card_drop w.roster p.1;omega)
          _ rfl m2 x1 y1 m3
      rw [if_neg p,Int.mul_zero]
      exact Int.mul_nonneg l (w.dual_world.counter.nn u m)
    change c*E X≤d*E Y at t
    change c*race R A K L x y U≤d*E X
    omega

#print axioms Insertion.Cuts.race_upper
end
end Insertion.Cuts
