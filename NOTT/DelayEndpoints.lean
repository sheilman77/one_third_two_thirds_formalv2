import NOTT.DelayGap
set_option backward.isDefEq.respectTransparency false

/- An affine comparison reduces to two integer endpoint tests.
   Use one common positive denominator for the cap, slope, maximum
   predecessor rank and correction. The index i below is zero-based. -/
namespace Insertion.Delay
open Cuts
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {N B p a k X delta J M x y t d h c m j : Int}

def limit (i b : Int) := 1000000*i+3360000-b

def lhs (N B : Int) := 218600000000000*(P N B+Q N B)
def predFee (N B : Int) := 200000000*(93000*Q N B+1093000*P N B)
def endFee (N B t : Int) := (200000000*t-1093000*66630000)*Q N B

def test (t d m j h c N B : Int) :=
  lhs N B*(h*N+c*B) + 1093000*(P N B+Q N B)*(j*N) +
  218600000000000*P N B*(d*B) - predFee N B*(m*N) - endFee N B t*(d*N)

theorem end_cost (r : line N B (x-M) (y-x) J) (s : 100*B≤18*N) (n : 0<N)
    (u : 1093000*y≤t*N+93000*M) :
    lhs N B*x + 1093000*(P N B+Q N B)*J + 218600000000000*P N B*B
      ≤ predFee N B*M + endFee N B t*N := by
  have e := Int.mul_le_mul_of_nonneg_left r (show (0:Int)≤1093000 by decide)
  have v := Int.mul_le_mul_of_nonneg_left u (show 0≤200000000*Q N B by unfold Q;omega)
  apply Int.le_of_sub_nonpos
  unfold lhs predFee endFee
  rw [show 218600000000000*(P N B+Q N B)*x+1093000*(P N B+Q N B)*J+
      218600000000000*P N B*B -
      (200000000*(93000*Q N B+1093000*P N B)*M+(200000000*t-1093000*66630000)*Q N B*N)=
      1093000*(P N B*(200000000*(x-M+B)+J))-
      1093000*(Q N B*(200000000*(y-x)-66630000*N-J))+
      200000000*Q N B*(1093000*y)-200000000*Q N B*(t*N+93000*M) by ipoly]
  unfold line at r
  omega

theorem endpoints {u b : Int} (n : 0<N) (l : 0≤B) (p : 0<d) (e : 0≤c)
    (q : 0<u) (s : u*B≤b*N)
    (a : 0≤test t d m j h c 1 0) (f : 0≤test t d m j h c u b) :
    0≤test t d m j h c N B := by
  by_cases z : B=0
  · subst B
    rw [show test t d m j h c N 0=N*N*test t d m j h c 1 0 by
      unfold test lhs predFee endFee P Q;ipoly]
    exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) a
  have r : 0<b := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt n)
    rw [Int.zero_mul]
    exact Int.lt_of_lt_of_le (Int.mul_pos q (show 0<B by omega)) s
  have z1 : 0≤b*N-u*B := by omega
  have k : 0≤218600000000000*(133370000*c+66630000*d) := by omega
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos q r)
  rw [Int.mul_zero,show u*b*test t d m j h c N B =
      u*(b*N-u*B)*N*test t d m j h c 1 0+B*N*test t d m j h c u b+
      (218600000000000*(133370000*c+66630000*d))*b*B*(b*N-u*B) by
        unfold test lhs predFee endFee P Q;ipoly]
  have i := Int.le_of_lt n
  have v := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt q) z1) i) a
  have w := Int.mul_nonneg (Int.mul_nonneg l i) f
  have y := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg k (Int.le_of_lt r)) l) z1
  omega

#print axioms Insertion.Delay.endpoints
#print axioms Insertion.Delay.end_cost
end Insertion.Delay
