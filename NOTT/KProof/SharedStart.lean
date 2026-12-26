module

public import NOTT.KProof.Compact

@[expose] public section

/- Compute the initial cells once per board. Neither the source of the proposed
   cells nor the program that generated them enters the proof of their equality. -/
namespace NOTTKernel.SharedStart
open Insertion.Gate Sparse
set_option autoImplicit false

def headerAt (v : Image) (s : Cells) (qs : List Choice) : Bool :=
  v.validRest && 0 ≤ (read v s v.last).2 && qs.map Choice.gate == v.gates

def rootAt (v : Image) (s : Cells) (g : Nat) : Option Jobs :=
  expand v 128 g (advance v true g s) []

variable {v : Image} {s : Cells} {qs : List Choice} {g : Nat} {j : Jobs}

theorem header (startEq : start v = s) (ok : headerAt v s qs = true) :
    Sparse.header v qs = true := by
  subst s
  exact ok

theorem root (startEq : start v = s) (ok : rootAt v s g = some j) :
    beginGate v g = some j := by
  subst s
  exact ok

theorem batch (startEq : start v = s) (ok : qs.all (runOne v s) = true) :
    qs.all (runOne v (start v)) = true := by
  rw [startEq]
  exact ok

#print axioms header
#print axioms root
#print axioms batch
end NOTTKernel.SharedStart
