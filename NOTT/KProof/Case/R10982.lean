module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10982
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217665156707325691257724,[],[[6073558845850000000000000000,7,1,2],[113894412256802125000000000000000,5,2,3],[406237500000000000,24,3,1214711769170000,5941344852818647],[7383468843314228144310000000,1,0],[7383468843314228144310000000,1,1],[7383468843314228144310000000,1,2],[7383468843314228144310000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,3,[]⟩,⟨1,2,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10982
