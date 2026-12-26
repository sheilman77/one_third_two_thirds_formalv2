import NOTT.IntegerPoly
import NOTT.Insertion

/- A homogeneous inequality for a smoothed hinge. The lengths and
   the shift may have any integral scale. -/
namespace Insertion.Hinge
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

def cube (t : Int) := t*t*t
def plusCube (t : Int) := cube (pos t)

theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  have h' : 0 ≤ -x := by omega
  simpa only [Int.neg_mul,Int.mul_neg,Int.neg_neg] using Int.mul_nonneg h' h'

theorem cube_nonneg {x : Int} (h : 0 ≤ x) : 0 ≤ cube x :=
  Int.mul_nonneg (square x) h

theorem strict_cube {x y : Int} (h : 0 ≤ x) (p : x < y) : cube x < cube y := by
  have n : 0 < y := by omega
  have t : 0 < y*y + y*x + x*x := by
    have a := Int.mul_pos n n
    have b := Int.mul_nonneg (Int.le_of_lt n) h
    have c := square x
    omega
  have m := Int.mul_pos (show 0 < y-x by omega) t
  rw [show (y-x)*(y*y+y*x+x*x) = cube y - cube x by unfold cube; ipoly] at m
  omega

theorem amgm3 {x y z t : Int} (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (ht : cube t ≤ 27*x*y*z) : t ≤ x+y+z := by
  have h1 := Int.mul_nonneg (square (x-y)) (show 0 ≤ x+y+7*z by omega)
  have h2 := Int.mul_nonneg (square (y-z)) (show 0 ≤ y+z+7*x by omega)
  have h3 := Int.mul_nonneg (square (z-x)) (show 0 ≤ z+x+7*y by omega)
  have p : 2*(cube (x+y+z)-27*x*y*z) =
      (x-y)*(x-y)*(x+y+7*z)+(y-z)*(y-z)*(y+z+7*x)+(z-x)*(z-x)*(z+x+7*y) := by
    unfold cube
    ipoly
  by_cases q : t ≤ x+y+z
  · exact q
  have r := strict_cube (show 0 ≤ x+y+z by omega) (show x+y+z < t by omega)
  omega


structure Good (A b c : Int) : Prop where
  unit : 0 < A
  slope : 0 ≤ b
  small : b ≤ 3*A
  intercept : 0 ≤ c
  cubic : cube b ≤ 27*A*c*c
  quadratic : b*b + 3*(b-2*c)*(b-2*c) ≤ 12*A*c

def area (m n d : Int) :=
  plusCube d - plusCube (d-m) - plusCube (d-n) + plusCube (d-m-n)

def margin (A b c m n d : Int) := A * area m n d + (c*(m+n)-b*d)*m*n

variable {A b c m n d : Int}

theorem up {u : Int} (h : 0 ≤ u) : plusCube u = cube u := by
  unfold plusCube pos
  rw [Int.max_eq_left h]

theorem down {u : Int} (h : u ≤ 0) : plusCube u = 0 := by
  unfold plusCube pos
  rw [Int.max_eq_right h]
  decide

theorem cube_flip (u : Int) : plusCube u - plusCube (-u) = cube u := by
  by_cases h : u ≤ 0
  · rw [down h,up (by omega)]
    unfold cube
    ipoly
  · rw [up (by omega),down (by omega),Int.sub_zero]

theorem reflect (A b c m n d : Int) :
    margin A b c m n d = margin A b c m n (m+n-d) +
    (3*A-b)*m*n*(2*d-m-n) := by
  have e := cube_flip d
  have f := cube_flip (d-m)
  have g := cube_flip (d-n)
  have h := cube_flip (d-m-n)
  have j : area m n d = area m n (m+n-d)+3*m*n*(2*d-m-n) := by
    unfold area
    rw [show m+n-d-m-n = -d by omega,
        show m+n-d-m = -(d-n) by omega,
        show m+n-d-n = -(d-m) by omega,
        show m+n-d = -(d-m-n) by omega]
    have k : cube d - cube (d-m) - cube (d-n) + cube (d-m-n) =
        3*m*n*(2*d-m-n) := by unfold cube; ipoly
    omega
  unfold margin
  rw [j]
  ipoly

theorem swap (A b c m n d : Int) : margin A b c m n d = margin A b c n m d := by
  unfold margin area
  rw [show d-n-m = d-m-n by omega]
  ipoly

theorem corner (g : Good A b c) (hm : 0 ≤ m) (hn : 0 ≤ n)
    (em : d ≤ m) (en : d ≤ n) : 0 ≤ margin A b c m n d := by
  unfold margin area
  rw [down (by omega : d-m ≤ 0),down (by omega : d-n ≤ 0),down (by omega : d-m-n ≤ 0)]
  by_cases hd : d ≤ 0
  · rw [down hd,Int.sub_zero,Int.sub_zero,Int.add_zero,Int.mul_zero,Int.zero_add]
    have u := Int.mul_nonneg g.intercept (show 0 ≤ m+n by omega)
    have v := Int.mul_nonpos_of_nonneg_of_nonpos g.slope hd
    exact Int.mul_nonneg (Int.mul_nonneg (by omega) hm) hn
  rw [up (by omega),Int.sub_zero,Int.sub_zero,Int.add_zero]
  have f : 0 ≤ A*cube d :=
    Int.mul_nonneg (Int.le_of_lt g.unit) (cube_nonneg (by omega))
  have y : 0 ≤ c*m*m*n := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg g.intercept hm) hm) hn
  have z : 0 ≤ c*m*n*n := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg g.intercept hm) hn) hn
  have q : cube (b*d*m*n) ≤ 27*(A*cube d)*(c*m*m*n)*(c*m*n*n) := by
    have h := Int.mul_le_mul_of_nonneg_right g.cubic (cube_nonneg
      (Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ d by omega) hm) hn))
    rw [show cube (b*d*m*n) = cube b*cube (d*m*n) by unfold cube; ipoly,
        show 27*(A*cube d)*(c*m*m*n)*(c*m*n*n) =
          27*A*c*c*cube (d*m*n) by unfold cube; ipoly]
    exact h
  have t := amgm3 f y z q
  rw [show (c*(m+n)-b*d)*m*n = c*m*m*n+c*m*n*n-b*d*m*n by ipoly]
  omega

