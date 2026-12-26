import NOTT.Groups

namespace Insertion.Tables.Stop
open Coverage
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option Elab.async false

structure Target where
  lo : Int
  hi : Int
  A : Int
  fees : Fees
  m : Int
  k : Int

def one : Target := ⟨1000,8100,240000000000,
  ⟨0,0,60000000000,0,0,0,15600000000,28200000000,12000000000⟩,42000000000,0⟩
def two : Target := ⟨1000,8100,300000000000,
  ⟨0,0,60000000000,0,0,13800000000,12000000000,15000000000,12000000000⟩,85800000000,0⟩
def three : Target := ⟨1000,4000,156000000000,
  ⟨0,0,60000000000,0,0,0,8400000000,0,0⟩,70200000000,0⟩
def four : Target := ⟨4000,10500,156000000000,
  ⟨0,0,60000000000,0,0,0,8400000000,0,0⟩,78600000000,-2100000⟩

def grid (t : Target) (p : Panel) :=
  Grid.panel (max t.lo p.left) (min t.hi p.d.right) 48

def row (t : Target) (p : Panel) : Bool :=
  let g := grid t p
  decide (p.d.A=t.A ∧ p.row.fees=t.fees ∧ g.r ≤ p.d.right) &&
    g.reaches p.d p.row.fees.loss (g.line t.m t.k)

def check (t : Target) (ps : List Panel) :=
  chain (grid t) t.hi t.lo ps && ps.all (row t)

theorem first : check one capI = true := by decide +kernel
theorem second : check two capII = true := by decide +kernel
theorem third : check three capIIIa = true := by decide +kernel
theorem fourth : check four capIIIb = true := by decide +kernel

#print axioms Insertion.Tables.Stop.first
#print axioms Insertion.Tables.Stop.second
#print axioms Insertion.Tables.Stop.third
#print axioms Insertion.Tables.Stop.fourth
end Insertion.Tables.Stop
