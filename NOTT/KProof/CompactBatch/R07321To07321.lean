module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07321
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001883009989,[],[[611786483947600000,0,0,1],[368403602807100000,0,3,4],[9904956622650000000,25,6,20,157],[2690014270000000,1,0],[2690014270000000,1,1],[2690014270000000,1,2],[2690014270000000,1,3],[2690014270000000,1,4],[2690014270000000,1,5],[2690014270000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,68,[]⟩,⟨2,5,[]⟩,⟨3,10,[]⟩,⟨5,15,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07321
