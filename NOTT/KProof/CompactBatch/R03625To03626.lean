module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03625
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,5],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037220681218,[],[[338667828853400000,4,1,2],[33919955287080000000,1,6],[32266434229320000,7,5,6],[53172401740000000,1,0],[53172401740000000,1,1],[53172401740000000,1,2],[53172401740000000,1,3],[53172401740000000,1,4],[53172401740000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,24,[22,23]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03625

namespace NOTTKernel.R03626
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012863258772,[],[[511379321735700000,0,1,2],[164566332095600000,4,1,2],[15948801407310000,7,5,6],[1645663320956000000,27,7958],[18376083960000000,1,0],[18376083960000000,1,1],[18376083960000000,1,2],[18376083960000000,1,3],[18376083960000000,1,4],[18376083960000000,1,5],[18376083960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,2,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03626
