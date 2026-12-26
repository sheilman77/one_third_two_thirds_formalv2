module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00248
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215573288292352512521956,[],[[13936347417667118388936200000,4,1,2],[5376741474966644080553190000,7,2,3],[180945980225312877768163000000000,5,3,5],[293673097046800000,24,5,1214711769170000,7714446721778647],[1435865203920854203260000000,1,0],[1435865203920854203260000000,1,1],[1435865203920854203260000000,1,2],[1435865203920854203260000000,1,3],[1435865203920854203260000000,1,4],[1435865203920854203260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,18,[]⟩,⟨1,12,[]⟩,⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,19,[10]⟩,⟨7,9,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00248
