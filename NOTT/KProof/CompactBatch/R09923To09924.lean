module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09923
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009936151723,[],[[616325649331900000,0,3,4],[145840770714800000,4,1,2],[242611331215000000000,5,2,3],[110860340945700000,4,3,4],[10287770841490000000,1,5],[16560252870000000,1,0],[16560252870000000,1,1],[16560252870000000,1,2],[16560252870000000,1,3],[16560252870000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,13,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09923

namespace NOTTKernel.R09924
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010073964108,[],[[727346799030200000,0,3,4],[115993050497900000,4,1,2],[53095077372500000,4,3,4],[7913667790840000000,1,5],[245962945928000000000,5,4,5],[16789940180000000,1,0],[16789940180000000,1,1],[16789940180000000,1,2],[16789940180000000,1,3],[16789940180000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09924
