import NOTT.PositivePoly

/- A degree-eight majorant for the geometric progression. At
   t=439*x/g, F/N is q times the Taylor polynomial through degree
   eight with the last coefficient multiplied by 6/5. The statements
   below are purely polynomial. No analytic fact about the exponential
   function is required. -/
namespace Insertion.Wide
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 50000
set_option Elab.async false

def N (g : Int) := 2016000000*(g*g*g*g*g*g*g*g)
def F (x g : Int) :=
  672739200*(g*g*g*g*g*g*g*g) +
  672739200*(g*g*g*g*g*g*g)*(439*x) +
  336369600*(g*g*g*g*g*g)*(439*x)*(439*x) +
  112123200*(g*g*g*g*g)*(439*x)*(439*x)*(439*x) +
  28030800*(g*g*g*g)*(439*x)*(439*x)*(439*x)*(439*x) +
  5606160*(g*g*g)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x) +
  934360*(g*g)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x) +
  133480*(g)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x) +
  20022*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)*(439*x)

theorem initial (g : Int) : 10000*F 0 g = 3337*N g := by
  unfold F N
  ipoly

theorem nonneg {x g : Int} (hx : 0 ≤ x) (hg : 0 ≤ g) : 0 ≤ F x g := by
  unfold F
  ipositivity
  · decide +kernel
  · simp [IZ.good,hx,hg]

theorem positive {g : Int} (hg : 0 < g) : 0 < N g := by
  unfold N
  repeat' first | exact hg | apply Int.mul_pos | decide

theorem upper {x g : Int} (hx : 0 ≤ x) (limit : 400*x ≤ g) :
    160000*(g*g)*F x g ≤
    N g*(160000*(g*g)-400*g*(439*(g-400*x))+439*(g-400*x)*(439*(g-400*x))) := by
  have cert : ∀ y : Int, 0 ≤ y →
      160000*((400*x+y)*(400*x+y))*F x (400*x+y) ≤
      N (400*x+y)*(160000*((400*x+y)*(400*x+y))-400*(400*x+y)*(439*y)+(439*y)*(439*y)) := by
    intro y hy
    unfold N F
    ipositivity
    · decide +kernel
    · simp [IZ.good,hx,hy]
  have t := cert (g-400*x) (by omega)
  rwa [show 400*x+(g-400*x)=g by omega] at t

theorem step {x g h : Int} (hx : 0 ≤ x) (hh : 0 ≤ h) (limit : 400*x ≤ g) :
    (2*(g*g)+2*g*(439*h)+(439*h)*(439*h))*F x g ≤ 2*(g*g)*F (x+h) g := by
  have cert : ∀ y : Int, 0 ≤ y →
      (2*((400*x+y)*(400*x+y))+2*(400*x+y)*(439*h)+(439*h)*(439*h))*F x (400*x+y) ≤
      2*((400*x+y)*(400*x+y))*F (x+h) (400*x+y) := by
    intro y hy
    unfold F
    ipositivity
    · decide +kernel
    · simp [IZ.good,hx,hy,hh]
  have t := cert (g-400*x) (by omega)
  rwa [show 400*x+(g-400*x)=g by omega] at t

#print axioms Insertion.Wide.upper
#print axioms Insertion.Wide.step
end Insertion.Wide
