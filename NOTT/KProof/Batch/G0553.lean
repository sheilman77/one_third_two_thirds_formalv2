module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07619
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002837240902,[],[[477901008396600000,0,1,2],[66412582874600000,2,1,2],[19463691292710000,7,3,4],[618117471778000000000,5,4,6],[66412582874600000000,25,6,20,157],[4053201290000000,1,0],[4053201290000000,1,1],[4053201290000000,1,2],[4053201290000000,1,3],[4053201290000000,1,4],[4053201290000000,1,5],[4053201290000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,48,[]⟩,⟨3,22,[]⟩,⟨5,4,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07619
