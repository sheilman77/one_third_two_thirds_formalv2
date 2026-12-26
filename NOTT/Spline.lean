import NOTT.SlotInput
import NOTT.Bands

/- On each side of zero the second primitive is a table followed by
   one ordinary cubic. A lower cost is sufficient. In particular, the
   verifier may omit a nonnegative hinge in the distance price. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

/-- An integer represented by a difference of naturals, with neither
    uniqueness nor size constraints. All arithmetic is unbounded. -/
structure Z where
  p : Nat
  n : Nat
  deriving Repr, DecidableEq

def Z.val (x : Z) : Int := ↑x.p-↑x.n
def Z.ge (x : Z) : Bool := Nat.ble x.n x.p
def Z.minus (x y : Z) : Z := ⟨x.p+y.n,x.n+y.p⟩

theorem Z.nonneg {x : Z} (h : x.ge = true) : 0 ≤ x.val := by
  have v : x.n ≤ x.p := Nat.le_of_ble_eq_true h
  unfold Z.val
  omega

theorem Z.diff (x y : Z) : (x.minus y).val = x.val - y.val := by
  simp only [Z.val,Z.minus,Int.natCast_add]
  omega

structure Side where
  cut : Nat
  a : Z
  b : Z
  c : Z
  d : Z
  tab : List Z
  deriving Repr

def Side.get (p : Side) (t : Nat) : Z :=
  if t < p.cut then p.tab[t]?.getD ⟨0,0⟩
  else ⟨p.d.p+t*(p.c.p+t*(p.b.p+t*p.a.p)), p.d.n+t*(p.c.n+t*(p.b.n+t*p.a.n))⟩

def Side.poly (p : Side) (x : Int) :=
  p.d.val+x*(p.c.val+x*(p.b.val+x*p.a.val))

theorem Side.tail {p : Side} {t : Nat} (h : p.cut ≤ t) :
    (p.get t).val = p.poly ↑t := by
  unfold Side.get
  rw [if_neg (by omega : ¬ t < p.cut)]
  simp only [Side.poly,Z.val,Int.natCast_add,Int.natCast_mul]
  ipoly

theorem Side.delta (p : Side) (z : Int) :
    p.poly (z+1) - 2*p.poly z + p.poly (z-1) = 6*p.a.val*z+2*p.b.val := by
  unfold Side.poly
  ipoly

structure Primitive where
  hi : Side
  lo : Side
  deriving Repr

def Primitive.h (p : Primitive) (t : Int) : Int :=
  if t < 0 then (p.lo.get (-t).toNat).val else (p.hi.get t.toNat).val

def Primitive.link (p : Primitive) : Prop := (p.hi.get 0).val = (p.lo.get 0).val

def delta (h : Int → Int) (z : Int) := h (z+1)-2*h z+h (z-1)

theorem high (p : Primitive) {x : Int} (hx : 0 ≤ x) :
    p.h x = (p.hi.get x.toNat).val := if_neg (by omega)

theorem low {p : Primitive} (e : p.link) {x : Int} (hx : x ≤ 0) :
    p.h x = (p.lo.get (-x).toNat).val := by
  unfold Primitive.h
  split
  · rfl
  · rw [show x=0 by omega]
    exact e

theorem high_poly (p : Primitive) {z : Int} (h : ↑p.hi.cut ≤ z) :
    p.h z = p.hi.poly z := by
  rw [high p (by omega),Side.tail (by omega),show (↑z.toNat : Int)=z by omega]

theorem low_poly {p : Primitive} (e : p.link) {z : Int} (h : ↑p.lo.cut ≤ -z) :
    p.h z = p.lo.poly (-z) := by
  rw [low e (by omega),Side.tail (by omega),show (↑(-z).toNat : Int) = -z by omega]

theorem delta_high (p : Primitive) {z : Int} (h : ↑p.hi.cut < z) :
    delta p.h z = 6*p.hi.a.val*z+2*p.hi.b.val := by
  unfold delta
  rw [high_poly p (by omega),high_poly p (by omega),high_poly p (by omega),Side.delta]

