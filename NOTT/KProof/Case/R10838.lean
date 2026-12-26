module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10838
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003361125755,[],[[580473246642500000,0,1,2],[396503943722000000,0,2,3],[2309003215060000000,1,4],[6722251510000000,1,0],[6722251510000000,1,1],[6722251510000000,1,2],[6722251510000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨3,6,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10838
