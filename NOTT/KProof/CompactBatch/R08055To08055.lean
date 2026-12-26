module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R08055
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030277097403,[],[[147999952468500000,4,4,5],[24771303083630000000,1,6],[2472805008734000000000,5,5,6],[3574390457847000,28,3,5,5],[43252996290000000,1,0],[43252996290000000,1,1],[43252996290000000,1,2],[43252996290000000,1,3],[43252996290000000,1,4],[43252996290000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08055
