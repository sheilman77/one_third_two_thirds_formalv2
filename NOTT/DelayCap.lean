import NOTT.DelayEndpoints
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Delay
open Cuts
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {N B p a k X delta J M x y t d h c m j : Int}

variable {b : Int}

structure Cap (t d m j b h c : Int) : Prop where
  den : 0<d
  slope : 0≤c
  small : 100*b≤18*d
  base : 0≤test t d m j h c 1 0
  tip : 0≤test t d m j h c d b

theorem small (q : Cap t d m j b h c) (n : 0<N) (s : d*B≤b*N) : 100*B≤18*N := by
  have l := Int.mul_le_mul_of_nonneg_right q.small (Int.le_of_lt n)
  rw [Int.mul_assoc,Int.mul_assoc] at l
  apply Int.le_of_mul_le_mul_left _ q.den
  rw [Int.mul_left_comm,Int.mul_left_comm d 18]
  omega

theorem use_cap (q : Cap t d m j b h c) (n : 0<N) (l : 0≤B) (s : d*B≤b*N)
    (v : d*M≤m*N) (f : j*N≤d*J)
    (r : line N B (x-M) (y-x) J)
    (u : 1093000*y≤t*N+93000*M) : d*x≤h*N+c*B := by
  have e := small q n s
  have i := endpoints n l q.den q.slope q.den s q.base q.tip
  have z := Int.mul_le_mul_of_nonneg_left (end_cost r e n u) (Int.le_of_lt q.den)
  have a : 0<P N B := by unfold P;omega
  have w : 0<Q N B := by unfold Q;omega
  have g : 0<lhs N B := by unfold lhs;omega
  have k := Int.mul_le_mul_of_nonneg_left v (show 0≤predFee N B by unfold predFee;omega)
  have y := Int.mul_le_mul_of_nonneg_left f (show 0≤1093000*(P N B+Q N B) by omega)
  simp only [Int.mul_add] at z
  have z' : lhs N B*(d*x) + 1093000*(P N B+Q N B)*(d*J) + 218600000000000*P N B*(d*B)
      ≤ predFee N B*(d*M) + endFee N B t*(d*N) := by
    rw [Int.mul_left_comm (lhs N B),Int.mul_left_comm (1093000*(P N B+Q N B)),
        Int.mul_left_comm (218600000000000*P N B),Int.mul_left_comm (predFee N B),
        Int.mul_left_comm (endFee N B t)]
    simp only [Int.mul_add]
    exact z
  apply Int.le_of_mul_le_mul_left _ g
  unfold test at i
  omega

theorem delay (q : Cap t d m 0 b h c) (s : d*B≤b*N) (v : d*M≤m*N)
    (r : Compare N p a B 0 (x-M) (y-x)) (f : 10000*p≤3337*N)
    (u : 1093000*y≤t*N+93000*M) : d*x≤h*N+c*B := by
  exact use_cap q r.total r.missing s v (by simp : (0:Int)*N≤d*0)
    (comparison r f (small q r.total s)) u

#print axioms Insertion.Delay.delay
end Insertion.Delay
