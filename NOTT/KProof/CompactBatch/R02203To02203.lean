module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02203
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050406383397,[],[[48928995875800000,4,3,4],[38162323718310000,7,4,5],[23747361682520000000,1,6],[1448697115493000000000,5,5,6],[1878245297579000,13,2,4,5],[72009119140000000,1,0],[72009119140000000,1,1],[72009119140000000,1,2],[72009119140000000,1,3],[72009119140000000,1,4],[72009119140000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02203
