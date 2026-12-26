import NOTT.TableReject

/- Score 3_0_0_2. Nonzero coefficients are the constant, three ranks
   and the indicator of 2 before 1. The names of states give their
   sets of labels, with a=1, b=2, c=3 and b before c. -/
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

inductive S | nil | a | b | ab | bc | abc deriving DecidableEq, Repr
open S

def U : Int := 2022221556
def V : Int := 911113130647
def P : Int := 9090909090909
def C : Int := -7017656730564

def mask : S → Nat
  | nil => 0 | a => 1 | b => 2 | ab => 3 | bc => 6 | abc => 7

def depth : S → Nat
  | nil => 0 | a | b => 1 | ab | bc => 2 | abc => 3

def below (s t : S) := (mask s &&& mask t)=mask s

def charge : S → Int
  | nil => 2*U+V | a | b => U+V | ab => V | bc => U | abc => 0

def suffix : S → Int
  | nil => U+2*U+3*V
  | a => 2*U+3*V
  | b => 2*V+3*U
  | ab => 3*V
  | bc => 3*U
  | abc => 0

/-- Strict free-slot paths. Each entry is the list of possible
    increases in score before the exterior price is included. -/
def increments : S → S → List Int
  | nil,a => [U]
  | nil,b => [U+P]
  | nil,ab => [U+2*U,U+P+2*U]
  | nil,bc => [U+P+2*V]
  | nil,abc => [U+2*U+3*V,U+P+2*U+3*V,U+P+2*V+3*U]
  | a,ab => [2*U]
  | a,abc => [2*U+3*V]
  | b,ab => [2*U]
  | b,bc => [2*V]
  | b,abc => [2*U+3*V,2*V+3*U]
  | ab,abc => [3*V]
  | bc,abc => [3*U]
  | _,_ => []

def ways (s t : S) : Int := ↑(increments s t).length
def fee (s t : S) : Int := (increments s t).sum + ways s t*charge s

def M : Net S where
  keys := [nil,a,b,ab,bc,abc]
  last := abc
  le := below
  size := depth
  ways := ways
  pay := fee
  price := charge
  refl := by intro i;cases i <;> unfold below <;> decide +kernel
  trans := by
    intro i j k
    unfold below
    cases i <;> cases j <;> cases k <;> decide +kernel
  final := by intro i;cases i <;> unfold below <;> decide +kernel
  bound := by intro i;cases i <;> decide +kernel
  triangular := by
    intro i _ j
    cases i <;> cases j <;> unfold below <;> decide +kernel
  counts := fun _ _ _ => Int.ofNat_nonneg _

def toward (i j : S) : S :=
  match i with
  | nil => if mask j % 2=1 then a else b
  | a => ab
  | b => if j=bc then bc else ab
  | _ => abc

theorem graded : M.Graded where
  price := rfl
  only := by
    intro i
    change below abc i → i=abc
    unfold below;cases i <;> decide +kernel
  bridge := by
    intro i j
    suffices below i j → i≠j → below i (toward i j) ∧ depth (toward i j)=depth i+1 ∧
        below (toward i j) j from fun h n => ⟨_,this h n⟩
    unfold below
    cases i <;> cases j <;> decide +kernel

theorem potential (g : S) : M.Potential suffix g where
  endCost := rfl
  price := by intro i _;change 0 ≤ charge i;cases i <;> decide +kernel
  charge := by
    intro i _ _ j
    change ways i j*suffix i ≤ fee i j+suffix j*ways i j
    cases i <;> cases j <;> decide +kernel

def initCount : S → Int
  | nil => 1
  | i => ways nil i

def initial : State S :=
  ⟨initCount,fun i => C*initCount i+(increments nil i).sum⟩

def keep (g : S) (x : State S) : State S :=
  ⟨fun i => if mask g &&& mask i=mask g then x.count i else 0,
   fun i => if mask g &&& mask i=mask g then x.cost i else 0⟩

noncomputable def diff (g : S) (x : State S) := M.strictPart (keep g x)
noncomputable def step (g : S) (x : State S) := join (keep g x) (diff g x)

theorem keep_eq (g : S) (x : State S) : M.keep g x=keep g x := by
  apply Transfer.ext <;> intro i <;> by_cases h : below g i <;>
    simp only [M,Net.keep,keep] <;> unfold below at * <;> simp [h]

theorem diff_eq (g : S) (x : State S) : M.diff g x=diff g x := by
  rw [Net.diff,keep_eq];rfl

theorem step_eq (g : S) (x : State S) : M.step g x=step g x := by
  rw [Net.step,keep_eq,diff_eq];rfl

#print axioms Insertion.Pilot.graded
#print axioms Insertion.Pilot.potential
end Insertion.Pilot
