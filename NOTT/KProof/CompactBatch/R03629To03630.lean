module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03629
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,13],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006125798161,[],[[862662708979000000,0,1,2],[13152668378000000000,1,5],[598563004560000000,1,6],[8751140230000000,1,0],[8751140230000000,1,1],[8751140230000000,1,2],[8751140230000000,1,3],[8751140230000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,19,[13,14,15,16,17,18]⟩,⟨3,11,[7,8,9,10]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,13],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03629

namespace NOTTKernel.R03630
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006182224944,[],[[270609964201200000,0,1,2],[255394839461800000,4,1,2],[21860035687520000,7,5,6],[2553948394618000000,27,7958],[8831749920000000,1,0],[8831749920000000,1,1],[8831749920000000,1,2],[8831749920000000,1,3],[8831749920000000,1,4],[8831749920000000,1,5],[8831749920000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,28,[26]⟩,⟨3,11,[]⟩,⟨5,9,[]⟩,⟨7,1,[]⟩,⟨9,13,[11]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03630
