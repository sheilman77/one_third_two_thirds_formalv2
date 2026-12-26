import NOTT.ComparisonScale
set_option backward.isDefEq.respectTransparency false
/- Delay bounds in integer arithmetic. N is the number of extensions.
   J is the unnormalized correction, in units of 1/200000000. -/
namespace Insertion.Delay
open Cuts
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {N B p a k X delta J M x y t d h c m j : Int}

def P (N B : Int) := 22124431*N-66630000*B
def Q (N B : Int) := 89011138*N-66740000*B
def bonus (N a k : Int) := 66740000*k*N-100000000*k*(k+1)*a
def raw (N a B X delta J : Int) :=
  a*(200000000*(X+B)+J)≤N*Q N B ∧ N*P N B≤a*(200000000*delta-66630000*N-J)

def line (N B X delta J : Int) :=
  P N B*(200000000*(X+B)+J)≤Q N B*(200000000*delta-66630000*N-J)

theorem weak (v : Compare N p a B k X delta) (e : 10000*p≤3337*N) :
    raw N a B X delta (33370000*k*N) := by
  obtain ⟨l,r⟩ := v.substitute e
  unfold raw P Q
  rw [show a*(200000000*(X+B)+33370000*k*N)=200000000*(a*(X+B))+33370000*(k*a*N) by ipoly,
    show N*(89011138*N-66740000*B)=89011138*(N*N)-66740000*(N*B) by ipoly,
    show N*(22124431*N-66630000*B)=22124431*(N*N)-66630000*(N*B) by ipoly,
    show a*(200000000*delta-66630000*N-33370000*k*N)=
      200000000*(a*delta)-66630000*(a*N)-33370000*(k*a*N) by ipoly]
  omega

theorem exact_raw (v : Compare N p a B k X delta) (e : 10000*p≤3337*N) :
    raw N a B X delta (bonus N a k) := by
  obtain ⟨l,r⟩ := (v.scale (show (0:Int)<10000 by decide)).raise e
  unfold raw bonus P Q
  constructor
  · rw [show a*(200000000*(X+B)+(66740000*k*N-100000000*k*(k+1)*a))=
        2*(10000*a)*(10000*X+10000*B)+2*k*(10000*a)*(3337*N)-k*(k+1)*(10000*a)*(10000*a) by ipoly,
      show N*(89011138*N-66740000*B)=2*(10000*N-10000*B+3337*N)*(3337*N) by ipoly]
    exact l
  apply Int.le_of_sub_nonpos
  rw [show N*(22124431*N-66630000*B)-a*(200000000*delta-66630000*N-
        (66740000*k*N-100000000*k*(k+1)*a)) =
      ((10000*N-3337*N)*(10000*N-3337*N-10000*B+10000*a)-2*(3337*N)*(3337*N)+
        2*k*(10000*a)*(3337*N)-k*(k+1)*(10000*a)*(10000*a))-2*(10000*a)*(10000*delta) by ipoly]
  omega

theorem erase (e : raw N a B X delta J) (l : 0<a) (n : 0<N)
    (s : 100*B≤18*N) : line N B X delta J := by
  have u := Int.mul_le_mul_of_nonneg_left e.1 (show 0≤P N B by unfold P;omega)
  have v := Int.mul_le_mul_of_nonneg_left e.2 (show 0≤Q N B by unfold Q;omega)
  rw [Int.mul_left_comm (P N B) a,Int.mul_left_comm (P N B) N,Int.mul_comm (P N B) (Q N B)] at u
  rw [Int.mul_left_comm (Q N B) N,Int.mul_left_comm (Q N B) a] at v
  exact Int.le_of_mul_le_mul_left (Int.le_trans u v) l

theorem comparison (v : Compare N p a B 0 X delta) (e : 10000*p≤3337*N)
    (s : 100*B≤18*N) : line N B X delta 0 := by
  have u := erase (weak v e) v.adj v.total s
  simpa using u

#print axioms Insertion.Delay.comparison
#print axioms Insertion.Delay.exact_raw
end Insertion.Delay
