module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10514
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨27720000000000,277482138551901360,[1,1,1,2,1,3,3,3,1,4,7,10,1,4,7,10,2,10,24,44],[[5380672953506004000000,2,1,2],[280888405695097200000,7,4,5],[364995512964759600000000,1,6],[338842412902224000000,7,5,6],[2371807109369544000000,20],[403055074144800000000,1,0],[403055074144800000000,1,1],[403055074144800000000,1,2],[403055074144800000000,1,3],[403055074144800000000,1,4],[403055074144800000000,1,5],[1,33,3,0,284616853124345280000000000],[1,34,3,1,142308426562172640000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,58,[1,2,11,12,13,17,19,20,21,22,23,27,28,29,30,31,32,39,43,44,45,46,47,48,52,53,54,55,56,57]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,6,[2,3,4,5]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10514
