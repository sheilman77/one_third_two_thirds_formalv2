import NOTT.TwinThreshold
set_option backward.isDefEq.respectTransparency false

/- Assemble the two disjoint-event estimates and the rank bound.
   These identities are homogeneous in the counts. -/
namespace Insertion.Twins
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 32000
variable {A B U V W P : Int}

variable {N S I J X Y0 T C E : Int}

theorem first_count (a : 0<U) (b : 0<B) (p : 0<P) (n : N=A+B)
    (k : 10000*S≤3337*N) (r : I+J≤S) (s : W+X≤I)
    (t : P*(B-U)+U*X≤U*J) (u : U*P+P*(U-P-T)≤U*X) (v : B*(P+T)≤U*U) :
    10000*(U*B*W+R B U*P)≤3337*(A+B)*(U*B) := by
  have nn := Int.le_of_lt (Int.mul_pos a b)
  have r1 := Int.mul_le_mul_of_nonneg_left r nn
  have s1 := Int.mul_le_mul_of_nonneg_left s nn
  have t1 := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt b)
  have u1 := Int.mul_le_mul_of_nonneg_left u (Int.le_of_lt b)
  have v1 := Int.mul_le_mul_of_nonneg_left v (Int.le_of_lt p)
  have z : U*B*W+R B U*P≤U*B*S := by
    apply Int.le_of_sub_nonpos
    rw [show U*B*W+R B U*P-U*B*S=
      (U*B*(I+J)-U*B*S)+(U*B*(W+X)-U*B*I)+
      (B*(P*(B-U)+U*X)-B*(U*J))+2*(B*(U*P+P*(U-P-T))-B*(U*X))+
      2*(P*(B*(P+T))-P*(U*U)) by unfold R;ipoly]
    omega
  have i := Int.mul_le_mul_of_nonneg_right k nn
  rw [n,Int.mul_assoc 10000,Int.mul_comm S] at i
  omega

theorem second_count (a : 0<A) (v : V≤A) (n : N=A+B) (k : 10000*S≤3337*N)
    (l : V+I≤S) (r : J≤I) (q : V*W≤A*J)
    (e : A*J+V*(W-J-P)≤A*I) :
    10000*(A*V+V*W)≤3337*(A+B)*A ∧
    10000*V*(A*A+2*A*W-V*W-A*P)≤3337*(A+B)*(A*A) := by
  have u := Int.mul_le_mul_of_nonneg_left (show V+J≤S by omega) (Int.le_of_lt a)
  have y := Int.mul_le_mul_of_nonneg_right k (Int.le_of_lt a)
  rw [Int.mul_add] at u
  rw [n,Int.mul_assoc 10000,Int.mul_comm S] at y
  refine ⟨by omega,?_⟩
  have g := Int.le_of_lt (Int.mul_pos a a)
  have r1 := Int.mul_le_mul_of_nonneg_left l g
  have q1 := Int.mul_le_mul_of_nonneg_left q (show 0≤A-V by omega)
  have e1 := Int.mul_le_mul_of_nonneg_left e (Int.le_of_lt a)
  have z : V*(A*A+2*A*W-V*W-A*P)≤A*A*S := by
    apply Int.le_of_sub_nonpos
    rw [show V*(A*A+2*A*W-V*W-A*P)-A*A*S=
      (A*A*(V+I)-A*A*S)+(A*(A*J+V*(W-J-P))-A*(A*I))+
      ((A-V)*(V*W)-(A-V)*(A*J)) by ipoly]
    omega
  have i := Int.mul_le_mul_of_nonneg_right k g
  rw [n,Int.mul_assoc 10000,Int.mul_comm S] at i
  rw [Int.mul_assoc 10000]
  omega

theorem mean_bound (f : Facts A B U V W P) (n : N=A+B) (x : U*X≤A*A) (y : U*Y0≤B*B) :
    1000*(2*N+X+Y0)≤4245*N := by
  have a := f.left
  have b := f.right
  have c := f.threshold
  have t := f.ratio.1
  have v := f.flip
  have nn : 0<N := by omega
  have l := Int.mul_nonneg (show 0≤501*A-1000*B by omega) (show 0≤1000*B-372*A by omega)
  rw [show (501*A-1000*B)*(1000*B-372*A)=
    873000*(A*B)-186372*(A*A)-1000000*(B*B) by ipoly] at l
  have r := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt a)
  rw [Int.mul_left_comm A 1000,Int.mul_left_comm A 501] at r
  have j := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt c) (Int.le_of_lt nn)
  rw [Int.mul_assoc,Int.mul_assoc] at j
  have z : A*N=A*A+A*B := by rw [n,Int.mul_add]
  have := Int.mul_pos a a
  have := Int.mul_pos a b
  apply Int.le_of_mul_le_mul_left _ f.u
  rw [Int.mul_left_comm U 1000,Int.mul_add U,Int.mul_add U,Int.mul_left_comm U 2,Int.mul_left_comm U 4245]
  omega

#print axioms Insertion.Twins.first_count
#print axioms Insertion.Twins.second_count
#print axioms Insertion.Twins.mean_bound
end Insertion.Twins
