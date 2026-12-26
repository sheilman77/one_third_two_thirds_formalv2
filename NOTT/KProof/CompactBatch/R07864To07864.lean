module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07864
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003791665416,[],[[909090909090900000,0,3,4],[9097228533270000000,1,5],[6319442360000000,1,0],[6319442360000000,1,1],[6319442360000000,1,2],[6319442360000000,1,3],[6319442360000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,15,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨15,4,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07864
