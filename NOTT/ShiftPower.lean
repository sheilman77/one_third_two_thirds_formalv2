import NOTT.Shortfall
import NOTT.Mix

/- Forward shifts from the integer distribution. S is the unit
   10^6*N of the ledger. E/S=P/b. -/
namespace Insertion.Push
open Law
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000
variable {q : Law} {E S C X B A : Int} {k : Nat}

theorem pow_nn {a : Int} (h : 0 ≤ a) (m : Nat) : 0 ≤ a^m := by
  induction m with
  | zero => rw [Int.pow_zero];decide
  | succ m ih => rw [Int.pow_succ];exact Int.mul_nonneg ih h

structure Rate (q : Law) (E S : Int) : Prop where
  setup : q.Setup
  exact : q.b*E=S*q.P
  en : 0 ≤ E
  sn : 0 ≤ S

namespace Rate
variable (r : Rate q E S)
include r

theorem step (n : Nat) : E*q.cdf (↑n+1) ≤ (E+S)*q.cdf ↑n := by
  have t := Int.mul_le_mul_of_nonneg_left (cdf_growth r.setup n) r.sn
  apply Int.le_of_mul_le_mul_left _ r.setup.pos
  rw [←Int.mul_assoc,r.exact,←Int.mul_assoc q.b (E+S),Int.mul_add q.b E S,
    r.exact,Int.mul_comm q.b S,←Int.mul_add S,Int.mul_assoc,Int.mul_assoc]
  exact t

theorem start : S*q.short 0 ≤ E*q.P := by
  rw [short_zero]
  apply Int.le_of_mul_le_mul_left _ r.setup.pos
  rw [Int.mul_left_comm,←Int.mul_assoc q.b E,r.exact,Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left (initial r.setup) r.sn

theorem iterate (k : Nat) :
    E^k*q.cdf ↑k ≤ (E+S)^k*q.P ∧
    E^k*(S*q.short ↑k) ≤ (E+S)^k*(E*q.P) := by
  induction k with
  | zero =>
    simp only [Int.pow_zero,Int.one_mul,Int.natCast_zero,cdf_zero r.setup]
    exact ⟨Int.le_refl _,r.start⟩
  | succ k ih =>
    have z := pow_nn r.en k
    rw [Int.pow_succ,Int.pow_succ,Int.natCast_succ]
    constructor
    · have a := Int.mul_le_mul_of_nonneg_left (r.step k) z
      rw [Int.mul_left_comm (E^k) (E+S)] at a
      rw [Int.mul_assoc,Int.mul_right_comm ((E+S)^k),Int.mul_comm _ (E+S)]
      exact Int.le_trans a (Int.mul_le_mul_of_nonneg_left ih.1 (Int.add_nonneg r.en r.sn))
    · have a := Int.mul_le_mul_of_nonneg_left ih.2 r.en
      have b := Int.mul_le_mul_of_nonneg_left ih.1 (Int.mul_nonneg r.en r.sn)
      rw [short_step,show E^k*E*(S*(q.short ↑k+q.cdf ↑k)) =
          E*(E^k*(S*q.short ↑k))+E*S*(E^k*q.cdf ↑k) by ipoly,
        show (E+S)^k*(E+S)*(E*q.P) =
          E*((E+S)^k*(E*q.P))+E*S*((E+S)^k*q.P) by ipoly]
      exact Int.add_le_add a b

theorem forward (k : Nat) (n : 0 ≤ A) (l : 0 ≤ B) (p : 0 < q.S)
    (cost : q.S*(X+↑k*S*B) ≤ A*q.cdf ↑k+S*B*q.short ↑k) :
    Forward.Shift S E X (A+E*B) B k := by
  obtain ⟨i,j⟩ := r.iterate k
  have a := Int.mul_le_mul_of_nonneg_left i n
  have b := Int.mul_le_mul_of_nonneg_left j l
  have c := Int.mul_le_mul_of_nonneg_left cost (pow_nn r.en k)
  rw [show E^k*(A*q.cdf ↑k+S*B*q.short ↑k)=A*(E^k*q.cdf ↑k)+B*(E^k*(S*q.short ↑k)) by ipoly] at c
  have e := Int.le_trans c (Int.add_le_add a b)
  have t := Int.mul_le_mul_of_nonneg_left e (show (0:Int) ≤ 10000 by decide)
  have u := Int.mul_le_mul_of_nonneg_left r.setup.rare
    (Int.mul_nonneg (pow_nn (Int.add_nonneg r.en r.sn) k) (Int.add_nonneg n (Int.mul_nonneg r.en l)))
  rw [show 10000*(A*((E+S)^k*q.P)+B*((E+S)^k*(E*q.P))) =
    (E+S)^k*(A+E*B)*(10000*q.P) by ipoly] at t
  have m := Int.le_trans t u
  unfold Forward.Shift
  apply Int.le_of_mul_le_mul_left _ p
  rw [show q.S*(10000*E^k*(X+↑k*S*B))=10000*(E^k*(q.S*(X+↑k*S*B))) by ipoly,
      show q.S*(3337*(E+S)^k*(A+E*B))=(E+S)^k*(A+E*B)*(3337*q.S) by ipoly]
  exact m

#print axioms Insertion.Push.Rate.forward
end Rate
end Insertion.Push
