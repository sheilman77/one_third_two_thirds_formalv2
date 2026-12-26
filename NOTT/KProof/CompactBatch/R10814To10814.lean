module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10814
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,3,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006106125522,[],[[943916641127800000,0,1,2],[5618512763090000000,1,5],[10176875870000000,1,0],[10176875870000000,1,1],[10176875870000000,1,2],[10176875870000000,1,3],[10176875870000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[16]⟩,⟨3,50,[1,2,3,16,21,29,30,38,39,47]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[1,2,10]⟩,⟨15,0,[]⟩,⟨19,13,[1,2,10]⟩,⟨23,0,[]⟩,⟨27,4,[1]⟩,⟨31,0,[]⟩,⟨36,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,3,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10814
