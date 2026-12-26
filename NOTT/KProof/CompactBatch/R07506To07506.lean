module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07506
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024465412356,[],[[324173935517800000,3,1,2,1],[63103366861700000,4,4,5],[28854876210270000,7,5,6],[162086967758900000000,25,6,20,157],[34950589080000000,1,0],[34950589080000000,1,1],[34950589080000000,1,2],[34950589080000000,1,3],[34950589080000000,1,4],[34950589080000000,1,5],[34950589080000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,11,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07506
