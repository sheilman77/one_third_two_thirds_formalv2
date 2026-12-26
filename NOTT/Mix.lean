import NOTT.Forward

/- Apply the shift estimates for the two consecutive integers bracketing
   .621 ell + .225. Here X = Gamma*N - d*L and A = 100000*N^2 + E*L.
   S is 10^6*N, while E/S is the parameter ell. -/
namespace Forward
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 12000

def Shift (S E X A L : Int) (k : Nat) :=
  10000*E^k*(X+(k:Int)*S*L) ≤ 3337*(E+S)^k*A

theorem choose {S E : Int} (hs : 0 < S) (he : S ≤ E)
    (bound : 621*E+225*S < 259*(1000*S)) :
    ∃ n : Nat, n ≤ 258 ∧ 0 ≤ 621*E+225*S-1000*(n:Int)*S ∧
      621*E+225*S-1000*(n:Int)*S ≤ 1000*S := by
  let d := 1000*S
  let u := 621*E+225*S
  have hd : 0 < d := by unfold d; omega
  have hu : 0 ≤ u := by unfold u; omega
  have div := Int.ediv_nonneg hu (Int.le_of_lt hd)
  have r := Int.emod_nonneg u (Int.ne_of_gt hd)
  have t := Int.emod_lt_of_pos u hd
  have z := Int.mul_ediv_add_emod u d
  have top : u/d < 259 := by
    have v : u < 259*d := bound
    by_cases b : u/d < 259
    · exact b
    · have q := Int.mul_le_mul_of_nonneg_left (show 259 ≤ u/d by omega) (Int.le_of_lt hd)
      rw [Int.mul_comm d 259] at q
      omega
  refine ⟨(u/d).toNat,by omega,?_⟩
  rw [Int.toNat_of_nonneg div,Int.mul_right_comm 1000 (u/d) S]
  change 0 ≤ u-d*(u/d) ∧ u-d*(u/d) ≤ d
  omega

theorem mix {S E X A L R : Int} {n : Nat}
    (hs : 0 < S) (he : S ≤ E) (ha : 0 ≤ A) (hn : n ≤ 258)
    (hr : R = 621*E+225*S-1000*(n:Int)*S) (lo : 0 ≤ R) (high : R ≤ 1000*S)
    (p : Shift S E X A L n) (q : Shift S E X A L (n+1)) :
    1000*X+(621*E+225*S)*L ≤ 621*A := by
  let P := 1000*S-R
  have ep : 0 < E := by omega
  have hp : 0 ≤ P := by unfold P; omega
  have lin : P*(X+(n:Int)*S*L) + R*(X+((n:Int)+1)*S*L) =
      S*(1000*X+(621*E+225*S)*L) := by
    have f : P+R = 1000*S := by unfold P; omega
    have g : P*(n:Int)+R*((n:Int)+1) = 621*E+225*S := by
      rw [Int.mul_add R,Int.mul_one,←Int.add_assoc,←Int.add_mul,f]
      rw [Int.mul_right_comm 1000 S]
      omega
    rw [Int.mul_add P,Int.mul_add R,
        show P*X+P*((n:Int)*S*L)+(R*X+R*(((n:Int)+1)*S*L)) =
          (P+R)*X + (P*(n:Int)+R*((n:Int)+1))*(S*L) by
            simp only [Int.add_mul,Int.mul_assoc]; omega,f,g]
    rw [Int.mul_add S]
    simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]
  have avg : P*E + R*(E+S) = S*Y n E S := by
    have coef : S*(E*1621) = S*(E*1000)+S*(E*621) := by
      rw [←Int.mul_add,←Int.mul_add]; rfl
    unfold P Y
    rw [Int.mul_add R,Int.sub_mul,←Int.add_assoc,Int.sub_add_cancel,hr]
    simp only [Int.mul_add,Int.mul_sub,Int.add_mul,Int.sub_mul,Int.mul_comm,
      Int.mul_left_comm,Int.mul_assoc]
    omega
  have a : (E^(n+1)*S)*(10000*(1000*X+(621*E+225*S)*L)) ≤
      (3337*(E+S)^n*Y n E S)*(S*A) := by
    have first := Int.mul_le_mul_of_nonneg_left p (Int.mul_nonneg hp (Int.le_of_lt ep))
    have next := Int.mul_le_mul_of_nonneg_left q lo
    have t := Int.add_le_add first next
    have left : E^(n+1)*10000*(S*(1000*X+(621*E+225*S)*L)) ≤
        3337*(E+S)^n*A*(S*Y n E S) := by
      rw [←lin,←avg,Int.mul_add (E^(n+1)*10000),Int.mul_add (3337*(E+S)^n*A)]
      simp only [Int.pow_succ,Int.natCast_succ,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at t ⊢
      exact t
    simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at left ⊢
    exact left
  have b := Int.mul_le_mul_of_nonneg_right (estimate n hn hs he) (Int.mul_nonneg (Int.le_of_lt hs) ha)
  have c := Int.le_trans a b
  rw [show 6210000*E^(n+1)*(S*A) = E^(n+1)*S*(6210000*A) by
    simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]] at c
  have u := Int.le_of_mul_le_mul_left c (Int.mul_pos (positive ep (n+1)) hs)
  omega

#print axioms choose
#print axioms mix
end Forward
