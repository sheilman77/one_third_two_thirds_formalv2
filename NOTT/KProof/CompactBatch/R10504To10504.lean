module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10504
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013384552811,[],[[34694978489670000,7,4,5],[33618165807630000,7,5,6],[316868557027000000,6,6],[19120789730000000,1,0],[19120789730000000,1,1],[19120789730000000,1,2],[19120789730000000,1,3],[19120789730000000,1,4],[19120789730000000,1,5],[19120789730000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,2,[]⟩,⟨31,36,[1,2,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21,22,23,25,26,27,28,29,30,31,32,33,34,35]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,8,[1,2,3,4,5,6,7]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10504
