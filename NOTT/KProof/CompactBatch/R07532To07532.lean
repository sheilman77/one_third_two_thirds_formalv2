module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07532
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011968880646,[],[[164763109982300000,0,1,2],[299966776072300000,4,1,2],[110237790207000000000,5,0,2],[28914247839570000000,1,5],[23530333787310000,7,4,5],[19948134410000000,1,0],[19948134410000000,1,1],[19948134410000000,1,2],[19948134410000000,1,3],[19948134410000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,14,[12,13]⟩,⟨3,5,[4]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07532
