module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00140
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,7,47],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008347913805,[],[[45888018036180000,7,2,3],[4111981963820000,7,4,5],[28572659755540000000,1,6],[2143926583561000000000,5,3,6],[11925591150000000,1,0],[11925591150000000,1,1],[11925591150000000,1,2],[11925591150000000,1,3],[11925591150000000,1,4],[11925591150000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,43,[]⟩,⟨7,11,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,7,47],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00140
