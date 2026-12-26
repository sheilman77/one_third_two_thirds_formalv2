module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00267
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218201447462867777990068,[],[[4257765275274247317845050000,7,0,1],[2069865280072621274982500000,2,2,3],[3737689680205006857694640000,7,3,4],[307701775439200000,24,4,1214711769170000,6827272709332647],[6979356585978498333970000000,1,0],[6979356585978498333970000000,1,1],[6979356585978498333970000000,1,2],[6979356585978498333970000000,1,3],[6979356585978498333970000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,20,[]⟩,⟨1,20,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,21,[2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]⟩,⟨15,20,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]⟩,⟨16,3,[]⟩,⟨17,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00267
