module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00593
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065199262429,[],[[21214836540290000,7,4,5],[1501125094233000000000,5,5,6],[2878516345971000,12,2,5],[174943745288350000000,25,6,20,157],[93141803470000000,1,0],[93141803470000000,1,1],[93141803470000000,1,2],[93141803470000000,1,3],[93141803470000000,1,4],[93141803470000000,1,5],[93141803470000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,0,[]⟩,⟨3,6,[]⟩,⟨5,20,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00593
