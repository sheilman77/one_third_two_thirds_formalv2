module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10999
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,1,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227437401315135265331880,[],[[6073558845850000000000000000,7,2,3],[212581847875365020000000000000000,5,3,4],[324994000000000000,24,4,1214711769170000,6827272709332647],[25451264290270530663760000000,1,0],[25451264290270530663760000000,1,1],[25451264290270530663760000000,1,2],[25451264290270530663760000000,1,3],[25451264290270530663760000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,1,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10999
