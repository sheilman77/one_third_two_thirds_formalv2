module

public import NOTT.KProof.Compact

@[expose] public section

namespace NOTTKernel.Sparse
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph
set_option autoImplicit false
set_option maxHeartbeats 4000000

def validateBoard (e : Evidence) (wire : List Int) (v : Gate.Image) : Bool :=
  match Direct.inspectDirect e.key.1 e.key.2 e.packet with
  | none => false
  | some a =>
    (checkOrder e.key.1).isSome &&
    (a.charges.price (top e.key.1) == 0) &&
    (Graph.view e.key.1 e.key.2 a.charges == wire) &&
    (testLink e.key.1 e.key.2 a.charges v).isSome

theorem board_ok {e : Evidence} {wire : List Int} {v : Gate.Image}
    (graph : Gate.build wire = some v)
    (h : validateBoard e wire v = true) : matchesBoard e wire = true := by
  unfold validateBoard at h
  unfold matchesBoard Direct.prepare
  cases ha : Direct.inspectDirect e.key.1 e.key.2 e.packet with
  | none => simp [ha] at h
  | some a =>
    simp only [ha, Bool.and_eq_true, beq_iff_eq, Option.isSome_iff_exists] at h
    rcases h with ⟨⟨⟨⟨s,hs⟩,ht⟩,hw⟩,⟨w,hl⟩⟩
    simp only [hs, Option.bind_eq_bind, Option.bind_some, dif_pos ht]
    rw [← hw] at graph
    split <;> rename_i he <;> split at he <;> rename_i hg
    all_goals
      have hv := hg.symm.trans graph
      cases hv <;> simp [hl] at he
    subst_vars
    simp [Board.data]

#print axioms board_ok
end NOTTKernel.Sparse
