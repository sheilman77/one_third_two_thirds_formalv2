module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07477
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004561901022,[],[[513512100283600000,0,1,2],[102078072153400000,0,3,4],[279885139345200000,0,4,5],[2322577220870000,7,3,4],[6279284335750000000,1,5],[1858210433530000,7,4,5],[7603168370000000,1,0],[7603168370000000,1,1],[7603168370000000,1,2],[7603168370000000,1,3],[7603168370000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,46,[1,20,22,34,45]⟩,⟨3,15,[14]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07477
