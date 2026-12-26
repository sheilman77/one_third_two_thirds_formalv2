module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00721
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007488112457,[],[[422916683090400000,0,2,3],[28854165845480000,7,2,3],[82875031144200000,25,5,20000,143707],[61395798083200000000,25,6,20,157],[10697303510000000,1,0],[10697303510000000,1,1],[10697303510000000,1,2],[10697303510000000,1,3],[10697303510000000,1,4],[10697303510000000,1,5],[10697303510000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[]⟩,⟨2,20,[]⟩,⟨3,12,[]⟩,⟨5,22,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00721

namespace NOTTKernel.R00722
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004148764691,[],[[701473773646000000,0,2,3],[235307338735800000,0,5,6],[31609443809150000000,25,6,20,157],[5926806700000000,1,0],[5926806700000000,1,1],[5926806700000000,1,2],[5926806700000000,1,3],[5926806700000000,1,4],[5926806700000000,1,5],[5926806700000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,27,[]⟩,⟨2,20,[]⟩,⟨3,13,[]⟩,⟨5,20,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00722
