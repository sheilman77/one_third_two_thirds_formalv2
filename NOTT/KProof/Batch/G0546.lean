module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07527
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003083027328,[],[[475416497358800000,0,1,2],[485574969524600000,0,3,4],[3905991690540000000,1,5],[5138378880000000,1,0],[5138378880000000,1,1],[5138378880000000,1,2],[5138378880000000,1,3],[5138378880000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,30,[29]⟩,⟨3,12,[]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07527