theorem strip (g : Good A b c) (hm : 0 ≤ m)
    (em : m ≤ d) (en : d ≤ n) : 0 ≤ margin A b c m n d := by
  have j : 12*A*margin A b c m n d =
      m*((6*A*d-3*A*m-b*n)*(6*A*d-3*A*m-b*n) +
        3*((A*m-(b-2*c)*n)*(A*m-(b-2*c)*n)) +
        (12*A*c-(b*b+3*(b-2*c)*(b-2*c)))*(n*n)) := by
    unfold margin area
    rw [up (by omega : 0 ≤ d),up (by omega : 0 ≤ d-m),
        down (by omega : d-n ≤ 0),down (by omega : d-m-n ≤ 0)]
    unfold cube
    ipoly
  have e := g.quadratic
  have h : 0 ≤ 12*A*margin A b c m n d := by
    rw [j]
    exact Int.mul_nonneg hm (Int.add_nonneg
      (Int.add_nonneg (square _) (Int.mul_nonneg (by decide) (square _)))
      (Int.mul_nonneg (by omega) (square _)))
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (show (0:Int)<12 by decide) g.unit)
  rw [Int.mul_zero]
  exact h

/-- In the two-dimensional average, an arbitrary displacement of the
    kink costs at least the same linear function of the side lengths. -/
theorem all (g : Good A b c) (hm : 0 ≤ m) (hn : 0 ≤ n) (d : Int) :
    0 ≤ margin A b c m n d := by
  by_cases em : d ≤ m
  · by_cases en : d ≤ n
    · exact corner g hm hn em en
    rw [swap]
    exact strip g hn (by omega) em
  by_cases en : d ≤ n
  · exact strip g hm (by omega) en
  rw [reflect]
  have h := g.small
  exact Int.add_nonneg (corner g hm hn (by omega) (by omega))
    (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hm) hn) (by omega))

#print axioms Insertion.Hinge.all
end Insertion.Hinge
