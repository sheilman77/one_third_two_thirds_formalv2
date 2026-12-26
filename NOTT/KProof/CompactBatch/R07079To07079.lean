module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07079
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,11,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000754374264,[],[[924562462281200000,0,0,1],[18105009052500000,0,3,4],[24140012070000000,0,4,5],[16596258298150000000,25,6,20,157],[1077677520000000,1,0],[1077677520000000,1,1],[1077677520000000,1,2],[1077677520000000,1,3],[1077677520000000,1,4],[1077677520000000,1,5],[1077677520000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,52,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,19,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,11,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07079
