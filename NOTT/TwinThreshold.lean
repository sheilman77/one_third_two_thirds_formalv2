import NOTT.TwinTrade
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Twins
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 32000
variable {A B U V W P : Int}

def slope (A U W : Int) := 1243000*(U*A)+1000000*(U*W)+1000000*(W*W)+
    243000*(W*A)+59049*(A*A)
def shift (A W : Int) := 1000*W-243*A

namespace Facts
variable (f : Facts A B U V W P)
include f

theorem slope_bound (h : 1000*U≤372*A) :
    500000*(A*A)≤slope A U W ∧ slope A U W≤1000000*(A*A) := by
  obtain ⟨t,g,_⟩ := f.coarse h
  have p := f.left
  have w := f.w
  have u := f.u
  have z : 1000*W≤334*A := by have := f.wbound;omega
  have a := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt t) (Int.le_of_lt p)
  have b := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt g) (Int.le_of_lt p)
  have c := Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt p)
  have d := Int.mul_le_mul_of_nonneg_right z (Int.le_of_lt p)
  have e := product_upper (by omega) (by omega) (Int.le_of_lt t) (Int.le_of_lt g)
  have i := product_upper (by omega) (by omega) h z
  have j := product_upper (by omega) (by omega) (Int.le_of_lt g) (Int.le_of_lt g)
  have k := product_upper (by omega) (by omega) z z
  rw [Int.mul_assoc,Int.mul_assoc] at a b c d
  have m : ∀ x y a b : Int, x*a*(y*b)=x*y*(a*b) := by intros;ipoly
  rw [m,m 1000] at e j
  rw [m 1000 1000 U W,m 372 334 A A] at i
  rw [m 1000 1000 W W,m 334 334 A A] at k
  have := Int.mul_pos p p
  unfold slope
  omega

theorem cost (h : 1000*U≤372*A) :
    10*shift A W*slope A U W+10000000000*(V*Y A U W P) ≤
      1000000*((3*da A B+5*du A U)*(A*A)) := by
  have t := f.trade h
  have t1 : 10*(shift A W*A)+11000*Y A U W P≤(3*da A B+5*du A U)*A := by
    rw [pivot,Int.add_mul,Int.add_mul,Int.mul_assoc 2430,Int.mul_assoc 3,Int.mul_assoc 5] at t
    rw [shift,Int.sub_mul,Int.mul_assoc 1000,Int.mul_assoc 243,Int.add_mul,
          Int.mul_assoc 3,Int.mul_assoc 5]
    omega
  obtain ⟨_,_,l⟩ := f.coarse h
  have j := Int.mul_le_mul_of_nonneg_right l f.persist
  have a := Int.mul_le_mul_of_nonneg_right t1 (Int.le_of_lt f.left)
  rw [Int.mul_assoc 1000,Int.mul_assoc 510] at j
  rw [Int.add_mul,Int.mul_assoc 10,Int.mul_assoc 11000,Int.mul_assoc (3*da A B+5*du A U),
    Int.mul_assoc (shift A W),Int.mul_comm (Y A U W P) A] at a
  have z := Int.mul_nonneg (Int.le_of_lt f.left) f.persist
  have r := Int.mul_nonneg (show 0≤3*da A B+5*du A U by
    unfold da du;have := f.ratio.1;omega) (Int.le_of_lt (Int.mul_pos f.left f.left))
  rw [Int.mul_assoc 10]
  by_cases v : 0≤shift A W
  · have := Int.mul_le_mul_of_nonneg_left (f.slope_bound h).2 v
    rw [Int.mul_left_comm (shift A W) 1000000] at this
    omega
  have o := Int.mul_le_mul_of_nonneg_left (f.slope_bound h).1 (show 0≤-shift A W by omega)
  rw [Int.neg_mul,Int.neg_mul,Int.mul_left_comm (shift A W) 500000] at o
  omega

theorem threshold : 372*A<1000*U := by
  apply Int.lt_of_not_ge
  intro h
  have a := f.cost h
  have k := f.third
  have v := f.total
  have z : 1000000000*(V*(A*A+2*A*W-V*W-A*P))=
      501288865*(A*A*A)+1302049*(du A U*(A*A))-shift A W*slope A U W-
      1000000000*(V*Y A U W P) := by
    rw [show V=A-U-W by omega]
    unfold du shift slope Y
    ipoly
  have q := Int.mul_le_mul_of_nonneg_right f.qbound (Int.le_of_lt (Int.mul_pos f.left f.left))
  rw [Int.mul_assoc 1000,Int.sub_mul,Int.mul_assoc 5010000,Int.mul_assoc 3337 (da A B),
    ←Int.mul_assoc A A A] at q
  have m := Int.mul_pos (Int.mul_pos f.left f.left) f.left
  have i := Int.mul_nonneg (show 0≤da A B by unfold da;have := f.ratio.1;omega)
    (Int.le_of_lt (Int.mul_pos f.left f.left))
  have j := Int.mul_nonneg (show 0≤du A U by unfold du;omega)
    (Int.le_of_lt (Int.mul_pos f.left f.left))
  rw [Int.mul_assoc 10000] at k
  rw [Int.mul_assoc 10,Int.add_mul (3*da A B),Int.mul_assoc 3,Int.mul_assoc 5] at a
  omega

#print axioms Insertion.Twins.Facts.threshold
end Facts
end Insertion.Twins
