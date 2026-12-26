module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07537
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,1,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015057621912,[],[[34694978489670000,7,3,4],[33618165807630000,7,4,5],[316868557027000000,6,5],[25096036520000000,1,0],[25096036520000000,1,1],[25096036520000000,1,2],[25096036520000000,1,3],[25096036520000000,1,4],[25096036520000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,26,[1,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,8,[1,2,3,4,5,6,7]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,1,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07537
