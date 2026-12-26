import Lean

/- A finite upper estimate for the initial range. Replaces an integral
   of 1/t by the minimum of 28 affine functions. Points are in millionths.
   R is the sum of the unshifted contributions minus twice M, with
   M = 100000*N^2. X is the smaller of the current span and W. -/
namespace Initial
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

def level (i : Nat) : Int := ([660000,825000,1031250,1289062,1611327,2014158,2517697,3147121,3933901,4917376,6146720,7683400,9604250,12005312,15006640,18758300,23447875,29309843,36637303,45796628,57245785,71557231,89446538,111808172,139760215,174700268,218375335,250000000] : List Int)[i]?.getD 0

theorem steps : (List.range 27).all (fun i => decide
    (0 < level (i+1) ∧ 4*level (i+1) ≤ 5*level i)) = true := by decide +kernel

def Line (b M R X : Int) (i : Nat) :=
  b*(36*R+(100-25*(i:Int))*M) ≤ 100*M*X

/-- To improve the estimate at a breakpoint bigger than X, use the
    preceding line. The factor 5/4 makes this implication exact. -/
theorem cross {b c M R X : Int} {i : Nat} (hm : 0 ≤ M) (hx : 0 ≤ X)
    (above : X ≤ c) (hc : 0 ≤ c) (growth : 4*c ≤ 5*b)
    (p : Line b M R X i) : Line c M R X (i+1) := by
  let A := 36*R+(100-25*(i:Int))*M
  change b*A ≤ 100*M*X at p
  unfold Line
  rw [Int.natCast_succ,show 36*R+(100-25*((i:Int)+1))*M = A-25*M by
    unfold A; simp only [Int.mul_add,Int.sub_mul,Int.add_mul,Int.mul_one,Int.mul_assoc]; omega]
  by_cases neg : A-25*M ≤ 0
  · exact Int.le_trans (Int.mul_nonpos_of_nonneg_of_nonpos hc neg)
      (Int.mul_nonneg (by omega) hx)
  have a := Int.mul_le_mul_of_nonneg_right growth (show 0 ≤ A-25*M by omega)
  have f := Int.mul_le_mul_of_nonneg_right (show 4*X ≤ 5*b by omega) hm
  rw [Int.mul_assoc,Int.mul_comm X M] at f
  simp only [Int.mul_sub,Int.mul_assoc,Int.mul_left_comm c 25,Int.mul_left_comm b 25] at a p f ⊢
  omega

theorem family {N M R X : Int} (hp : 0 < N) (hm : 0 ≤ M) (hx : 660000*N ≤ X)
    (started : ∀ i, i ≤ 27 → level i*N ≤ X → Line (level i*N) M R X i) :
    ∀ i, i ≤ 27 → Line (level i*N) M R X i := by
  intro i bound
  induction i with
  | zero => exact started _ bound hx
  | succ i ih =>
    by_cases q : level (i+1)*N ≤ X
    · exact started _ bound q
    have z := List.all_eq_true.mp steps i (List.mem_range.mpr (by omega))
    have v : 0 < level (i+1) ∧ 4*level (i+1) ≤ 5*level i := of_decide_eq_true z
    have g := Int.mul_le_mul_of_nonneg_right v.2 (Int.le_of_lt hp)
    rw [Int.mul_assoc,Int.mul_assoc] at g
    exact cross hm (by omega) (by omega) (by omega) g (ih (by omega))

theorem advance {b M R X Y f : Int} {i : Nat} (hm : 0 ≤ M) (hb : 0 ≤ b)
    (le : b ≤ Y) (inc : X ≤ Y) (p : Line b M R X i)
    (cost : 36*Y*f ≤ 100*M*(Y-X)) : Line b M (R+f) Y i := by
  have s : 36*b*f ≤ 100*M*(Y-X) := by
    by_cases neg : f ≤ 0
    · exact Int.le_trans (Int.mul_nonpos_of_nonneg_of_nonpos (by omega) neg)
        (Int.mul_nonneg (by omega) (by omega))
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right (by omega : 36*b ≤ 36*Y) (by omega)) cost
  unfold Line at p ⊢
  simp only [Int.mul_add,Int.mul_sub,Int.mul_assoc,Int.mul_left_comm b 36] at s p ⊢
  omega

