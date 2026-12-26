module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06771
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002016956395,[],[[694357146207600000,0,0,1],[259205403630600000,0,3,4],[4647778928970000000,1,4],[4033912790000000,1,0],[4033912790000000,1,1],[4033912790000000,1,2],[4033912790000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,57,[1,2,13,16,28,29,32,39,45,50,51,53,55,56]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,14,[1,7,12,13]⟩,⟨7,3,[2]⟩,⟨11,2,[]⟩,⟨15,2,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06771
