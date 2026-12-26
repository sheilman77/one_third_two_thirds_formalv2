import NOTT.ComparisonScale
set_option backward.isDefEq.respectTransparency false

/- A and B count starts 1 and 2. U,V,W count 12,13,14. P counts
   124 (also 142). All inequalities are homogeneous in these counts. -/
namespace Insertion.Twins
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 32000
variable {A B U V W P : Int}

def R (B U : Int) := B*B+3*U*B-2*U*U
def Z (A B U : Int) := A*B+R B U
def Y (A U W P : Int) := A*P-U*W

structure Facts (A B U V W P : Int) : Prop where
  left : 0<A
  right : 0<B
  u : 0<U
  v : 0<V
  w : 0<W
  total : A=U+V+W
  flip : U≤B
  bound : 10000*B≤3337*(A+B)
  persist : 0≤Y A U W P
  family : 10000*(U*B*W+R B U*P)≤3337*(A+B)*(U*B)
  short : 10000*(A*V+V*W)≤3337*(A+B)*A
  third : 10000*V*(A*A+2*A*W-V*W-A*P)≤3337*(A+B)*(A*A)

namespace Facts
variable (f : Facts A B U V W P)
include f

theorem ratio : 1000*B≤501*A ∧ 3337*(A+B)≤5010*A := by
  have := f.bound
  have := f.left
  omega

theorem rbound : 2*U*B≤R B U ∧ B*B≤R B U := by
  have p := f.u
  have l := f.flip
  have q := Int.mul_nonneg (show 0≤B-U by omega) (show 0≤B+2*U by omega)
  have t := Int.mul_nonneg (show 0≤3*B-2*U by omega) (Int.le_of_lt p)
  rw [show (B-U)*(B+2*U)=R B U-2*U*B by unfold R;ipoly] at q
  rw [show (3*B-2*U)*U=R B U-B*B by unfold R;ipoly] at t
  omega

theorem reduced :
    10000*(Z A B U*W*U+R B U*Y A U W P)≤3337*(A+B)*(A*B)*U := by
  rw [show Z A B U*W*U+R B U*Y A U W P=A*(U*B*W+R B U*P) by unfold Z Y;ipoly,
    show 3337*(A+B)*(A*B)*U=A*(3337*(A+B)*(U*B)) by ipoly,Int.mul_left_comm]
  exact Int.mul_le_mul_of_nonneg_left f.family (Int.le_of_lt f.left)

theorem wbound : 10000*W≤3337*A := by
  have y := Int.mul_nonneg (Int.le_trans (Int.mul_nonneg (Int.le_of_lt f.right)
    (Int.le_of_lt f.right)) f.rbound.2) f.persist
  have z := Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_right
    (show (A+B)*B≤Z A B U by rw [Int.add_mul,Z];have := f.rbound.2;omega)
    (Int.le_of_lt f.w)) (Int.le_of_lt f.u)
  have t := f.reduced
  apply Int.le_of_mul_le_mul_right _ (Int.mul_pos
    (Int.mul_pos (Int.add_pos f.left f.right) f.right) f.u)
  rw [show 10000*W*((A+B)*B*U)=10000*((A+B)*B*W*U) by ipoly,
    show 3337*A*((A+B)*B*U)=3337*(A+B)*(A*B)*U by ipoly]
  omega

omit f in
theorem product_upper {x y a b : Int} (l : 0≤x) (r : 0≤y) (p : x≤a) (q : y≤b) :
    x*y≤a*b :=
  Int.le_trans (Int.mul_le_mul_of_nonneg_right p r)
    (Int.mul_le_mul_of_nonneg_left q (Int.le_trans l p))

theorem coarse (h : 1000*U≤372*A) : 290*A<1000*U ∧ 200*A<1000*W ∧ 1000*V≤510*A := by
  have a := f.left
  have b := f.u
  have c := f.w
  have z := f.wbound
  have u := Int.le_trans f.short (Int.mul_le_mul_of_nonneg_right f.ratio.2 (Int.le_of_lt a))
  have nn := Int.mul_pos a a
  have q : ∀ s t : Int, 1000*U≤s*A → 1000*W≤t*A →
      (1000*s+s*t+t*t)*(A*A)≥499000*(A*A) := by
    intro s t x y
    have i := Int.mul_le_mul_of_nonneg_right x (Int.le_of_lt a)
    have j := product_upper (by omega) (by omega) x y
    have k := product_upper (by omega) (by omega) y y
    have r : 1000000*(A*A)≤501000*(A*A)+1000*(1000*U*A)+1000*U*(1000*W)+1000*W*(1000*W) := by
      have e : V=A-U-W := by have := f.total;omega
      rw [e] at u
      rw [show A*(A-U-W)+(A-U-W)*W=A*A-U*A-U*W-W*W by ipoly,
        Int.mul_assoc 5010] at u
      rw [Int.mul_assoc 1000 U,show 1000*U*(1000*W)=1000000*(U*W) by ipoly,
        show 1000*W*(1000*W)=1000000*(W*W) by ipoly]
      omega
    rw [show (1000*s+s*t+t*t)*(A*A)=1000*(s*A*A)+s*A*(t*A)+t*A*(t*A) by ipoly]
    omega
  have l : 290*A<1000*U := by
    apply Int.lt_of_not_ge;intro e
    have i := q 290 334 e (by omega)
    omega
  have r : 200*A<1000*W := by
    apply Int.lt_of_not_ge;intro e
    have i := q 372 200 h e
    omega
  have := f.total;omega

#print axioms Insertion.Twins.Facts.coarse
end Facts
end Insertion.Twins
