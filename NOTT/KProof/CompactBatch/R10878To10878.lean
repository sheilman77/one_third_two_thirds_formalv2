module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10878
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220694403366094908027634,[],[[2119300372173253368083410000,7,3,4],[4552276546237967291442850000,7,4,5],[92326422705081204903089000,13,2,4,5],[374761870410500000,24,5,1214711769170000,7714446721778647],[9971056993491513379390000000,1,0],[9971056993491513379390000000,1,1],[9971056993491513379390000000,1,2],[9971056993491513379390000000,1,3],[9971056993491513379390000000,1,4],[9971056993491513379390000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,1,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10878
