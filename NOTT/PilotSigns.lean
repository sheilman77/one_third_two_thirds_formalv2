import NOTT.Pilot

/- Explicit proof of the unbounded transfer test for the six-state
   table. No later exterior order or repetition count is bounded. -/
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open S

theorem base : 0 ≤ initial.cost M.last := by decide +kernel

theorem end_a : Witness M a (step a (step a initial)) := by
  apply Witness.split
  · decide +kernel
  intro i
  change below a i → i ≠ abc → _
  cases i <;> try (intro h; exfalso; revert h; unfold below; decide +kernel)
  · intro _ _
    rw [diff_eq]
    apply Witness.price (potential _)
    intro j
    change below a j → _
    unfold below;cases j <;> decide +kernel
  · intro _ _
    rw [diff_eq]
    apply Witness.price (potential _)
    intro j
    change below ab j → _
    unfold below;cases j <;> decide +kernel
  · intro _ e;exact False.elim (e rfl)

theorem first_a : Witness M a (step a initial) := by
  apply Witness.branch (fun i => decide (i≠a))
  · decide +kernel
  intro i
  change below a i → i ≠ abc → _
  cases i <;> try (intro h; exfalso; revert h; unfold below; decide +kernel)
  · intro _ _
    simp only [ne_eq,not_true_eq_false,decide_false,Bool.false_eq_true,if_false,step_eq]
    exact end_a
  · intro _ _
    rw [if_pos (by decide),diff_eq]
    apply Witness.price (potential _)
    intro j
    change below ab j → _
    unfold below;cases j <;> decide +kernel
  · intro _ e;exact False.elim (e rfl)

theorem signs (g : S) (h : g ≠ nil) : Witness M g (M.step g initial) := by
  rw [step_eq]
  cases g with
  | nil => contradiction
  | a => exact first_a
  | b | ab | bc | abc =>
    apply Witness.price (potential _)
    intro j
    simp only [M,below]
    cases j <;> decide +kernel

theorem safe (g : S) (h : g ≠ nil) : M.Safe g (M.step g initial) :=
  sound graded (signs g h)

#print axioms Insertion.Pilot.base
#print axioms Insertion.Pilot.signs
#print axioms Insertion.Pilot.safe
end Insertion.Pilot
