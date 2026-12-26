import Lean
/- Appendix B.2. The displacement bound D ≤ 20 gives d ≤ 41, hence
   0 ≤ floor(.621 ell + .225) ≤ 258. One finite family of integer
   inequalities and a power tangent replace the calculus estimate.
   The denominator S for distances is 10^6*N. -/
namespace Forward
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 15000

def test (n : Nat) : Bool :=
  decide (3337*n^n*(1000*(n+1)+396)^(n+1) ≤
    6210000*(n+1)^(n+1)*(1000*n-225)^n)

theorem prices : (List.range 258).all (fun j => test (j+1)) = true := by decide +kernel
#print axioms prices

theorem nn (a : Nat) : 0 ≤ (a:Int) := by omega
theorem power {x : Int} (h : 0 ≤ x) (m : Nat) : 0 ≤ x^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Int.pow_succ]
    exact Int.mul_nonneg ih h

theorem positive {x : Int} (h : 0 < x) (m : Nat) : 0 < x^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Int.pow_succ]
    exact Int.mul_pos ih h

theorem sq (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have ne : 0 ≤ -x := by omega
    simpa only [Int.neg_mul,Int.mul_neg,Int.neg_neg] using Int.mul_nonneg ne ne

/-- The two-value weighted arithmetic-geometric mean inequality. -/
theorem tangent (n : Nat) {b z : Int} (hb : 0 ≤ b) (hz : 0 ≤ z) :
    z^n * (((n:Int)+1)*b - (n:Int)*z) ≤ b^(n+1) := by
  induction n with
  | zero => simp [Int.pow_succ]
  | succ n ih =>
    have a := Int.mul_le_mul_of_nonneg_left ih hb
    have w := Int.mul_nonneg (Int.mul_nonneg (power hz n) (show 0 ≤ (n:Int)+1 by omega))
      (sq (b-z))
    rw [Int.pow_succ b (n+1),Int.pow_succ z n,Int.natCast_succ]
    simp only [Int.sub_mul,Int.mul_sub,Int.add_mul,Int.mul_add,Int.one_mul,Int.mul_one,
      Int.mul_left_comm,Int.mul_comm,Int.mul_assoc] at a w ⊢
    omega

theorem mul_pow (x y : Int) (m : Nat) : (x*y)^m = x^m*y^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Int.pow_succ,Int.pow_succ x,Int.pow_succ y,ih]
    simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]

theorem arithmetic (n : Nat) (hn : 1 ≤ n) (top : n ≤ 258) :
    3337*(n:Int)^n*(1000*((n:Int)+1)+396)^(n+1) ≤
    6210000*((n:Int)+1)^(n+1)*(1000*(n:Int)-225)^n := by
  have t := List.all_eq_true.mp prices (n-1) (List.mem_range.mpr (by omega))
  rw [Nat.sub_add_cancel hn] at t
  unfold test at t
  have a := Int.ofNat_le.mpr (of_decide_eq_true t)
  simp only [Int.natCast_mul,Int.natCast_pow,Int.natCast_add,Int.ofNat_sub (by omega :
    225 ≤ 1000*n)] at a
  exact a

#print axioms tangent
#print axioms arithmetic

def Y (n : Nat) (E S : Int) := 1621*E-(1000*(n:Int)-225)*S

theorem maximum (n : Nat) (hn : 1 ≤ n) {E S : Int} (he : 0 < E) (hs : 0 < S) :
    (n:Int) * ((n:Int)+1)^(n+1) * (1000*(n:Int)-225)^n * ((E+S)^n*Y n E S) ≤
    (n:Int) * (n:Int)^n * (1000*((n:Int)+1)+396)^(n+1) * E^(n+1) := by
  let z := ((n:Int)+1)*(1000*(n:Int)-225)*(E+S)
  let b := (n:Int)*(1000*((n:Int)+1)+396)*E
  have hz : 0 ≤ z := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hb : 0 ≤ b := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have eq : ((n:Int)+1)*b - (n:Int)*z = (n:Int)*((n:Int)+1)*Y n E S := by
    have id : (1000*((n:Int)+1)+396)*E - (1000*(n:Int)-225)*(E+S) = Y n E S := by
      unfold Y
      simp only [Int.sub_mul,Int.mul_sub,Int.add_mul,Int.mul_add,Int.one_mul,Int.mul_one,Int.mul_assoc]
      omega
    rw [←id,Int.mul_sub ((n:Int)*((n:Int)+1))]
    unfold b z
    simp only [Int.mul_left_comm,Int.mul_comm,Int.mul_assoc]
  have v := tangent n hb hz
  rw [eq] at v
  unfold b z at v
  simp only [mul_pow] at v
  rw [Int.pow_succ (n:Int) n] at v
  rw [Int.pow_succ ((n:Int)+1) n]
  simp only [Int.mul_left_comm,Int.mul_comm,Int.mul_assoc] at v ⊢
  exact v

theorem estimate (n : Nat) (top : n ≤ 258) {E S : Int} (hs : 0 < S) (he : S ≤ E) :
    3337 * (E+S)^n * Y n E S ≤ 6210000 * E^(n+1) := by
  by_cases q : n = 0
  · subst n
    simp only [Y,Int.natCast_zero,Int.pow_succ,Int.pow_zero,Int.mul_one,Int.one_mul,
      Int.mul_zero,Int.zero_sub,Int.neg_mul]
    omega
  have hn : 1 ≤ n := by omega
  have v := Int.mul_le_mul_of_nonneg_left (maximum n hn (by omega : 0 < E) hs)
    (by decide : (0:Int) ≤ 3337)
  have b := Int.mul_le_mul_of_nonneg_left (arithmetic n hn top)
    (Int.mul_nonneg (nn n) (power (show 0 ≤ E by omega) (n+1)))
  have p : 0 < (n:Int)*((n:Int)+1)^(n+1)*(1000*(n:Int)-225)^n :=
    Int.mul_pos (Int.mul_pos (by omega) (positive (by omega) _)) (positive (by omega) _)
  apply Int.le_of_mul_le_mul_left _ p
  simp only [Int.mul_left_comm,Int.mul_comm,Int.mul_assoc] at v b ⊢
  exact Int.le_trans v b
#print axioms estimate
end Forward
