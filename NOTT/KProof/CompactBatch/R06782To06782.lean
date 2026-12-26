module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06782
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,5,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009975884310,[],[[337705164826100000,0,2,3],[16412095158990000,7,0,1],[24908694179200000,7,3,4],[849659902021000000000,5,4,6],[82060475794950000000,25,6,20,157],[14251263300000000,1,0],[14251263300000000,1,1],[14251263300000000,1,2],[14251263300000000,1,3],[14251263300000000,1,4],[14251263300000000,1,5],[14251263300000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,39,[]⟩,⟨2,7,[]⟩,⟨3,11,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,8,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,5,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06782
