module

public import NOTT.Direct
public import NOTT.KProof.Codec

@[expose] public section

namespace NOTTKernel
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 32000

def header (e : Evidence) : Bool :=
  match Direct.prepare e.key e.packet with
  | none => false
  | some u =>
    let v := u.val.v
    v.validRest && 0 ≤ (v.get v.start v.last).2 && e.choices.map Gate.Choice.gate == v.gates

def gateOK (k : Node) (p : Replay.Packet) (q : Gate.Choice) : Bool :=
  match Direct.prepare k p with
  | none => false
  | some u => u.val.v.runOne u.val.v.start q

def Gates (k : Node) (p : Replay.Packet) (qs : List Gate.Choice) : Prop :=
  qs.all (gateOK k p) = true

theorem gatesNil (k : Node) (p : Replay.Packet) : Gates k p [] := rfl

theorem gatesCons {k : Node} {p : Replay.Packet} {q : Gate.Choice} {qs : List Gate.Choice}
    (first : gateOK k p q = true) (rest : Gates k p qs) : Gates k p (q :: qs) := by
  unfold Gates at *
  rw [List.all_cons]
  exact Bool.and_eq_true_iff.mpr ⟨first, rest⟩

theorem assemble (e : Evidence) (h : header e = true)
    (all : Gates e.key e.packet e.choices) : Direct.single e = true := by
  unfold header at h
  unfold Gates at all
  unfold Direct.single
  cases eq : Direct.prepare e.key e.packet with
  | none => simp [eq] at h
  | some u =>
    have a : gateOK e.key e.packet = u.val.v.runOne u.val.v.start := by
      funext q
      simp [gateOK, eq]
    rw [a] at all
    simp only [eq] at h
    exact Bool.and_eq_true_iff.mpr ⟨h, all⟩

#print axioms assemble
end NOTTKernel
