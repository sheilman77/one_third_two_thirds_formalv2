module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07462
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003611200467,[],[[690610185509900000,0,1,2],[84772124363200000,0,3,4],[105394202192700000,0,4,5],[5500126467890000,7,5,6],[32111111627650000000,25,6,20,157],[5158857810000000,1,0],[5158857810000000,1,1],[5158857810000000,1,2],[5158857810000000,1,3],[5158857810000000,1,4],[5158857810000000,1,5],[5158857810000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,32,[1,10,28,29,30]⟩,⟨3,12,[11]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,5,[4]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07462
