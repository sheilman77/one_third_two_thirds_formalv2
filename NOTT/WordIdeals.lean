import NOTT.MaskDigits
set_option backward.isDefEq.respectTransparency false

/- Enumerate order ideals by adjoining the last named point, exactly as in the
   finite verifier. No validity hypothesis is needed on the earlier digits. -/
namespace Insertion.Tree
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000


def word (c : Nat → Nat) : Nat → List Nat
  | 0 => []
  | n+1 => word c n ++ [c n]

@[simp] theorem word_length (c : Nat → Nat) (n : Nat) : (word c n).length=n := by
  induction n <;> simp_all [word]

def grow (z n : Nat) (a : List Nat) : List Nat :=
  a ++ (a.filter fun j => j &&& z == z).map (fun j => j + 2^n)

def back : List Nat → List Nat
  | [] => [0]
  | z::d => grow z d.length (back d)

def ideals (d : List Nat) : List Nat := back d.reverse

theorem step (d : List Nat) (z : Nat) :
    ideals (d ++ [z]) = grow z d.length (ideals d) := by simp [ideals,back]

variable {n i a b z : Nat} {c : Nat → Nat}

theorem mem_grow {d : List Nat} :
    a ∈ grow z n d ↔ a ∈ d ∨ ∃ b, b ∈ d ∧ b &&& z = z ∧ b+2^n=a := by
  simp [grow,and_assoc]

def Closed (c : Nat → Nat) (n : Nat) (P : Nat → Prop) :=
  ∀ j, j<n → P j → ∀ i, (c j).testBit i=true → P i

def Small (c : Nat → Nat) := ∀ j, c j < 2^j

theorem small_bit (v : Small c) (h : (c n).testBit i=true) : i<n := by
  apply Nat.lt_of_not_ge
  intro e
  have r := Nat.lt_of_lt_of_le (v n) (Nat.pow_le_pow_right (by decide : 0<2) e)
  simp [Nat.testBit_lt_two_pow r] at h

open Classical
noncomputable section
theorem generated (s : Small c) {P : Nat → Prop} (h : Closed c n P) :
    mask P n ∈ ideals (word c n) := by
  induction n with
  | zero => simp [word,mask,ideals,back]
  | succ n ih =>
    have old := ih (fun j t => h j (Nat.lt_succ_of_lt t))
    rw [word,step,word_length,mem_grow,mask]
    split
    · rename_i p
      refine Or.inr ⟨_,old,contained.mpr ?_,rfl⟩
      exact fun i b => (bit P n i).mpr ⟨small_bit s b,h n (by omega) p i b⟩
    exact Or.inl old

def Good (c : Nat → Nat) (n a : Nat) :=
  a < 2^n ∧ Closed c n (fun i => a.testBit i = true)

theorem recovered (lt : a<2^n) : mask (fun i => a.testBit i = true) n = a := by
  apply ext
  intro i
  rw [bit]
  exact ⟨And.right,fun h => ⟨by
    apply Nat.lt_of_not_ge
    intro v
    have r := Nat.lt_of_lt_of_le lt (Nat.pow_le_pow_right (by decide : 0<2) v)
    simp [Nat.testBit_lt_two_pow r] at h,h⟩⟩

theorem checked (s : Small c) (h : a ∈ ideals (word c n)) : Good c n a := by
  induction n generalizing a with
  | zero =>
    simp [word,ideals,back] at h
    exact ⟨by omega,fun j v => by omega⟩
  | succ n ih =>
    rw [word,step,word_length,mem_grow] at h
    rcases h with old|⟨b,old,e,rfl⟩
    · obtain ⟨v,w⟩ := ih old
      refine ⟨by rw [Nat.pow_succ]; omega,?_⟩
      intro j l t
      by_cases eq : j=n
      · simp [eq,Nat.testBit_lt_two_pow v] at t
      exact w j (by omega) t
    obtain ⟨v,w⟩ := ih old
    have same : ∀ i, i<n → (b+2^n).testBit i = b.testBit i := fun i q => by
      rw [Nat.add_comm, Nat.testBit_two_pow_add_gt q]
    refine ⟨by rw [Nat.pow_succ]; omega,?_⟩
    intro j l t i u
    have lt := small_bit s u
    rw [same i (by omega)]
    by_cases eq : j=n
    · subst j
      exact contained.mp e i u
    exact w j (by omega) ((same j (by omega)).symm.trans t) i u

theorem ideals_exact (s : Small c) : a ∈ ideals (word c n) ↔ Good c n a := by
  refine ⟨checked s, fun h => ?_⟩
  have u := generated s h.2
  rwa [recovered h.1] at u

#print axioms Insertion.Tree.ideals_exact
end
end Insertion.Tree
