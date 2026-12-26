module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01357
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001812152741,[],[[659980707399600000,0,1,2],[213333641997700000,0,2,3],[103520176714800000,0,3,4],[31891263130000000,1,3],[2291904736630000000,1,4],[3624305480000000,1,0],[3624305480000000,1,1],[3624305480000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨5,2,[]⟩,⟨7,4,[1]⟩,⟨9,6,[]⟩,⟨11,6,[1,2]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01357
