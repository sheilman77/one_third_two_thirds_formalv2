import NOTT.LocalComparison
set_option backward.isDefEq.respectTransparency false

/- Keep the exact correction through the substitution of an upper
   probability. It can then be weakened to half k times that bound. -/
namespace Insertion.Cuts
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 32000
variable {N p a B k X d t : Int}


def Inequalities (N p a B k X d : Int) :=
  2*a*(X+B)+2*k*a*p-k*(k+1)*a*a ≤ 2*(N-B+p)*p ∧
  (N-p)*(N-p-B+a)-2*p*p+2*k*a*p-k*(k+1)*a*a ≤ 2*a*d

namespace Compare
variable (h : Compare N p a B k X d)
include h

theorem nonnegative : 0≤p ∧ k*a≤p ∧ B≤N := by
  have b := h.block
  rw [Int.add_mul,Int.one_mul] at b
  have := Int.mul_nonneg h.nonneg (Int.le_of_lt h.adj)
  have := h.bound
  have := h.adj
  omega

theorem scale (l : 0<t) : Compare (t*N) (t*p) (t*a) (t*B) k (t*X) (t*d) := by
  have r := Int.le_of_lt l
  refine ⟨Int.mul_pos l h.total,Int.mul_pos l h.adj,Int.mul_nonneg r h.missing,
    ?_,h.nonneg,?_,?_,?_⟩
  · simpa only [Int.mul_add] using Int.mul_le_mul_of_nonneg_left h.bound r
  · rw [Int.mul_left_comm]
    exact Int.mul_le_mul_of_nonneg_left h.block r
  · have z := Int.mul_le_mul_of_nonneg_left h.upper (Int.mul_nonneg r r)
    rw [show 2*(t*a)*(t*X+t*B)+2*k*(t*a)*(t*p)-k*(k+1)*(t*a)*(t*a)=
        t*t*(2*a*(X+B)+2*k*a*p-k*(k+1)*a*a) by ipoly,
      show 2*(t*N-t*B+t*p)*(t*p)=t*t*(2*(N-B+p)*p) by ipoly]
    exact z
  have z := Int.mul_le_mul_of_nonneg_left h.lower (Int.mul_nonneg r r)
  rw [show (t*N-t*p)*(t*N-t*p-t*B+t*a)-2*(t*p)*(t*p)+2*k*(t*a)*(t*p)-k*(k+1)*(t*a)*(t*a)=
      t*t*((N-p)*(N-p-B+a)-2*p*p+2*k*a*p-k*(k+1)*a*a) by ipoly,
    show 2*(t*a)*(t*d)=t*t*(2*a*d) by ipoly]
  exact z

theorem raise (e : p≤t) : Inequalities N t a B k X d := by
  obtain ⟨b,c,q⟩ := h.nonnegative
  have v := h.adj
  have h1 := Int.mul_nonneg (show 0≤t-p by omega)
    (show 0≤2*(N-B+p+t-k*a) by omega)
  have h2 := Int.mul_nonneg (show 0≤t-p by omega)
    (show 0≤2*N-B+a+p+t-2*(k*a) by have := h.total;omega)
  rw [show (t-p)*(2*(N-B+p+t-k*a)) =
      2*(N-B+t)*t-2*(N-B+p)*p-2*k*a*t+2*k*a*p by ipoly] at h1
  rw [show (t-p)*(2*N-B+a+p+t-2*(k*a)) =
    ((N-p)*(N-p-B+a)-2*p*p+2*k*a*p)-((N-t)*(N-t-B+a)-2*t*t+2*k*a*t) by ipoly] at h2
  have l := h.lower
  have u := h.upper
  unfold Inequalities
  omega

theorem weak (e : p≤t) :
    2*a*(X+B)+k*a*t ≤ 2*(N-B+t)*t ∧
    (N-t)*(N-t-B+a)-2*t*t+k*a*t ≤ 2*a*d := by
  obtain ⟨l,r⟩ := h.raise e
  have z := Int.mul_le_mul_of_nonneg_left (Int.le_trans h.block e)
    (Int.mul_nonneg h.nonneg (Int.le_of_lt h.adj))
  rw [show k*a*((k+1)*a)=k*(k+1)*a*a by ipoly] at z
  rw [show 2*k*a*t=2*(k*a*t) by ipoly] at l r
  omega

theorem substitute (e : 10000*p≤3337*N) :
    200000000*(a*(X+B))+33370000*(k*a*N) ≤ 89011138*(N*N)-66740000*(N*B) ∧
    22124431*(N*N)-66630000*(N*B)+66630000*(a*N)+33370000*(k*a*N)
      ≤ 200000000*(a*d) := by
  obtain ⟨l,r⟩ := (h.scale (show (0:Int)<10000 by decide)).weak e
  rw [show 2*(10000*a)*(10000*X+10000*B)+k*(10000*a)*(3337*N)=
        200000000*(a*(X+B))+33370000*(k*a*N) by ipoly,
      show 2*(10000*N-10000*B+3337*N)*(3337*N)=
        89011138*(N*N)-66740000*(N*B) by ipoly] at l
  rw [show (10000*N-3337*N)*(10000*N-3337*N-10000*B+10000*a)-
        2*(3337*N)*(3337*N)+k*(10000*a)*(3337*N)=
      22124431*(N*N)-66630000*(N*B)+66630000*(a*N)+33370000*(k*a*N) by ipoly,
    show 2*(10000*a)*(10000*d)=200000000*(a*d) by ipoly] at r
  exact ⟨l,r⟩

#print axioms Insertion.Cuts.Compare.raise
#print axioms Insertion.Cuts.Compare.substitute
end Compare
end Insertion.Cuts
