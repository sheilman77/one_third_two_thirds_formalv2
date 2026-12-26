module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06664
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002488804722,[],[[646766169154200000,0,0,1],[323383084577100000,0,3,4],[2989222634740000000,1,5],[4148007870000000,1,0],[4148007870000000,1,1],[4148007870000000,1,2],[4148007870000000,1,3],[4148007870000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,39,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,11,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06664
