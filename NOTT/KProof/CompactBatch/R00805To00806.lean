module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00805
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,7,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009340996552,[],[[331776849552900000,0,1,2],[229284834835300000,0,3,4],[86608099777000000,4,1,2],[6365695333600000,4,3,4],[179581894887700000,4,4,5],[797745258364000000000,5,5,6],[43304049888500000000,25,6,20,157],[13344280790000000,1,0],[13344280790000000,1,1],[13344280790000000,1,2],[13344280790000000,1,3],[13344280790000000,1,4],[13344280790000000,1,5],[13344280790000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,31,[28]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,7,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00805

namespace NOTTKernel.R00806
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,7,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008768412779,[],[[465389356669500000,0,1,2],[121946199233500000,4,1,2],[8963045643700000,4,3,4],[209551725125000000,4,4,5],[722034740948000000000,5,5,6],[60973099616750000000,25,6,20,157],[12526303970000000,1,0],[12526303970000000,1,1],[12526303970000000,1,2],[12526303970000000,1,3],[12526303970000000,1,4],[12526303970000000,1,5],[12526303970000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,48,[]⟩,⟨3,16,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,4,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,7,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00806
