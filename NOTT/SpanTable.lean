import NOTT.Groups
import NOTT.Antichain

namespace Insertion.Tables.Span
open Coverage
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option Elab.async false

structure Target where
  last : Int
  x : Int
  y : Int
  w : Int
  m : Int

def mass : Target := ⟨7000,36000000000,36000000000,0,68250000000⟩
def wait : Target := ⟨4000,0,0,-15000000000,137838000000⟩
def left : Target := ⟨8121,72000000000,36000000000,0,77988000000⟩
def right : Target := ⟨8121,36000000000,72000000000,0,77988000000⟩

def grid (p : Panel) := Grid.panel p.left p.d.right 14

def row (t : Target) (p : Panel) : Bool :=
  let c := p.row.fees.mx-t.x
  decide (p.d.A=60000000000 ∧ 0 ≤ c ∧
    p.row.fees=⟨t.y+c,t.x+c,0,t.w,t.w,0,0,0,0⟩) &&
    (grid p).reaches p.d 0 ⟨t.m+c,t.m+c⟩

def check (t : Target) (ps : List Panel) :=
  chain grid t.last 1000 ps && ps.all (row t)

theorem mass_ok : check mass massGroup=true := by decide +kernel
theorem wait_ok : check wait waitGroup=true := by decide +kernel
theorem left_ok : check left heavyX=true := by decide +kernel
theorem right_ok : check right heavyY=true := by decide +kernel

variable {t : Target} {ps : List Panel} {q : Pair}

theorem reach (s : q.law.Setup) (paid : Paid q) (ant : q.mx+q.my ≤ q.law.S)
    (ok : check t ps=true) (sub : ∀ {p}, p ∈ ps → p ∈ panels)
    (r : 1000*q.law.P ≤ t.last*q.law.b) :
    t.m*q.law.S ≤ 60000000000*q.law.D + t.x*q.mx + t.y*q.my -
      2*t.w*q.wx - 2*t.w*q.wy := by
  obtain ⟨c,k⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨p,m,h⟩ := select s c (begin_at s) r
  have v := List.all_eq_true.mp k _ m
  simp only [row,Bool.and_eq_true,decide_eq_true_eq] at v
  obtain ⟨⟨e,f,j⟩,n⟩ := v
  have y := paid p (sub m) (Grid.upper h (Int.le_refl _))
  have z : p.row.fees.loss=0 := by rw [j]
  unfold Pair.Priced at y
  rw [z] at y
  have w := Grid.constant h (Grid.combine h n y)
  generalize p.row.fees.mx-t.x = b at w f j
  rw [e,j] at w
  simp only [Pair.balance,Int.zero_mul,Int.add_mul] at w
  have o := Int.mul_le_mul_of_nonneg_left ant f
  rw [Int.mul_add] at o
  omega

structure Bounds (q : Pair) : Prop where
  mass : 1000*q.law.P ≤ 7000*q.law.b →
    11375*q.law.S ≤ 10000*q.law.D + 6000*(q.mx+q.my)
  wait : 1000*q.law.P ≤ 4000*q.law.b →
    22973*q.law.S ≤ 10000*q.law.D + 5000*(q.wx+q.wy)
  left : 1000*q.law.P ≤ 8121*q.law.b →
    12998*q.law.S ≤ 10000*q.law.D + 12000*q.mx + 6000*q.my
  right : 1000*q.law.P ≤ 8121*q.law.b →
    12998*q.law.S ≤ 10000*q.law.D + 6000*q.mx + 12000*q.my

theorem bounds (s : q.law.Setup) (paid : Paid q) (ant : q.mx+q.my ≤ q.law.S) :
    Bounds q := by
  constructor
  · intro r
    have u := reach s paid ant mass_ok massGroup_mem r
    simp only [mass] at u;omega
  · intro r
    have u := reach s paid ant wait_ok waitGroup_mem r
    simp only [wait] at u;omega
  · intro r
    have u := reach s paid ant left_ok heavyX_mem r
    simp only [left] at u;omega
  · intro r
    have u := reach s paid ant right_ok heavyY_mem r
    simp only [right] at u;omega

#print axioms Insertion.Tables.Span.bounds
end Insertion.Tables.Span
