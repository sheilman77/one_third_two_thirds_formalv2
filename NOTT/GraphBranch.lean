import NOTT.GraphPotential
set_option backward.isDefEq.respectTransparency false

/- A compact sign certificate can branch independently at each allowed
   child. Children over an already nonnegative cone need no stored data.
   A vector with no proper support also needs no descendants. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

open Classical
noncomputable section
variable {α : Type} {M : Net α} {g : α} {s : State α}

theorem empty_steps (u : M.Terminal) (p : 0≤s.cost M.last)
    (e : ∀ a, a≠M.last → s.count a=0 ∧ s.cost a=0) : Witness M g s := by
  have eq : ∀ j, M.keep j s=M.keep M.last s := by
    intro j
    apply Transfer.ext
    · intro a
      by_cases w : a=M.last
      · subst a;simp [Net.keep,M.final]
      simp [Net.keep,(e a w).1]
    intro a
    by_cases w : a=M.last
    · subst a;simp [Net.keep,M.final]
    simp [Net.keep,(e a w).2]
  have t : ∀ j, M.diff j s=⟨fun _ => 0, fun _ => 0⟩ := by
    intro j
    rw [Net.diff,eq j]
    exact M.terminal u
  apply Witness.direct
  intro xs _ _
  cases xs with
  | nil => exact p
  | cons j js =>
    rw [Net.product,t j]
    have r : M.Level (M.size M.last+2) ⟨fun _ => 0,fun _ => 0⟩ :=
      ⟨fun _ _ => rfl,fun _ _ => rfl⟩
    have z := (M.degree r js).2 M.last (by omega)
    rw [z];exact Int.le_refl _

def Clean (M : Net α) (C : α → Int) (j : α) (s : State α) :=
  ∀ a, M.le j a → 0≤M.price a ∧ 0≤s.count a ∧ 0≤s.cost a+C a*s.count a

theorem decide_child {C : α → Int} (base : 0≤s.cost M.last)
    (pot : ∀ j, (∀ a, M.le j a → 0≤M.price a) → M.Potential C j)
    (choices : ∀ j, M.le g j → j≠M.last → ¬Clean M C j s →
      Witness M j (M.diff j s) ∨ Witness M j (M.step j s)) :
    Witness M g s := by
  let choose := fun j => decide (Witness M j (M.diff j s))
  apply Witness.branch choose base
  intro j v e
  have z : Witness M j (M.diff j s) ∨ Witness M j (M.step j s) := by
    by_cases k : Clean M C j s
    · have w := pot j (fun a t => (k a t).1)
      left
      exact Witness.price w (M.safe_diff w (fun a t => (k a t).2) (M.refl _))
    exact choices _ v e k
  unfold choose
  by_cases b : Witness M j (M.diff j s)
  · rw [if_pos (decide_eq_true b)]
    exact b
  rw [if_neg (by simpa using b)]
  exact z.resolve_left b

end
#print axioms Insertion.Rows.Graph.decide_child
#print axioms Insertion.Rows.Graph.empty_steps
end Insertion.Rows.Graph
