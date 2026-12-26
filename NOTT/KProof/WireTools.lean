module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph
set_option autoImplicit false

/-- A suggested wire must agree with every integer in the prepared board. -/
def matchesBoard (e : Evidence) (wire : List Int) : Bool :=
  match Direct.prepare e.key e.packet with
  | none => false
  | some u => u.val.b.data == wire

def checkWire (wire : List Int) (qs : List Gate.Choice) : Bool :=
  match Gate.build wire with
  | none => false
  | some v => v.verify qs

theorem fromWire (e : Evidence) (wire : List Int)
    (shape : matchesBoard e wire = true)
    (gates : checkWire wire e.choices = true) : Direct.single e = true := by
  unfold Direct.single
  cases eq : Direct.prepare e.key e.packet with
  | none => simp [matchesBoard, eq] at shape
  | some u =>
    simp only [matchesBoard, eq, beq_iff_eq] at shape
    unfold checkWire at gates
    rw [← shape, u.val.parsed] at gates
    exact gates

def wireHeader (wire : List Int) (qs : List Gate.Choice) : Bool :=
  match Gate.build wire with
  | none => false
  | some v =>
    v.validRest && 0 ≤ (v.get v.start v.last).2 && qs.map Gate.Choice.gate == v.gates

def onWire (wire : List Int) (q : Gate.Choice) : Bool :=
  match Gate.build wire with
  | none => false
  | some v => v.runOne v.start q

theorem appendOnWire {wire : List Int} {a b : List Gate.Choice}
    (left : a.all (onWire wire) = true) (right : b.all (onWire wire) = true) :
    (a ++ b).all (onWire wire) = true := by
  rw [List.all_append, left, right]
  <;> rfl

theorem checkPieces (wire : List Int) (qs : List Gate.Choice)
    (h : wireHeader wire qs = true)
    (all : qs.all (onWire wire) = true) : checkWire wire qs = true := by
  unfold checkWire
  cases eq : Gate.build wire with
  | none => simp [wireHeader, eq] at h
  | some v =>
    have e : onWire wire = v.runOne v.start := by
      funext q
      simp [onWire, eq]
    rw [e] at all
    simp only [wireHeader, eq] at h
    exact Bool.and_eq_true_iff.mpr ⟨h, all⟩

#print axioms checkPieces
#print axioms fromWire
end NOTTKernel
