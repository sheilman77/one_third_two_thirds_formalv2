import NOTT.FiniteMean

/- Exact evaluation in the binomial basis, including z=0 and degree
   zero. All sums are finite, and coefficients can have either sign. -/
namespace Insertion.Transfer.Newton
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 26000

def bin : Nat → Nat → Int
  | _,0 => 1
  | 0,_+1 => 0
  | z+1,i+1 => bin z (i+1)+bin z i

theorem nn (z i : Nat) : 0 ≤ bin z i := by
  induction z generalizing i with
  | zero => cases i <;> simp [bin]
  | succ z ih =>
    cases i with
    | zero => simp [bin]
    | succ i => rw [bin];exact Int.add_nonneg (ih _) (ih _)

def basis : Nat → Nat → (Nat → Int) → Int
  | 0,_,f => f 0
  | k+1,z,f => basis k z f+bin z (k+1)*f (k+1)

theorem up (k z : Nat) (f : Nat → Int) :
    basis (k+1) z f = basis k z f+bin z (k+1)*f (k+1) := rfl

theorem atZero (k : Nat) (f : Nat → Int) : basis k 0 f=f 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [basis,bin,Int.zero_mul,Int.add_zero,ih]

theorem basis_nn {k z : Nat} {f : Nat → Int} (p : ∀ i, i ≤ k → 0 ≤ f i) :
    0 ≤ basis k z f := by
  induction k with
  | zero => exact p 0 (by omega)
  | succ k ih =>
    rw [basis]
    exact Int.add_nonneg (ih (fun i v => p i (by omega)))
      (Int.mul_nonneg (nn _ _) (p _ (by omega)))

theorem basis_add (k z : Nat) (f g : Nat → Int) :
    basis k z (fun i => f i+g i)=basis k z f+basis k z g := by
  induction k with
  | zero => rfl
  | succ k ih => rw [basis,basis,basis,Int.mul_add,ih];omega

theorem basis_eq {k z : Nat} {f g : Nat → Int} (p : ∀ i, i ≤ k → f i=g i) :
    basis k z f = basis k z g := by
  induction k with
  | zero => exact p 0 (by omega)
  | succ k ih =>
    rw [basis,basis,p _ (by omega),ih (fun i h => p _ (by omega))]

theorem pascal (k z : Nat) (f : Nat → Int) :
    basis (k+1) (z+1) f = basis (k+1) z f + basis k z (fun i => f (i+1)) := by
  induction k with
  | zero =>
    rw [up 0 (z+1),up 0 z,bin,show bin z 0=1 by rw [bin],Int.add_mul,Int.one_mul]
    simp only [basis];omega
  | succ k ih =>
    rw [up (k+1) (z+1),up (k+1) z,ih,bin,Int.add_mul,up k z (fun i => f (i+1))]
    omega

theorem translate (k z : Nat) (f : Nat → Int) :
    basis k (z+1) f =
      basis k z (fun i => f i + if i<k then f (i+1) else 0) := by
  rw [basis_add k z f (fun i => if i<k then f (i+1) else 0)]
  cases k with
  | zero => simp [basis]
  | succ k =>
    rw [pascal,up k z (fun i => if i<k+1 then f (i+1) else 0),
      if_neg (by omega : ¬ k+1 < k+1),Int.mul_zero,Int.add_zero]
    congr 1
    apply basis_eq
    intro i h;rw [if_pos (by omega)]

#print axioms Insertion.Transfer.Newton.translate
end Insertion.Transfer.Newton
