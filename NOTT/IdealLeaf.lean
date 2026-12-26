import NOTT.IdealCounts
import NOTT.FiniteMean

/- A last-element proof of the two-deletion inequality. Three
   smaller instances give a nonnegative product for each label. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

theorem scalar {h u v z b d f : Int} (hp : 0<h)
    (nn : 0 ≤ z) (b0 : 0 ≤ b) (d0 : 0 ≤ d) (f0 : 0 ≤ f)
    (s : h*b ≤ u*f) (t : h*d ≤ v*f) (r : b*d ≤ z*f) :
    h*(v*b+u*d) ≤ h*h*z+u*v*f := by
  by_cases e : f=0
  · subst f
    rw [Int.mul_zero] at s t
    have p : b ≤ 0 := Int.le_of_mul_le_mul_left (by rw [Int.mul_zero];exact s) hp
    have q : d ≤ 0 := Int.le_of_mul_le_mul_left (by rw [Int.mul_zero];exact t) hp
    rw [show b=0 by omega,show d=0 by omega,Int.mul_zero,Int.mul_zero,Int.add_zero,Int.mul_zero,
      Int.mul_zero,Int.add_zero]
    exact Int.mul_nonneg (single _) nn
  have u1 := Int.mul_nonneg (show 0 ≤ u*f-h*b by omega) (show 0 ≤ v*f-h*d by omega)
  have v1 := Int.mul_nonneg (single h) (show 0 ≤ z*f-b*d by omega)
  have g := Int.add_nonneg u1 v1
  rw [show (u*f-h*b)*(v*f-h*d)+h*h*(z*f-b*d) =
      f*(h*h*z+u*v*f)-f*(h*(v*b+u*d)) by ipoly] at g
  apply Int.le_of_mul_le_mul_left _ (show 0 < f by omega)
  omega

def Diamond (R : α → α → Prop) (E : (α → Prop) → Int) (U : α → Prop) :=
  ∀ a b, Peak R U a → Peak R U b → a ≠ b →
    E (drop U a)*E (drop U b) ≤ E U*E (drop (drop U a) b)

variable {E : (α → Prop) → Int}
namespace Counter
variable (c : Counter R A E)
include c

theorem nn (d : Below R U) (t : α) : 0 ≤ part E R U t := by
  unfold part
  split
  · rename_i q;exact Int.le_of_lt (c.pos (below_drop d q))
  · omega

theorem budget (d : Below R U) : tally A (part E R U) ≤ E U := by
  by_cases q : ∃ a, U a
  · rw [c.last d q];omega
  have t : tally A (part E R U)=0 := by
    apply Eq.trans _ (zero A)
    apply equal
    exact fun x _ => absent (fun h => q ⟨x,h⟩)
  rw [t]
  exact Int.le_of_lt (c.pos d)

theorem ratio (d : Below R U) (g : Diamond R E U) (p : Peak R U a) (n : t ≠ a) :
    E (drop U a)*part E R U t ≤ E U*part E R (drop U a) t := by
  by_cases f : Peak R U t
  · rw [active f,active (retain f n)]
    exact g a t p f (Ne.symm n)
  rw [part,if_neg f,Int.mul_zero]
  exact Int.mul_nonneg (Int.le_of_lt (c.pos d)) (c.nn (below_drop d p) _)

theorem fork (d : Below R U) (p : Peak R U a) (q : Peak R U b) (n : a ≠ b)
    (s : t ≠ a) (w : t ≠ b) (ih : ∀ i, Peak R U i → Diamond R E (drop U i)) :
    part E R (drop U a) t*part E R (drop U b) t ≤
    part E R U t*part E R (drop (drop U a) b) t := by
  have u := below_drop (below_drop d p) (retain q (Ne.symm n))
  have z := Int.mul_nonneg (c.nn d t) (c.nn u t)
  by_cases l : Peak R (drop U a) t
  case neg => rw [part,if_neg l,Int.zero_mul];exact z
  by_cases r : Peak R (drop U b) t
  case neg => rw [show part E R (drop U b) t=0 from if_neg r,Int.mul_zero];exact z
  have m : Peak R U t := by
    refine ⟨l.1.1,?_⟩
    intro y hy
    by_cases v : y=a
    · exact r.2 y ⟨hy,by rw [v];exact n⟩
    exact l.2 y ⟨hy,v⟩
  rw [active l,active r,active m,active (retain l w),commute U a t,commute U b t,
    commute (drop U a) b t,commute U a t]
  exact ih t m a b (retain p (Ne.symm s)) (retain q (Ne.symm w)) n

theorem leaf (d : Below R U) (p : Peak R U a) (q : Peak R U b) (n : a ≠ b)
    (ih : ∀ i, Peak R U i → Diamond R E (drop U i)) (t : α) :
    E (drop (drop U a) b) * (E (drop U b)*part E R (drop U a) t+
      E (drop U a)*part E R (drop U b) t) ≤
    E (drop (drop U a) b)*E (drop (drop U a) b)*part E R U t+
      E (drop U a)*E (drop U b)*part E R (drop (drop U a) b) t := by
  by_cases s : t=a
  · subst t
    rw [removed,active (retain p n),active p,absent (a:=a) (U:=drop (drop U a) b)
      (fun h => h.1.2 rfl),commute U b a]
    simp only [Int.mul_zero,Int.zero_mul,Int.zero_add,Int.add_zero,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]
    omega
  by_cases w : t=b
  · subst t
    rw [active (retain q (Ne.symm n)),removed,active q,removed]
    simp only [Int.mul_zero,Int.zero_mul,Int.zero_add,Int.add_zero,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]
    omega
  have e := below_drop d p
  have v := below_drop d q
  have f := below_drop e (retain q (Ne.symm n))
  apply scalar (c.pos f) (c.nn d t) (c.nn e t) (c.nn v t) (c.nn f t)
    (c.ratio e (ih a p) (retain q (Ne.symm n)) w) _ (c.fork d p q n s w ih)
  rw [commute U a b]
  exact c.ratio v (ih b q) (retain p n) s

#print axioms Insertion.Ideals.Counter.leaf
end Counter
end Insertion.Ideals
