module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00416
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001459093008,[],[[333483278071100000,0,1,2],[572804052336300000,0,2,3],[50658690085200000,0,4,5],[4307829772420000000,1,5],[2431821680000000,1,0],[2431821680000000,1,1],[2431821680000000,1,2],[2431821680000000,1,3],[2431821680000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,33,[]⟩,⟨2,34,[21]⟩,⟨3,14,[6]⟩,⟨5,4,[]⟩,⟨7,7,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,10,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00416
