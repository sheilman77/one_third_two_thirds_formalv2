module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07598
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004886102334,[],[[527257516053700000,0,1,2],[200041745436600000,0,4,5],[47210992066500000,2,1,2],[1755212726400000,4,4,5],[8210155751740000,7,5,6],[47210992066500000000,25,6,20,157],[6980146190000000,1,0],[6980146190000000,1,1],[6980146190000000,1,2],[6980146190000000,1,3],[6980146190000000,1,4],[6980146190000000,1,5],[6980146190000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,44,[1,17,20,21,37,39,41,42]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07598
