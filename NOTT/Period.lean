import NOTT.BaseCurve

/- Finite coverage of the affine lower bound up to ell=42. We use
   the distance-two inequality on the first interval. The remaining
   panels use integral exponents chosen independently of the paper. -/
namespace Insertion.Period
open Grid Coverage Law
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 34000
set_option Elab.async false

def Slope (a : Law) : Prop :=
  (4988*a.b+975*a.P)*a.S ≤ 10000*a.b*a.D

def Floor (a : Law) : Prop := 13293*a.S ≤ 20000*a.D

def g0 := panel 1000 2000 1

def fine (g : Grid) (z : Chord) (m k : Int) :=
  decide (10000*g.den*(m+k*g.l) ≤ z.x ∧ 10000*g.den*(m+k*g.r) ≤ z.y)

def simple :=
  let z := g0.basis 0
  z.2 && fine g0 (Chord.mul 10000 z.1) 13293 0

structure Item where
  l : Int
  r : Int
  n : Nat

def grid (q : Item) := panel q.l q.r q.n

def passes (q : Item) : Bool :=
  let g := grid q
  let z := g.basis q.n
  z.2 && fine g (Chord.mul 1000000 z.1) 997600 195

def items : List Item := [
  ⟨1700,2351,3⟩, ⟨2351,3329,4⟩, ⟨3329,4300,5⟩, ⟨4300,5266,6⟩,
  ⟨5266,6229,7⟩, ⟨6229,7189,8⟩, ⟨7189,8146,9⟩, ⟨8146,9100,10⟩,
  ⟨9100,10053,11⟩, ⟨10053,11004,12⟩, ⟨11004,11953,13⟩, ⟨11953,12902,14⟩,
  ⟨12902,13848,15⟩, ⟨13848,14794,16⟩, ⟨14794,15739,17⟩, ⟨15739,16683,18⟩,
  ⟨16683,17626,19⟩, ⟨17626,18568,20⟩, ⟨18568,19509,21⟩, ⟨19509,20450,22⟩,
  ⟨20450,21390,23⟩, ⟨21390,23268,25⟩, ⟨23268,25145,27⟩, ⟨25145,27019,29⟩,
  ⟨27019,28892,31⟩, ⟨28892,30763,33⟩, ⟨30763,32633,35⟩, ⟨32633,34501,37⟩,
  ⟨34501,36368,39⟩, ⟨36368,38235,41⟩, ⟨38235,40100,43⟩, ⟨40100,41964,45⟩,
  ⟨41964,42000,47⟩]

theorem simple_ok : simple=true := by decide +kernel
theorem coverage : chain grid 42000 1700 items=true := by decide +kernel
theorem checked : items.all passes=true := by decide +kernel

variable {g : Grid} {a : Law} {z : Chord} {m k y : Int}
theorem fine_lower (h : g.Inside a) (e : g.Lower a y z) (q : fine g z m k=true) :
    (m*a.b+1000*k*a.P)*a.S ≤ a.b*y := by
  obtain ⟨f,w⟩ := of_decide_eq_true q
  have t := Int.mul_le_mul_of_nonneg_left (weighted h.left h.right f w)
    (show 0 ≤ a.S by unfold S;omega)
  have c := Int.le_trans t e
  apply Grid.affine h
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (show (0:Int)<10000 by decide) h.scale)
  rw [show 10000*g.den*(a.S*(g.line m k).val (g.u a) (g.v a)) =
    a.S*(g.u a*(10000*g.den*(m+k*g.l))+g.v a*(10000*g.den*(m+k*g.r))) by
      simp only [Chord.val,line];ipoly,←Int.mul_assoc (10000*g.den)]
  exact c

theorem floor_two (s : a.Setup) (l : a.Local) (r : 1000*a.P ≤ 2000*a.b) :
    Floor a := by
  have h : g0.Inside a := ⟨s,by decide,by decide,by decide,
    Int.sub_nonneg_of_le r,Int.sub_nonneg_of_le (begin_at s)⟩
  have j := simple_ok
  simp only [simple,Bool.and_eq_true] at j
  obtain ⟨b,c⟩ := j
  have v := fine_lower h (lower_mul (basis_ok h l b) (by decide : (0:Int)≤10000)) c
  rw [show (13293*a.b+1000*0*a.P)*a.S=a.b*(13293*a.S) by ipoly,
      show a.b*(10000*(2*a.D))=a.b*(20000*a.D) by ipoly] at v
  exact Int.le_of_mul_le_mul_left v s.pos

theorem span (s : a.Setup) (l : a.Local) (r : 1000*a.P ≤ 42000*a.b) :
    Slope a := by
  by_cases u : 1000*a.P ≤ 1700*a.b
  · have b := Int.le_of_lt s.pos
    have v := Int.mul_le_mul_of_nonneg_left (floor_two s l (by omega)) b
    have m := Int.mul_le_mul_of_nonneg_right
      (show 2*(4988*a.b+975*a.P) ≤ 13293*a.b by omega)
      (show 0 ≤ a.S by unfold S;omega)
    rw [show 13293*a.b*a.S=a.b*(13293*a.S) by ipoly,Int.mul_assoc 2] at m
    rw [show a.b*(20000*a.D)=2*(10000*a.b*a.D) by ipoly] at v
    unfold Slope;omega
  · obtain ⟨p,h,g⟩ := select s coverage (by omega) r
    obtain ⟨b,c⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked p h)
    have v := fine_lower g (lower_mul (basis_ok g l b) (by decide : (0:Int)≤1000000)) c
    rw [show (997600*a.b+1000*195*a.P)*a.S=200*((4988*a.b+975*a.P)*a.S) by ipoly,
      show a.b*(1000000*(2*a.D))=200*(10000*a.b*a.D) by ipoly] at v
    exact Int.le_of_mul_le_mul_left v (by decide : (0:Int)<200)

theorem floor_of_slope (s : a.Setup) (l : a.Local) (k : Slope a) : Floor a := by
  by_cases h : 1000*a.P ≤ 2000*a.b
  · exact floor_two s l h
  have u := Int.mul_le_mul_of_nonneg_right
    (show 13293*a.b ≤ 2*(4988*a.b+975*a.P) by have := s.pos;omega)
    (show 0 ≤ a.S by unfold S;omega)
  rw [show 13293*a.b*a.S=a.b*(13293*a.S) by ipoly,Int.mul_assoc 2] at u
  unfold Floor
  apply Int.le_of_mul_le_mul_left _ s.pos
  rw [show a.b*(20000*a.D)=2*(10000*a.b*a.D) by ipoly]
  unfold Slope at k
  omega

#print axioms Insertion.Period.span
#print axioms Insertion.Period.floor_of_slope
end Insertion.Period
