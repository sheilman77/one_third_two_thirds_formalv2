module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10863
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216174409114509267224685,[],[[5539342229985908848996550000,2,2,3],[5318193996306522189308160000,7,3,4],[470980474100900000,24,4,1214711769170000,6827272709332647],[2925279889018534449370000000,1,0],[2925279889018534449370000000,1,1],[2925279889018534449370000000,1,2],[2925279889018534449370000000,1,3],[2925279889018534449370000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,11,[1,3,4,5,7,8,9,10]⟩,⟨15,4,[1,2,3]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10863
