module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00257
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219118228111775321335958,[],[[4883088672081869086995440000,7,0,1],[91570120323201183691595000000000,5,1,3],[3174163908192452182159720000,7,3,4],[261310048091600000,24,4,1214711769170000,6827272709332647],[8812917883793585025750000000,1,0],[8812917883793585025750000000,1,1],[8812917883793585025750000000,1,2],[8812917883793585025750000000,1,3],[8812917883793585025750000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,20,[]⟩,⟨1,21,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,3,[]⟩,⟨17,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00257
