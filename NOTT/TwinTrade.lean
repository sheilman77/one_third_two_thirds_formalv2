import NOTT.TwinFacts
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Twins
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 32000
variable {A B U V W P : Int}

def da (A B : Int) := 501*A-1000*B
def du (A U : Int) := 372*A-1000*U
def pivot (A B U : Int) := 2430*A+3*da A B+5*du A U

namespace Facts
variable (f : Facts A B U V W P)
include f

theorem qbound : 1000*(3337*(A+B))≤5010000*A-3337*da A B := by
  have := f.left
  unfold da
  omega

theorem quad (h : 1000*U≤372*A) : 1000*(B*B+U*U)≤778*(A*B) := by
  have v := f.u
  have a := f.left
  have b := f.right
  have ab := Int.mul_pos a b
  have r := f.ratio.1
  by_cases t : 1000*B≤372*A
  · have m := Int.mul_le_mul_of_nonneg_right t (Int.le_of_lt b)
    rw [Int.mul_assoc,Int.mul_assoc] at m
    have := product_upper (Int.le_of_lt v) (Int.le_of_lt v) f.flip f.flip
    omega
  have c := Int.mul_nonneg (show 0≤1000*B-372*A by omega) (show 0≤501*A-1000*B by omega)
  have e := Int.mul_nonneg (show 0≤372*A-1000*U by omega) (show 0≤372*A+1000*U by omega)
  rw [show (1000*B-372*A)*(501*A-1000*B)=
    873000*(A*B)-186372*(A*A)-1000000*(B*B) by ipoly] at c
  rw [show (372*A-1000*U)*(372*A+1000*U)=138384*(A*A)-1000000*(U*U) by ipoly] at e
  have i := Int.mul_le_mul_of_nonneg_left r (Int.le_of_lt a)
  rw [Int.mul_left_comm,Int.mul_left_comm A 501] at i
  omega

theorem lowZ (h : 1000*U≤372*A) :
    1580*(A*B)≤1000*Z A B U ∧
    2063*(A*B)-3*((da A B+du A U)*B)≤1000*Z A B U := by
  have t := f.quad h
  have r := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt (f.coarse h).1) (Int.le_of_lt f.right)
  have u := f.rbound.1
  rw [Int.mul_assoc,Int.mul_assoc] at r
  rw [Int.mul_assoc] at u
  constructor
  · unfold Z;omega
  rw [show 1000*Z A B U=2063*(A*B)-3*((da A B+du A U)*B)+
        2*(778*(A*B)-1000*(B*B+U*U)) by unfold da du Z R;ipoly]
  omega

theorem reference (h : 1000*U≤372*A) :
    3337*(A+B)*(A*B)≤Z A B U*pivot A B U := by
  obtain ⟨k,t⟩ := f.lowZ h
  have a : 0≤da A B := by unfold da;have := f.ratio.1;omega
  have b : 0≤du A U := by unfold du;omega
  have i := Int.mul_le_mul_of_nonneg_right f.qbound (Int.le_of_lt (Int.mul_pos f.left f.right))
  have j := Int.mul_le_mul_of_nonneg_right t (Int.le_of_lt f.left)
  have l := Int.mul_le_mul_of_nonneg_right k a
  have m := Int.mul_le_mul_of_nonneg_right k b
  have r := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos f.left f.right)) a
  have q := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos f.left f.right)) b
  have v := Int.mul_pos (Int.mul_pos f.left f.right) f.left
  rw [Int.mul_assoc 1000,show (5010000*A-3337*da A B)*(A*B)=
    5010000*(A*B*A)-3337*(A*B*da A B) by ipoly] at i
  rw [Int.mul_assoc 1000,show (2063*(A*B)-3*((da A B+du A U)*B))*A=
    2063*(A*B*A)-3*(A*B*da A B)-3*(A*B*du A U) by ipoly] at j
  rw [Int.mul_assoc 1580,Int.mul_assoc 1000] at l m
  rw [show Z A B U*pivot A B U=2430*(Z A B U*A)+3*(Z A B U*da A B)+
    5*(Z A B U*du A U) by unfold pivot;ipoly]
  omega

theorem trade (h : 1000*U≤372*A) :
    10000*(W*A)+11000*Y A U W P≤pivot A B U*A := by
  have r := f.reduced
  have u := Int.mul_le_mul_of_nonneg_right (f.reference h) (Int.le_of_lt f.u)
  have w := Int.mul_le_mul_of_nonneg_left (Int.le_trans r u) (Int.le_of_lt f.left)
  have e : 0≤R B U := Int.le_trans (Int.mul_nonneg (Int.le_of_lt f.right)
    (Int.le_of_lt f.right)) f.rbound.2
  have z : 0<Z A B U := by unfold Z;have := Int.mul_pos f.left f.right;omega
  have j := Int.mul_le_mul_of_nonneg_right h e
  have k := Int.mul_le_mul_of_nonneg_left f.rbound.1 (Int.le_of_lt f.left)
  have g := Int.mul_nonneg (Int.le_of_lt f.left) e
  have m : 11000*(Z A B U*U)≤10000*(A*R B U) := by
    rw [Int.mul_assoc,Int.mul_assoc] at j
    rw [show A*(2*U*B)=2*(A*B*U) by ipoly] at k
    rw [show Z A B U*U=A*B*U+U*R B U by unfold Z;ipoly]
    omega
  have v := Int.mul_le_mul_of_nonneg_right m f.persist
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos z f.u)
  rw [show Z A B U*U*(10000*(W*A)+11000*Y A U W P)=
    10000*(A*(Z A B U*W*U))+11000*(Z A B U*U)*Y A U W P by ipoly,
    show Z A B U*U*(pivot A B U*A)=A*(Z A B U*pivot A B U*U) by ipoly]
  rw [show A*(10000*(Z A B U*W*U+R B U*Y A U W P))=
    10000*(A*(Z A B U*W*U))+10000*(A*R B U)*Y A U W P by ipoly] at w
  omega

#print axioms Insertion.Twins.Facts.trade
end Facts
end Insertion.Twins
