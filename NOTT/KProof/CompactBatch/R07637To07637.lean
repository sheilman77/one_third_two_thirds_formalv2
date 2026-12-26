module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07637
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093880588354,[],[[12474296528630000,7,3,4],[43762851735690000,7,4,5],[22015540994060000000,1,6],[2188142586784000000000,5,5,6],[134115126220000000,1,0],[134115126220000000,1,1],[134115126220000000,1,2],[134115126220000000,1,3],[134115126220000000,1,4],[134115126220000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07637
