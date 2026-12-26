import NOTT.Raw1
/- Appendix D. Starting from the consecutive-ratio inequality for
   residual waits, derive the rounded lower bounds on the penalties
   used by every wait interval in the rectangle certificates.
   t k is the scaled expectation of the wait capped at k. -/
namespace Penalties
open Rect1 Rect1.Bridge
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

structure Wait (N U : Int) (t : Nat → Int) : Prop where
  start : t 1 = 1000000*N
  nonneg : ∀ k, 0 ≤ t k
  ratios : ∀ k, 1 ≤ k → U*(U-t (k+1)) ≤ (U-1000000*N)*(U-t k)

theorem nat_nn (a : Nat) : 0 ≤ (a:Int) := by omega

variable {N U : Int} {t : Nat → Int} {i : Nat}
variable (hn : 0 < N) (wt : Wait N U t) (hi : H ≤ i) (lo : times i N ≤ U)
include hn wt hi lo

theorem iterate (k : Nat) (hk : 1 ≤ k) :
    (i:Int)*t (k+1) ≥ (i:Int)*(1000000*N) + ((i-H:Nat):Int)*t k := by
  have h1 : 1000000 ≤ i := hi
  have small : (i:Int)*N ≤ U := lo
  have p : 0 < U := Int.lt_of_lt_of_le (Int.mul_pos (by omega) hn) small
  have v := Int.mul_le_mul_of_nonneg_left (wt.ratios k hk) (nat_nn i)
  have w := Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_right small (wt.nonneg k))
    (by decide : (0:Int) ≤ 1000000)
  rw [Int.ofNat_sub hi]
  change (i:Int)*t (k+1) ≥ (i:Int)*(1000000*N) + ((i:Int)-1000000)*t k
  apply Int.le_of_mul_le_mul_left _ p
  simp only [Int.mul_sub,Int.sub_mul,Int.mul_add,Int.add_mul,Int.mul_left_comm,
    Int.mul_comm,Int.mul_assoc] at w v ⊢
  omega

def geom (i k : Nat) := i^k - (i-H)^k

omit hn wt lo in
theorem step (k : Nat) :
    (geom i (k+1):Int) = (i^k:Nat)*((H:Int)) + ((i-H:Nat):Int)*(geom i k:Int) := by
  have a : (i-H)^k ≤ i^k := Nat.pow_le_pow_left (Nat.sub_le i H) k
  have b : (i-H)^(k+1) ≤ i^(k+1) := Nat.pow_le_pow_left (Nat.sub_le i H) (k+1)
  unfold geom
  rw [Int.ofNat_sub b,Int.ofNat_sub a]
  simp only [Nat.pow_succ,Int.natCast_mul,Int.ofNat_sub hi,Int.sub_mul,Int.mul_sub,
    Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  omega

theorem inequality (k : Nat) (hk : 1 ≤ k) :
    (geom i k:Int)*N ≤ (↑(i^(k-1):Nat):Int)*t k := by
  induction k with
  | zero => contradiction
  | succ k ih =>
    by_cases e : k = 0
    · subst k
      have f : geom i 1 = H := by
        simp only [geom,Nat.pow_one]
        omega
      rw [f,wt.start]
      simp [H]
    have a := Int.mul_le_mul_of_nonneg_left (ih (by omega)) (nat_nn (i-H))
    have b := Int.mul_le_mul_of_nonneg_left (iterate hn wt hi lo k (by omega))
      (nat_nn (i^(k-1)))
    rw [step hi,Nat.add_sub_cancel]
    have eq : i^k = i^(k-1)*i := by
      rw [←Nat.pow_succ, show (k-1).succ=k by omega]
    rw [eq]
    have hval : (H:Int) = 1000000 := rfl
    simp only [Int.natCast_mul,hval,Int.add_mul,Int.mul_add,Int.mul_comm,Int.mul_left_comm,
      Int.mul_assoc] at a b ⊢
    omega

theorem cap_bound (k : Nat) (hk : 1 ≤ k) (top : k ≤ 22) :
    (cap i k:Int)*N ≤ (↑(i^21:Nat):Int)*t k := by
  have v := Int.mul_le_mul_of_nonneg_left (inequality hn wt hi lo k hk)
    (nat_nn (i^(22-k)))
  rw [←Int.mul_assoc,←Int.natCast_mul,Nat.mul_comm (i^(22-k)),
      ←Int.mul_assoc (↑(i^(22-k):Nat):Int),←Int.natCast_mul,←Nat.pow_add,
      show 22-k+(k-1)=21 by omega] at v
  exact v
#print axioms cap_bound

omit wt lo in
theorem down (v : Nat) (Z : Int) (p : (v:Int)*N ≤ (↑(i^21:Nat):Int)*Z) :
    times (v/(100*i^21)) N ≤ Z/100 := by
  have m : 0 < i := Nat.lt_of_lt_of_le (by decide : 0 < H) hi
  have w : 0 < (↑(i^21:Nat):Int) := Int.natCast_pos.mpr (Nat.pow_pos m)
  have z := Int.mul_le_mul_of_nonneg_right
    (Int.ofNat_le.mpr (Nat.mul_div_le v (100*i^21))) (Int.le_of_lt hn)
  have b : 100*times (v/(100*i^21)) N ≤ Z := by
    apply Int.le_of_mul_le_mul_left _ w
    apply Int.le_trans _ p
    unfold times
    simp only [Int.natCast_mul,show ((100:Nat):Int)=100 from rfl,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm] at z ⊢
    exact z
  omega

omit hi lo in
theorem all :
    Penalty N U ((26*t 22+47*t 2+20*t 5)/100) c1 ∧
    Penalty N U ((20*t 22+25*t 2+20*t 5)/100) c2 ∧
    Penalty N U ((14*t 22)/100) c3 ∧
    Penalty N U ((23*t 22)/100) extra := by
  have b (i : Nat) (hi : H ≤ i) (lo : times i N ≤ U) :=
    And.intro (cap_bound hn wt hi lo 2 (by decide) (by decide))
      (And.intro (cap_bound hn wt hi lo 5 (by decide) (by decide))
        (cap_bound hn wt hi lo 22 (by decide) (by decide)))
  refine ⟨?_,?_,?_,?_⟩ <;> intro i hi lo <;> obtain ⟨q,y,z⟩ := b i hi lo
  all_goals
    simp only [c1,c2,c3,extra]
    apply down hn hi
    simp only [Int.natCast_add,Int.natCast_mul,Int.add_mul,Int.mul_add,Int.mul_assoc,
      Int.mul_left_comm (↑(i^21:Nat):Int) 26,Int.mul_left_comm (↑(i^21:Nat):Int) 47,
      Int.mul_left_comm (↑(i^21:Nat):Int) 20,Int.mul_left_comm (↑(i^21:Nat):Int) 25,
      Int.mul_left_comm (↑(i^21:Nat):Int) 14,Int.mul_left_comm (↑(i^21:Nat):Int) 23]
    omega
#print axioms all
end Penalties
