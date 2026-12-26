import Std
set_option backward.isDefEq.respectTransparency false
/- Little-endian codes. The indexing in Lean starts at zero. -/
namespace Insertion.Tree
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000


open Classical
noncomputable section
def mask (P : Nat → Prop) : Nat → Nat
  | 0 => 0
  | n+1 => if P n then mask P n + 2^n else mask P n

variable {i j n a b : Nat} {P Q : Nat → Prop}

theorem mask_lt (P : Nat → Prop) (n : Nat) : mask P n < 2^n := by
  induction n with
  | zero => simp [mask]
  | succ n ih =>
    rw [mask,Nat.pow_succ]
    split <;> omega

theorem bit (P : Nat → Prop) (n i : Nat) :
    Nat.testBit (mask P n) i = true ↔ i<n ∧ P i := by
  induction n with
  | zero => simp [mask]
  | succ n ih =>
    have h := mask_lt P n
    by_cases hi : i<n
    · have e : Nat.testBit (mask P n + 2^n) i = Nat.testBit (mask P n) i := by
        rw [Nat.add_comm,Nat.testBit_two_pow_add_gt hi]
      rw [mask]
      split <;> simp only [e,ih,hi,Nat.lt_succ_of_lt hi]
    by_cases ie : i=n
    · subst i
      rw [mask]
      split
      · rename_i p
        rw [Nat.add_comm, Nat.testBit_two_pow_add_eq, Nat.testBit_lt_two_pow h]
        simp [p]
      · rename_i p
        simp [Nat.testBit_lt_two_pow h,p]
    have t : n+1 ≤ i := by omega
    have r := Nat.lt_of_lt_of_le (mask_lt P (n+1)) (Nat.pow_le_pow_right (by decide : 0 < 2) t)
    simp [Nat.testBit_lt_two_pow r,Nat.not_lt.mpr t]

theorem ext {x y : Nat} (f : ∀ i, x.testBit i = true ↔ y.testBit i = true) : x=y :=
  Nat.eq_of_testBit_eq (fun i => by simpa using propext (f i))

theorem mask_eq : mask P n = mask Q n ↔ (∀ i, i<n → (P i ↔ Q i)) := by
  constructor
  · intro e i v
    simpa only [v,true_and] using ((bit P n i).symm.trans (e ▸ bit Q n i : Nat.testBit (mask P n) i = true ↔ i<n ∧ Q i))
  intro e
  apply ext
  intro i
  rw [bit,bit]
  exact and_congr_right (e i)

theorem zero_code : mask P n = 0 ↔ ∀ i, i<n → ¬ P i := by
  constructor
  · intro e i h p
    have g := (bit P n i).mpr ⟨h,p⟩
    simp [e] at g
  intro e
  exact ext fun i => by
    rw [bit]
    simp
    exact e i

theorem contained : a &&& b = b ↔ ∀ i, b.testBit i = true → a.testBit i = true := by
  constructor
  · intro e i p
    have r := congrArg (fun k : Nat => k.testBit i) e
    simpa [p] using r
  intro w
  exact ext fun i => by
    simp only [Nat.testBit_and,Bool.and_eq_true]
    exact ⟨And.right,fun p => ⟨w i p,p⟩⟩

theorem mask_subset : mask Q n &&& mask P n = mask P n ↔
    ∀ i, i<n → P i → Q i := by
  rw [contained]
  simp only [bit]
  exact ⟨fun w i v p => (w i ⟨v,p⟩).2,fun w i z => ⟨z.1,w i z.1 z.2⟩⟩

#print axioms Insertion.Tree.mask_subset
end
end Insertion.Tree
