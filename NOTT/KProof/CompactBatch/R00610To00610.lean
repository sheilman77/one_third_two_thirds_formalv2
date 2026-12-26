module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00610
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062873885795,[],[[35251010414830000,7,4,5],[2370930604273000000000,5,5,6],[1474898958517000,12,2,5],[131453469786350000000,25,6,20,157],[89819836850000000,1,0],[89819836850000000,1,1],[89819836850000000,1,2],[89819836850000000,1,3],[89819836850000000,1,4],[89819836850000000,1,5],[89819836850000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,15,[]⟩,⟨23,9,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00610
