import NOTT.Finite
import NOTT.IntegerPoly

namespace Insertion.Finite
set_option autoImplicit false
set_option maxHeartbeats 5000000
variable {α β : Type}

theorem const (xs : List α) (z : Int) : tally xs (fun _ => z) = ↑xs.length*z := by
  induction xs with
  | nil => simp [nil]
  | cons a xs ih =>
    rw [cons,ih,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul,Int.add_comm]

theorem minus (xs : List α) (f g : α → Int) :
    tally xs (fun x => f x-g x) = tally xs f - tally xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [cons,ih]; omega

theorem scale (xs : List α) (a : Int) (f : α → Int) :
    tally xs (fun x => a*f x) = a*tally xs f := by
  induction xs with
  | nil => simp [nil]
  | cons x xs ih => rw [cons,cons,ih,Int.mul_add]

theorem mono {xs : List α} {f g : α → Int} (h : ∀ a ∈ xs, f a ≤ g a) :
    tally xs f ≤ tally xs g := by
  have m := positive (xs:=xs) (f:=fun a => g a-f a)
    (by intro a ha; change 0 ≤ g a-f a; have q := h a ha; omega)
  rw [minus] at m
  omega

theorem single (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  have t : 0 ≤ -x := by omega
  simpa only [Int.neg_mul,Int.mul_neg,Int.neg_neg] using Int.mul_nonneg t t

theorem cauchy (xs : List α) (f : α → Int) :
    tally xs f * tally xs f ≤ ↑xs.length*tally xs (fun i => f i*f i) := by
  let n := (xs.length:Int)
  let t := tally xs f
  let u := tally xs (fun i => f i*f i)
  have h : 0 ≤ tally xs (fun i => (n*n)*(f i*f i) - (2*n*t)*f i + t*t) := by
    apply positive
    intro i _
    rw [show (n*n)*(f i*f i) - (2*n*t)*f i + t*t = (n*f i-t)*(n*f i-t) by ipoly]
    exact single _
  rw [plus (f:=fun i => (n*n)*(f i*f i)-(2*n*t)*f i) (g:=fun _ => t*t),
     minus _ (fun i => (n*n)*(f i*f i)) (fun i => (2*n*t)*f i),scale,scale,const] at h
  change 0 ≤ n*n*u-2*n*t*t+n*(t*t) at h
  by_cases z : xs = []
  · subst xs; simp [nil]
  have hp : 0 < n := by
    have a : xs.length ≠ 0 := fun g => z (List.length_eq_zero_iff.mp g)
    unfold n;omega
  apply Int.le_of_mul_le_mul_left _ hp
  change n*(t*t) ≤ n*(n*u)
  rw [show n*n*u-2*n*t*t+n*(t*t) = n*(n*u)-n*(t*t) by ipoly] at h
  omega

section
open Classical

noncomputable def part (xs : List α) (g : α → β) (f : α → Int) (b : β) :=
  tally xs (fun a => if g a=b then f a else 0)

theorem partition (xs : List α) {ys : List β} (d : ys.Nodup) (g : α → β)
    (h : ∀ a ∈ xs, g a ∈ ys) (f : α → Int) :
    tally xs f = tally ys (part xs g f) := by
  have a : tally xs f = tally xs (fun x => tally ys (fun y => if y=g x then f x else 0)) := by
    apply equal
    intro x hx
    rw [pick d,if_pos (h x hx)]
  rw [a,swap xs ys (fun x y => if y=g x then f x else 0)]
  apply equal
  intro y _
  unfold part
  apply equal
  intro x _
  simp only [eq_comm (a:=y)]
end

#print axioms Insertion.Finite.cauchy
end Insertion.Finite
