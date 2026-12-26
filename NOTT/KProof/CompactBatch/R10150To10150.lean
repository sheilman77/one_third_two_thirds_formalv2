module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10150
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040435062388,[],[[29982607254840000,7,3,4],[35008696372580000,7,4,5],[17562112561130000000,1,6],[1750434818629000000000,5,5,6],[57764374840000000,1,0],[57764374840000000,1,1],[57764374840000000,1,2],[57764374840000000,1,3],[57764374840000000,1,4],[57764374840000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10150
