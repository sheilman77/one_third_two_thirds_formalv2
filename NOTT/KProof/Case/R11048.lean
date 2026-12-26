module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11048
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219503791206694218064305,[],[[6073558845850000000000000000,7,2,3],[113894412256802125000000000000000,5,3,4],[406237500000000000,24,4,1214711769170000,6827272709332647],[9584044073388436128610000000,1,0],[9584044073388436128610000000,1,1],[9584044073388436128610000000,1,2],[9584044073388436128610000000,1,3],[9584044073388436128610000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,4,[]⟩,⟨1,3,[]⟩,⟨3,2,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11048