#print axioms family
#print axioms advance

theorem positive {N : Int} (hn : 0 < N) {i : Nat} (hi : i ≤ 27) : 0 < level i*N := by
  apply Int.mul_pos _ hn
  cases i with
  | zero => decide
  | succ i =>
    have z := List.all_eq_true.mp steps i (List.mem_range.mpr (by omega))
    exact (show 0 < level (i+1) ∧ 4*level (i+1) ≤ 5*level i from of_decide_eq_true z).1

theorem start {N M R X : Int} (hp : 0 < N) (hm : 0 ≤ M)
    (hr : R ≤ 0) (hx : 660000*N ≤ X) :
    ∀ i, i ≤ 27 → Line (level i*N) M R X i := by
  apply family hp hm hx
  intro i hi p
  have b := positive hp hi
  have z := Int.mul_nonneg (show 0 ≤ 25*(i:Int) by omega) hm
  have t : 36*R+(100-25*(i:Int))*M ≤ 100*M := by rw [Int.sub_mul]; omega
  have a := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt b)
  apply Int.le_trans a
  rw [Int.mul_comm (level i*N)]
  exact Int.mul_le_mul_of_nonneg_left p (by omega)

theorem square (x : Int) : 0 ≤ x*x := by
  by_cases p : 0 ≤ x
  · exact Int.mul_nonneg p p
  · have n : 0 ≤ -x := by omega
    simpa only [Int.neg_mul,Int.mul_neg,Int.neg_neg] using Int.mul_nonneg n n

/-- The two elementary bounds imply 4*T*f ≤ M*U at a positive span. -/
theorem charge {G T U L M : Int} (hm : 0 ≤ M) (ht : 0 ≤ T) (hu : 0 < U)
    (hl : 0 ≤ L) (g : G ≤ M) (l : G ≤ U*L) : 4*T*(G-T*L) ≤ M*U := by
  by_cases high : U ≤ T
  · have y := Int.mul_le_mul_of_nonneg_right high hl
    exact Int.le_trans (Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega))
        (Int.mul_nonneg hm (Int.le_of_lt hu))
  have a := Int.mul_le_mul_of_nonneg_left l ht
  have b := Int.mul_le_mul_of_nonneg_left g (show 0 ≤ U-T by omega)
  have p : U*(G-T*L) ≤ M*(U-T) := by
    simp only [Int.mul_sub,Int.sub_mul,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at a b ⊢
    omega
  have c : 4*T*(U-T) ≤ U*U := by
    have d := square (U-2*T)
    simp only [Int.mul_sub,Int.sub_mul,Int.mul_assoc,Int.mul_left_comm U 2,Int.mul_left_comm T 2,
      Int.mul_comm T U,Int.mul_left_comm T U] at d ⊢
    omega
  have d := Int.mul_le_mul_of_nonneg_left p (show 0 ≤ 4*T by omega)
  have e := Int.mul_le_mul_of_nonneg_left c hm
  apply Int.le_of_mul_le_mul_left _ hu
  simp only [Int.mul_left_comm,Int.mul_comm,Int.mul_assoc] at d e ⊢
  exact Int.le_trans d e

theorem clipped {G T U L M W X : Int} (hm : 0 ≤ M) (ht : 0 ≤ T) (hu : 0 < U)
    (hl : 0 ≤ L) (g : G ≤ M) (l : G ≤ U*L) (uw : U ≤ W)
    (cap : X ≤ W) (ratio : 9*U ≤ 100*(T-X)) :
    36*min T W*(G-T*L) ≤ 100*M*(min T W-X) := by
  by_cases e : T ≤ W
  · rw [Int.min_eq_left e]
    have a := charge hm ht hu hl g l
    have b := Int.mul_le_mul_of_nonneg_left ratio hm
    rw [Int.mul_left_comm M 9,Int.mul_left_comm M 100] at b
    simp only [Int.mul_assoc] at a ⊢
    omega
  · rw [Int.min_eq_right (by omega : W ≤ T)]
    have z := Int.mul_le_mul_of_nonneg_right (show U ≤ T by omega) hl
    exact Int.le_trans (Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega))
      (Int.mul_nonneg (by omega) (by omega))
#print axioms clipped
end Initial
