import NOTT.Potential

/- Proper requirements suffice. This also handles a first full
   requirement and the absence of any later exterior point. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

namespace Net
variable (M : Net α) {g h : α} {gs : List α} {x y : State α} {k : Nat}

structure Terminal : Prop where
  price : M.price M.last=0
  only : ∀ i, M.le M.last i → i=M.last

theorem terminal (u : M.Terminal) : M.diff M.last x=⟨fun _ => 0,fun _ => 0⟩ := by
  have z : ∀ a ∈ M.keys, ∀ b, M.le M.last a → M.ways a b=0 ∧ M.pay a b=0 := by
    intro a ha b v
    rcases M.triangular a ha b with h|h
    · exact h
    rw [u.only _ v] at h
    have := M.bound b
    omega
  apply ext <;> intro b
  · simp only [diff,strictPart,keep]
    apply Eq.trans _ (zero M.keys)
    apply equal
    intro i hi
    by_cases e : M.le M.last i
    · simp [(z i hi b e).1]
    simp [e]
  · have v : M.price b*(M.keep M.last x).count b=0 := by
      by_cases e : M.le M.last b
      · rw [u.only _ e,u.price,Int.zero_mul]
      simp [keep,e]
    simp only [diff,strictPart,v,Int.zero_add]
    apply Eq.trans _ (zero M.keys)
    apply equal
    intro i hi
    by_cases e : M.le M.last i
    · simp [(z i hi b e).1,(z i hi b e).2]
    simp [keep,e]

theorem branch_proper (u : M.Terminal) (top : 0 ≤ x.cost M.last)
    (children : ∀ a, M.le g a → a ≠ M.last → M.Safe a (M.diff a x) ∨ M.Safe a (M.step a x)) :
    M.Safe g x := by
  apply M.branch top
  intro a e
  by_cases v : a=M.last
  · left
    rw [v,M.terminal u]
    intro w _
    have b : M.Level (M.size M.last+2) ⟨fun _ => 0,fun _ => 0⟩ :=
      ⟨fun _ _ => rfl,fun _ _ => rfl⟩
    rw [M.vanish b (by omega)]
    omega
  exact children _ e v

variable {C : α → Int}
theorem safe_from (u : M.Terminal) (p : M.Potential C g)
    (top : 0 ≤ x.cost M.last)
    (children : ∀ a, M.le g a → a ≠ M.last →
       M.Good C a x ∨ M.Safe a (M.diff a x) ∨ M.Safe a (M.step a x)) : M.Safe g x := by
  apply M.branch_proper u top
  intro a e v
  rcases children _ e v with ok|r
  · have q := M.narrow p e
    exact Or.inl (M.shortcut q (M.safe_diff q ok (M.refl _)))
  exact r

#print axioms Insertion.Transfer.Net.safe_from
end Net
end
end Insertion.Transfer
