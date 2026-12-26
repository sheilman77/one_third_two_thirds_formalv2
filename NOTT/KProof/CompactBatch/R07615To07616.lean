module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07615
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011380285273,[],[[124742539730900000,2,1,2],[37525746026910000,7,3,4],[1257723808073000000000,5,4,6],[124742539730900000000,25,6,20,157],[16257550390000000,1,0],[16257550390000000,1,1],[16257550390000000,1,2],[16257550390000000,1,3],[16257550390000000,1,4],[16257550390000000,1,5],[16257550390000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,36,[]⟩,⟨3,15,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,9,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07615

namespace NOTTKernel.R07616
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008106030177,[],[[124159464398700000,2,1,2],[37584053560130000,7,3,4],[1275216068039000000000,5,4,6],[124159464398700000000,25,6,20,157],[11580043110000000,1,0],[11580043110000000,1,1],[11580043110000000,1,2],[11580043110000000,1,3],[11580043110000000,1,4],[11580043110000000,1,5],[11580043110000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,36,[]⟩,⟨3,15,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,9,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07616
