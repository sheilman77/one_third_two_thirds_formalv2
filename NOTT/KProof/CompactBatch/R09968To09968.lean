module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09968
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005916333983,[],[[717402860954100000,0,1,2],[115614584669800000,4,1,2],[59865641679600000,4,4,5],[10720143175340000000,1,6],[8451905690000000,1,0],[8451905690000000,1,1],[8451905690000000,1,2],[8451905690000000,1,3],[8451905690000000,1,4],[8451905690000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,25,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09968
