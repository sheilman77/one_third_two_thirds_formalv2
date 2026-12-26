module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07595
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003925652647,[],[[510905215641700000,0,1,2],[214307535451700000,0,4,5],[45744965487150000,2,1,2],[9180738695800000,7,5,6],[91489930974300000,6,6],[5608075210000000,1,0],[5608075210000000,1,1],[5608075210000000,1,2],[5608075210000000,1,3],[5608075210000000,1,4],[5608075210000000,1,5],[5608075210000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,37,[25,26,29,31,32,33]⟩,⟨3,13,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[1,4]⟩,⟨63,3,[1,2]⟩,⟨65,2,[]⟩,⟨67,2,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07595
