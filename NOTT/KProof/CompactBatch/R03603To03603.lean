module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03603
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,15,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001610636873,[],[[297805460900800000,0,1,2],[662057271269500000,0,2,3],[3010526291420000000,1,5],[1007802311180000000,1,6],[2300909820000000,1,0],[2300909820000000,1,1],[2300909820000000,1,2],[2300909820000000,1,3],[2300909820000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,42,[]⟩,⟨3,19,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,15,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03603
