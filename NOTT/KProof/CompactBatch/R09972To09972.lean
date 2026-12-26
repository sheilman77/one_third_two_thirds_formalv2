module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09972
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002625452067,[],[[746975331026100000,0,1,2],[199404065433300000,0,5,6],[1601999930090000000,1,4],[3767561715590000000,1,6],[3750645810000000,1,0],[3750645810000000,1,1],[3750645810000000,1,2],[3750645810000000,1,3],[3750645810000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,41,[1,24,40]⟩,⟨5,3,[]⟩,⟨7,6,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09972
