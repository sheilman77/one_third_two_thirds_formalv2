module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10523
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004795142555,[],[[433662091898100000,0,4,5],[482332285144900000,0,5,6],[21001405739250000,2,1,2],[4207131351500000000,1,6],[6850203650000000,1,0],[6850203650000000,1,1],[6850203650000000,1,2],[6850203650000000,1,3],[6850203650000000,1,4],[6850203650000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,39,[29,30,32,34,38]⟩,⟨5,27,[20]⟩,⟨7,18,[10,14]⟩,⟨15,12,[4,8,11]⟩,⟨31,10,[1,5,6,8,9]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10523
