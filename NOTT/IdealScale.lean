import NOTT.IdealLast

/- One common denominator for all ideals, of any sizes. These
   multipliers quantify over natural numbers and are never evaluated. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

def base : Nat → Int
  | 0 => 1
  | n+1 => base n*(↑n+1)

theorem base_pos (n : Nat) : 0 < base n := by
  induction n with
  | zero => decide
  | succ n ih => rw [base];exact Int.mul_pos ih (by omega)

theorem base_div {n : Nat} {c : Int} (h : 0<c) (d : c ≤ ↑n) : c ∣ base n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [base]
    by_cases v : c=↑n+1
    · rw [←v,Int.mul_comm];exact Int.dvd_mul_right _ _
    exact Int.dvd_trans (ih (by omega)) (Int.dvd_mul_right _ _)

def m (L : List (α → Int)) := ↑L.length*base L.length

noncomputable def prob (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) (x : α) : Int :=
  ↑L.length*((base L.length/number R A L H)*part (number R A L) R H x)

theorem divides (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (H : α → Prop) (x : α) : (↑L.length:Int) ∣ prob R A L H x :=
  Int.dvd_mul_right _ _

namespace World
variable (w : World R A K L)
include w

theorem law (d : Below R H) (x : α) :
    number R A L H*prob R A L H x=m L*part (number R A L) R H x := by
  have v := Int.mul_ediv_cancel' (base_div (w.pos d) (w.bound d))
  rw [prob,m,Int.mul_left_comm,←Int.mul_assoc (number R A L H),v,Int.mul_assoc]

omit w in
theorem m_nn (L : List (α → Int)) : 0 ≤ m L :=
  Int.mul_nonneg (Int.ofNat_nonneg _) (Int.le_of_lt (base_pos _))

theorem positive (d : Below R H) (x : α) : 0 ≤ prob R A L H x := by
  apply Int.le_of_mul_le_mul_left _ (w.pos d)
  rw [Int.mul_zero,w.law d]
  exact Int.mul_nonneg (m_nn _) (w.counter.nn d _)

theorem flag (d : Below R H) (h : ¬H a) : prob R A L H a=0 := by
  have := w.positive d a
  have t := w.law d a
  rw [absent h,Int.mul_zero] at t
  have e := Int.le_of_mul_le_mul_left
    (show number R A L H*prob R A L H a ≤ number R A L H*0 by rw [t,Int.mul_zero];omega)
    (w.pos d)
  omega

theorem monotone (d : Below R U) (e : Below R H) (s : Sub H U) (k : H a) :
    prob R A L U a ≤ prob R A L H a := by
  have q := Int.mul_le_mul_of_nonneg_left (w.counter.monotone d e s k) (m_nn L)
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (w.pos e) (w.pos d))
  rw [Int.mul_assoc,w.law d,Int.mul_left_comm (number R A L H),Int.mul_comm _ (number R A L U),
      Int.mul_assoc (number R A L U),w.law e,Int.mul_left_comm (number R A L U)]
  exact q

theorem sum (d : Below R H) :
    number R A L H*tally A (prob R A L H) =
    m L*tally A (part (number R A L) R H) := by
  rw [←scale,←scale]
  apply equal
  exact fun x _ => w.law d x

theorem norm (d : Below R H) (t : ∃ x, H x) : tally A (prob R A L H)=m L := by
  have h := w.sum d
  rw [w.counter.last d t,Int.mul_comm (m L)] at h
  exact Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (w.pos d)) h

theorem pool (d : Below R H) : tally A (prob R A L H) ≤ m L := by
  apply Int.le_of_mul_le_mul_left _ (w.pos d)
  rw [w.sum d,Int.mul_comm _ (m L)]
  exact Int.mul_le_mul_of_nonneg_left (w.counter.budget d) (m_nn _)

#print axioms Insertion.Ideals.World.monotone
#print axioms Insertion.Ideals.World.norm
end World
end Insertion.Ideals
