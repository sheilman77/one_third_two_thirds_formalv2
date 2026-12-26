module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11000
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219800028735844080698722,[],[[3718359705177180061880430000,7,2,3],[4214378993262017324944370000,7,3,4],[346944773256100000,24,4,1214711769170000,6827272709332647],[10176519131445219043610000000,1,0],[10176519131445219043610000000,1,1],[10176519131445219043610000000,1,2],[10176519131445219043610000000,1,3],[10176519131445219043610000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11000
