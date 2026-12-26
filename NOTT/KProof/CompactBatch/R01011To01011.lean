module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01011
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035221941894,[],[[302434283669300000,4,1,2],[34878285816530000,7,4,5],[463485744960000000000,5,5,6],[151217141834650000000,25,6,20,157],[50317059850000000,1,0],[50317059850000000,1,1],[50317059850000000,1,2],[50317059850000000,1,3],[50317059850000000,1,4],[50317059850000000,1,5],[50317059850000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[]⟩,⟨2,50,[]⟩,⟨3,20,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01011
