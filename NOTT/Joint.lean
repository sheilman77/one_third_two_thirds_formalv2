import NOTT.SlotInput
import NOTT.Hinge
import NOTT.Bands

/- Closed proof for the simultaneous wait rows. Theta is in hundredths.
   The weights are the integers in the manuscript companion. -/
namespace Insertion.Joint
open Hinge Bands
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000

structure Row where
  B : Int
  theta : Int
  w : Int
  D : Int
  k : Nat
  deriving DecidableEq,Repr

def Row.fees (r : Row) : Fees := ⟨0,0,0,r.w,r.w,0,0,0,0⟩
def hinge (r : Row) (z : Int) := plusCube (100*z-r.theta)
def base (r : Row) (z : Int) :=
  r.B*(r.theta-100*z)+2*r.w+10000*(hinge r (z+1)-2*hinge r z+hinge r (z-1))
def kernel (r : Row) (z : Int) := base r z + extra (2*r.w) r.D ↑r.k z

def primitive (r : Row) (z : Int) :=
  3*(r.B*r.theta+2*r.w)*z*(z-1) - 100*r.B*z*(z-1)*(z+1) + 60000*hinge r z

theorem second (r : Row) : Second (base r) (primitive r) := by
  intro z
  unfold base primitive
  ipoly

theorem identity (r : Row) (m n s : Int) :
    1000000 * corners (primitive r) m n s =
    6*(margin 10000000000 (100*r.B) (50*r.B-r.w) (100*m) (100*n) (100*(s+n)-r.theta)
      + 1000000*r.w*(m+n+2)*m*n) := by
  unfold corners primitive hinge margin area
  rw [show 100*(s+n)-r.theta-100*m-100*n = 100*(s-m)-r.theta by ipoly,
      show 100*(s+n)-r.theta-100*m = 100*(s+n-m)-r.theta by ipoly,
      show 100*(s+n)-r.theta-100*n = 100*s-r.theta by ipoly]
  ipoly

theorem bulk {r : Row} (g : Good 10000000000 (100*r.B) (50*r.B-r.w))
    (m n : Nat) (s : Int) :
    r.w*(↑m+↑n+2)*↑m*↑n ≤ double (base r) m n s := by
  have e := identity r ↑m ↑n s
  rw [← telescope (second r),show 1000000*r.w*(↑m+↑n+2)*↑m*↑n =
    1000000*(r.w*(↑m+↑n+2)*↑m*↑n) by ipoly] at e
  have c := Hinge.all g (m:=100*↑m) (n:=100*↑n) (by omega) (by omega) (100*(s+↑n)-r.theta)
  omega

theorem price (r : Row) (m n : Nat) (s : Int) :
    waits (px r.fees) m ↑n (common ↑m ↑n s) + waits (py r.fees) n ↑m (common ↑m ↑n s) =
    r.w*(↑m+↑n+2)*↑m*↑n + 2*r.w*(↑m+↑n+2)*common ↑m ↑n s := by
  have h := fees_eq r.fees m n (common ↑m ↑n s)
  unfold charge at h
  have t : charge r.fees ↑m ↑n (common ↑m ↑n s) =
      -6*(r.w*(↑m+↑n+2)*↑m*↑n+2*r.w*(↑m+↑n+2)*common ↑m ↑n s) := by
    unfold charge Row.fees
    simp only [Int.zero_mul,Int.mul_zero,Int.sub_zero]
    ipoly
  unfold charge at t
  rw [t] at h
  simp only [Row.fees,Int.zero_mul] at h ⊢
  omega

theorem sufficient {r : Row} (g : Good 10000000000 (100*r.B) (50*r.B-r.w))
    (lo : 0 ≤ r.D) (hi : r.D ≤ 2*r.w)
    (m n : Nat) (s : Int) : 0 ≤ total r.fees (kernel r) m n s := by
  have h := price r m n s
  have x := bulk g m n s
  have t := recovery lo hi r.k m n s
  unfold total kernel
  rw [double_add (base r) (extra (2*r.w) r.D ↑r.k)]
  simp only [Row.fees,Int.zero_mul] at h ⊢
  omega

theorem tails (r : Row) {q : Nat} (ht : 0 ≤ r.theta) (hk : r.k < q)
    (he : r.theta+100 ≤ 100*↑q) : Affine q (kernel r) := by
  constructor
  · refine ⟨-100*r.B,r.B*r.theta+8*r.w,?_⟩
    intro z hz
    unfold kernel base hinge extra negative atSlot near
    rw [down (by omega : 100*(z+1)-r.theta ≤ 0),
      down (by omega : 100*z-r.theta ≤ 0),down (by omega : 100*(z-1)-r.theta ≤ 0),
      if_pos (by omega : z < 0),if_neg (by omega : z ≠ 0),
      if_neg (by omega : ¬(0 < z ∧ z ≤ ↑r.k))]
    ipoly
  · refine ⟨60000000000-100*r.B, r.B*r.theta+4*r.w-600000000*r.theta,?_⟩
    intro z hz
    unfold kernel base hinge extra negative atSlot near
    rw [up (by omega : 0 ≤ 100*(z+1)-r.theta),
      up (by omega : 0 ≤ 100*z-r.theta),up (by omega : 0 ≤ 100*(z-1)-r.theta),
      if_neg (by omega : ¬ z < 0),if_neg (by omega : z ≠ 0),
      if_neg (by omega : ¬(0 < z ∧ z ≤ ↑r.k))]
    unfold cube
    ipoly

def check (q : Input) (r : Row) : Bool :=
  let b := 100*r.B
  let c := 50*r.B-r.w
  let A : Int := 10000000000
  decide (q.fees = r.fees ∧ 0 ≤ r.theta ∧ r.k < q.k ∧ r.theta+100 ≤ 100*↑q.k ∧
    0 ≤ r.D ∧ r.D ≤ 2*r.w ∧ 0 ≤ b ∧ b ≤ 3*A ∧ 0 ≤ c ∧
    cube b ≤ 27*A*c*c ∧ b*b + 3*(b-2*c)*(b-2*c) ≤ 12*A*c) && q.test (kernel r)

theorem valid {q : Input} {r : Row} (h : check q r = true) : Valid q := by
  obtain ⟨p,t⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨e,ht,hk,he,lo,hi,hb,hs,hc,h3,h2⟩ := of_decide_eq_true p
  intro m n s
  rw [faithful (tails r ht hk he) t,e]
  exact sufficient ⟨by decide,hb,hs,hc,h3,h2⟩ lo hi m n s

#print axioms Insertion.Joint.valid
end Insertion.Joint
