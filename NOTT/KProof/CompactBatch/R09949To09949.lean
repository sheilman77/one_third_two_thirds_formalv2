module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09949
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005159720139,[],[[433431335801400000,0,1,2],[357331574302600000,0,3,4],[6018837679700000,0,4,5],[961465462100000,0,5,6],[27371597068100000,2,1,2],[4862195489220000,7,4,5],[5481690442390000000,1,6],[4414844358960000,7,5,6],[7371028770000000,1,0],[7371028770000000,1,1],[7371028770000000,1,2],[7371028770000000,1,3],[7371028770000000,1,4],[7371028770000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,24,[]⟩,⟨5,3,[]⟩,⟨7,5,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09949
