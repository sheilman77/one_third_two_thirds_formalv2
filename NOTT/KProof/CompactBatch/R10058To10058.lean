module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10058
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000176363819,[],[[399856033251700000,0,1,2],[222358964832600000,0,3,4],[347923511859800000,0,4,5],[2986442945280000000,1,5],[293939700000000,1,0],[293939700000000,1,1],[293939700000000,1,2],[293939700000000,1,3],[293939700000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,77,[1,2,14,16,17,20,21,23,29,31,34,35,37,41,42,45,46,48,54,58,59,62,63,65,66,68,69,71,72,75,76]⟩,⟨5,13,[8]⟩,⟨7,14,[6,10,13]⟩,⟨15,10,[1,5,6,8,9]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10058
