import NOTT.Degree
import NOTT.Pascal

/- Binomial expansion of the actual count/cost recurrence. Words
   are kept in order. The upper degree bound works on total degree,
   so in particular a common coordinate bound is sound. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

namespace Net
variable (M : Net α) {g h : α} {gs : List α} {x y : State α} {k : Nat}

open Newton

def many (g : α) (n : Nat) (tail : List α) := List.replicate n g ++ tail

theorem copies (h : M.chain g gs) (n : Nat) : M.chain g (many g n gs) := by
  induction n with
  | zero => simpa only [many,List.replicate_zero,List.nil_append]
  | succ n ih =>
    unfold many at *
    rw [List.replicate_succ,List.cons_append,chain]
    exact ⟨M.refl _,ih⟩

theorem formula {p : Nat} (e : M.Level p x) (m : M.size M.last+1 ≤ p+k)
    (h : M.chain g gs) (n : Nat) :
    M.read (many g n gs) x =
    basis k n (fun i => M.read gs (M.product (List.replicate i g) x)) := by
  induction n generalizing p k x with
  | zero => rw [atZero];rfl
  | succ n ih =>
    rw [show many g (n+1) gs=g::many g n gs by
      simp only [many,List.replicate_succ,List.cons_append]]
    rw [M.split (M.copies h _)]
    cases k with
    | zero =>
      rw [M.vanish (M.raise _ e) (by omega),Int.add_zero,ih e m]
      rfl
    | succ k =>
      rw [pascal,ih e m,ih (M.raise g e) (show M.size M.last+1 ≤ p+1+k by omega)]
      simp only [List.replicate_succ,product]

def stretch : List α → List Nat → List α
  | a::as,t::ts => many a t (stretch as ts)
  | _,_ => []

theorem nested {z : List Nat} (h : M.chain g gs) : M.chain g (stretch gs z) := by
  induction gs generalizing g z with
  | nil => simp [stretch,chain]
  | cons a gs ih =>
    rw [chain] at h
    cases z with
    | nil => simp [stretch,chain]
    | cons t ts => rw [stretch];exact M.weaken h.1 (M.copies (ih h.2) _)

theorem product_append (u v : List α) (x : State α) :
    M.product (u++v) x=M.product v (M.product u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons a u ih => rw [List.cons_append,product,product,ih]

def coefficients (gs : List α) (x : State α) : Coeff :=
  fun is => (M.product (stretch gs is) x).cost M.last

theorem length_stretch (gs : List α) (z : List Nat) (l : z.length=gs.length) :
    (stretch gs z).length=z.sum := by
  induction gs generalizing z with
  | nil => cases z <;> simp_all [stretch]
  | cons a gs ih =>
    cases z with
    | nil => simp at l
    | cons n z =>
      simp only [List.length_cons,Nat.succ.injEq] at l
      simp only [stretch,many,List.length_append,List.length_replicate,List.sum_cons,ih z l]

theorem degree_bound {is : List Nat} (l : is.length=gs.length)
    (d : M.size M.last+1 < is.sum) : M.coefficients gs x is=0 := by
  have t := M.truncate (gs:=stretch gs is) (by rw [length_stretch gs is l];exact d) x []
  exact t

theorem expansion (x : State α) (z : List Nat) (l : z.length=gs.length) (h : M.chain g gs) :
    M.read (stretch gs z) x=eval (M.size M.last+1) z (M.coefficients gs x) := by
  induction gs generalizing g x z with
  | nil =>
    cases z with
    | nil => rfl
    | cons => simp at l
  | cons a gs ih =>
    rw [chain] at h
    cases z with
    | nil => simp at l
    | cons n z =>
      simp only [List.length_cons,Nat.succ.injEq] at l
      rw [stretch,eval,M.formula (M.level_start x)
        (show M.size M.last+1 ≤ 0+(M.size M.last+1) by omega) (M.nested h.2)]
      apply basis_eq
      intro i hi
      rw [ih _ _ l h.2]
      simp only [coefficients,stretch,many,product_append]
      rfl

theorem polynomial (h : M.chain g gs)
    (p : Proof (M.size M.last+1) gs.length (M.coefficients gs x))
    (z : List Nat) (l : z.length=gs.length) : 0 ≤ M.read (stretch gs z) x := by
  rw [M.expansion x z l h]
  exact sound p z l

#print axioms Insertion.Transfer.Net.degree_bound
#print axioms Insertion.Transfer.Net.expansion
#print axioms Insertion.Transfer.Net.polynomial
end Net
end
end Insertion.Transfer