theorem delta_low {p : Primitive} (e : p.link) {z : Int} (h : ↑p.lo.cut < -z) :
    delta p.h z = 6*p.lo.a.val*(-z)+2*p.lo.b.val := by
  unfold delta
  rw [low_poly e (by omega),low_poly e (by omega),low_poly e (by omega)]
  rw [show -(z+1) = -z-1 by omega, show -(z-1) = -z+1 by omega]
  have t := p.lo.delta (-z)
  omega

def matchPrice (r : Input) (p : Primitive) : Bool :=
  decide (p.hi.cut < r.k ∧ p.lo.cut < r.k ∧
    (p.hi.get 0).val = (p.lo.get 0).val ∧
    p.lo.a.val ≤ r.read 0 - r.read 1 ∧
    p.hi.a.val ≤ r.read (2*r.k+2) - r.read (2*r.k+1) ∧
    r.raw.length = 2*r.k+3) &&
  (List.range (2*r.k+1)).all (fun j =>
    decide (delta p.h (↑j-↑r.k) ≤ 6*r.read (j+1)))

theorem match_link {r : Input} {p : Primitive} (h : matchPrice r p = true) : p.link :=
  (of_decide_eq_true (Bool.and_eq_true_iff.mp h).1).2.2.1

theorem lower {r : Input} {p : Primitive} (h : matchPrice r p = true) :
    ∀ z, delta p.h z ≤ 6*r.value z := by
  obtain ⟨a,t⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨hp,hm,eq,sl,sr,_⟩ := of_decide_eq_true a
  have ht : ∀ j : Nat, j < 2*r.k+1 → delta p.h (↑j-↑r.k) ≤ 6*r.read (j+1) :=
    fun i hi => of_decide_eq_true (List.all_eq_true.mp t i (List.mem_range.mpr hi))
  intro z
  unfold Input.value
  split
  · rename_i hz
    have q := ht 0 (by omega)
    rw [show (0:Nat)+1=1 by rfl, show (↑(0:Nat):Int)-↑r.k = -↑r.k by omega,
      delta_low (match_link h) (by omega)] at q
    rw [delta_low (match_link h) (by omega)]
    have m := Int.mul_le_mul_of_nonneg_left sl (show 0 ≤ -↑r.k-z by omega)
    rw [show 6*p.lo.a.val*(-z)+2*p.lo.b.val =
      6*p.lo.a.val*(- -↑r.k)+2*p.lo.b.val + 6*((-↑r.k-z)*p.lo.a.val) by ipoly]
    omega
  split
  · rename_i hz
    have q := ht (2*r.k) (by omega)
    rw [show (↑(2*r.k):Int)-↑r.k = ↑r.k by omega,delta_high p (by omega)] at q
    rw [delta_high p (by omega)]
    have m := Int.mul_le_mul_of_nonneg_left sr (show 0 ≤ z-↑r.k by omega)
    rw [show 6*p.hi.a.val*z+2*p.hi.b.val =
      6*p.hi.a.val*↑r.k+2*p.hi.b.val+6*((z-↑r.k)*p.hi.a.val) by ipoly]
    omega
  · have q := ht (z+↑r.k).toNat (by omega)
    rwa [show (↑(z+↑r.k).toNat:Int)-↑r.k = z by omega,
        show (z+↑r.k).toNat+1 = (z+↑r.k+1).toNat by omega] at q

theorem telescope_delta (h : Int → Int) (m n : Nat) (s : Int) :
    double (delta h) m n s = corners h ↑m ↑n s := by
  have e : Second (delta h) (fun z => 6*h z) := by
    intro z
    simp only [delta]
    omega
  have q := telescope e m n s
  simp only [corners] at q ⊢
  omega

theorem transfer {r : Input} {p : Primitive} (h : matchPrice r p = true)
    (m n : Nat) (s : Int) (e : 0 ≤ rectangle r.fees p.h ↑m ↑n s) :
    0 ≤ total r.fees r.value m n s := by
  have u := double_le (lower h) m n s
  rw [telescope_delta,double_linear 6 r.value] at u
  unfold total
  unfold rectangle at e
  rw [← fees_eq,← sum_loss] at e
  rw [show 3*r.fees.loss*↑m*(2*sum (fun j => pos (s+j-↑m+1)) n) =
     6*(r.fees.loss*↑m*sum (fun j => pos (s+j-↑m+1)) n) by ipoly] at e
  omega

#print axioms Insertion.Mesh.transfer
end Insertion.Mesh
