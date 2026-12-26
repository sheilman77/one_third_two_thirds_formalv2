module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07671
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004613674744,[],[[903185548470300000,0,3,4],[5608977168000000,4,5,6],[45602737180850000000,25,6,20,157],[6590963920000000,1,0],[6590963920000000,1,1],[6590963920000000,1,2],[6590963920000000,1,3],[6590963920000000,1,4],[6590963920000000,1,5],[6590963920000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,30,[]⟩,⟨2,23,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩,⟨15,7,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07671
