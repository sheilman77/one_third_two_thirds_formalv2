module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10134
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨27720000000000,277241233106680920,[1,1,1,2,1,3,3,3,6,2,5,8,8,22,6,28],[[5222190674513736000000,0,3,4],[6423119647493472000000,0,4,5],[4794490208870208000000,0,5,6],[3581108657751240000000,15],[53746254025002000000000,1,6],[58904438115600000000,1,0],[58904438115600000000,1,1],[58904438115600000000,1,2],[58904438115600000000,1,3],[58904438115600000000,1,4],[58904438115600000000,1,5],[1,33,5,0,107433259732537200000000000],[1,34,5,1,107433259732537200000000000],[1,33,7,0,107433259732537200000000000],[1,34,7,1,35811086577512400000000000],[1,33,15,0,107433259732537200000000000],[1,34,15,1,35811086577512400000000000],[1,33,23,0,107433259732537200000000000],[1,34,23,1,35811086577512400000000000],[1,33,31,0,214866519465074400000000000],[1,34,31,1,35811086577512400000000000],[1,33,39,0,107433259732537200000000000],[1,34,39,1,21486651946507440000000000],[1,33,47,0,214866519465074400000000000],[1,34,47,1,26858314933134300000000000],[1,33,55,0,214866519465074400000000000],[1,34,55,1,26858314933134300000000000],[1,33,63,0,644599558395223200000000000],[1,34,63,1,29299979927055600000000000],[1,33,95,0,214866519465074400000000000],[1,34,95,1,35811086577512400000000000],[1,33,127,0,859466077860297600000000000],[1,34,127,1,30695217066439200000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,16,[]⟩,⟨5,48,[39,47]⟩,⟨7,14,[]⟩,⟨15,5,[4]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10134

namespace NOTTKernel.R10135
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,35],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071853741890,[],[[10526980651410000,7,4,5],[25102648202700000000,1,6],[2500000000000000000000,5,5,6],[3947301934859000,28,3,5,5],[102648202700000000,1,0],[102648202700000000,1,1],[102648202700000000,1,2],[102648202700000000,1,3],[102648202700000000,1,4],[102648202700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,35],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10135

namespace NOTTKernel.R10136
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068948472453,[],[[10526980651410000,7,4,5],[25098497817790000000,1,6],[2500000000000000000000,5,5,6],[3947301934859000,28,3,5,5],[98497817790000000,1,0],[98497817790000000,1,1],[98497817790000000,1,2],[98497817790000000,1,3],[98497817790000000,1,4],[98497817790000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10136

namespace NOTTKernel.R10137
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054836268235,[],[[8580688522000000,7,4,5],[25078337526050000000,1,6],[2500000000000000000000,5,5,6],[4141931147800000,28,3,5,5],[78337526050000000,1,0],[78337526050000000,1,1],[78337526050000000,1,2],[78337526050000000,1,3],[78337526050000000,1,4],[78337526050000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10137

namespace NOTTKernel.R10138
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058608322038,[],[[13550517438000000,7,4,5],[25083726174340000000,1,6],[2500000000000000000000,5,5,6],[3644948256200000,28,3,5,5],[83726174340000000,1,0],[83726174340000000,1,1],[83726174340000000,1,2],[83726174340000000,1,3],[83726174340000000,1,4],[83726174340000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10138

namespace NOTTKernel.R10139
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052798510856,[],[[11410031250420000,7,4,5],[25075426444080000000,1,6],[2500000000000000000000,5,5,6],[3858996874958000,28,3,5,5],[75426444080000000,1,0],[75426444080000000,1,1],[75426444080000000,1,2],[75426444080000000,1,3],[75426444080000000,1,4],[75426444080000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10139
