import NOTT.PageRecursion
set_option backward.isDefEq.respectTransparency false
/- The ratio monotonicity argument for expected waiting times also
   works one step at a time for a fixed rank tail. -/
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

variable {D : α → Prop} {E T : Weight α}
structure Stable (R : α → α → Prop) (A : List α) (D : α → Prop) (E T : Weight α) : Prop
    extends Counter R A E where
  nnTime : ∀ {U}, Below R U → 0≤T U
  deletion : ∀ {U}, Below R U → Decrease R E T D U

def stepTime (R : α → α → Prop) (A : List α) (D : α → Prop) (T : Weight α) : Weight α :=
  fun U => tally A (draw R T D U)

namespace Stable
variable (c : Stable R A D E T)
include c
theorem time_step (d : Below R U) (t : α) : 0 ≤ draw R T D U t := by
  unfold draw
  split
  · rename_i s;exact c.nnTime (below_drop d s.1)
  · omega

theorem row (d : Below R U) (p : Peak R U b) (b0 : ¬D b)
    (ih : ∀ i, Peak R U i → Decrease R E T D (drop U i)) (t : α) :
    E U*(E (drop U b)*draw R T D (drop U b) t) +
      E (drop U b)*(Ideals.part E R U t*T (drop U b)) ≤
    E (drop U b)*(E (drop U b)*draw R T D U t) +
      E U*(Ideals.part E R (drop U b) t*T (drop U b)) := by
  have h := below_drop d p
  have q : 0 ≤ T (drop U b) := c.nnTime h
  by_cases e : t=b
  · subst t
    have k : ¬Peak R (drop U b) b := fun z => z.1.2 rfl
    simp only [draw,k,p,b0,not_false_eq_true,and_self,if_true,false_and,if_false,removed,active p,
      Int.zero_mul,Int.mul_zero,Int.add_zero,Int.zero_add]
    omega
  apply mix (c.pos h) (c.toCounter.nn d t) (c.toCounter.nn h t)
    (c.time_step d t) (c.time_step h t) (c.toCounter.ratio d (c.toCounter.deletion d) p e)
  · unfold draw
    split
    · rename_i f
      rw [active f.1]
      exact ih b p _ f.1 f.2
    rw [Int.mul_zero]
    exact Int.mul_nonneg (c.toCounter.nn h t) q
  · by_cases z : Peak R U t
    · have f := retain z e
      rw [active z,active f,draw,draw]
      by_cases y : D t
      · simp [y]
      rw [if_pos ⟨f,y⟩,if_pos ⟨z,y⟩,commute U b t]
      exact ih t z _ (retain p (Ne.symm e)) b0
    rw [Ideals.part,if_neg z,Int.zero_mul]
    exact Int.mul_nonneg (c.toCounter.nn h t) (c.time_step d t)

theorem future (d : Below R U) : Decrease R E (stepTime R A D T) D U := by
  have ih : ∀ i, Peak R U i → Decrease R E T D (drop U i) :=
    fun i p => c.deletion (below_drop d p)
  intro b p n
  let X := drop U b
  have dx := below_drop d p
  have v : tally A (fun t => E U*(E X*draw R T D X t)+E X*(Ideals.part E R U t*T X)) ≤
      tally A (fun t => E X*(E X*draw R T D U t)+E U*(Ideals.part E R X t*T X)) :=
    Finite.mono (fun t _ => c.row d p n ih t)
  have rt : ∀ Y, tally A (fun t => Ideals.part E R Y t*T X)=tally A (Ideals.part E R Y)*T X := by
    intro Y
    rw [Int.mul_comm _ (T X),←scale]
    apply equal;intro t _;exact Int.mul_comm _ _
  rw [plus,scale,scale,scale,rt,plus,scale,scale,scale,rt,c.last d ⟨b,p.1⟩] at v
  have bnd := Int.mul_le_mul_of_nonneg_left
    (Int.mul_le_mul_of_nonneg_right (c.toCounter.budget dx) (c.nnTime dx)) (Int.le_of_lt (c.pos d))
  have q := Int.le_trans v (Int.add_le_add_left bnd _)

  change E U*(E X*stepTime R A D T X)+E X*(E U*T X) ≤
      E X*(E X*stepTime R A D T U)+E U*(E X*T X) at q
  rw [Int.mul_left_comm (E U) (E X),Int.mul_left_comm (E U) (E X)] at q
  exact Int.le_of_mul_le_mul_left
    (show E X*(E U*stepTime R A D T X)≤E X*(E X*stepTime R A D T U) by omega) (c.pos dx)

theorem next_step : Stable R A D E (stepTime R A D T) :=
  ⟨c.toCounter,fun d => Finite.positive (fun i _ => c.time_step d i),c.future⟩

theorem timed : Timed R D E T := by
  refine ⟨fun _ d _ => c.nnTime d,?_⟩
  intro U V u v s f
  suffices ∀ n : Nat, ∀ W, card A W=n → Below R W → Ideals.Sub U W →
    E W * T U ≤ E U * T W by
    rw [Int.mul_comm (T U),Int.mul_comm (T V)]
    exact this _ V rfl v f
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro W t h r
    by_cases z : ∃ b, W b ∧ ¬U b
    · obtain ⟨b,p,l⟩ := pick_peak c.strict c.roster u z
      have d := below_drop h p
      have q := ih (card A (drop W b)) (by have := card_drop c.roster p.1;omega)
        _ rfl d (sub_drop r l)
      have a := c.deletion h b p (fun g => l (s b g))
      exact Counter.ratio_compose (c.pos d) (c.pos u) (c.pos h) q a
    have e : W=U := funext fun i => propext
      ⟨fun g => Classical.byContradiction (fun l => z ⟨i,g,l⟩),r i⟩
    rw [e]
    exact Int.le_refl _


#print axioms Insertion.Cuts.Stable.next_step
end Stable
end
end Insertion.Cuts
