module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R08528
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005399491755,[],[[333130899895900000,0,3,4],[629241219005000000,0,4,5],[3770501669560000000,1,6],[7713559650000000,1,0],[7713559650000000,1,1],[7713559650000000,1,2],[7713559650000000,1,3],[7713559650000000,1,4],[7713559650000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,38,[]⟩,⟨5,18,[]⟩,⟨7,12,[]⟩,⟨11,11,[8]⟩,⟨15,5,[4]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08528

namespace NOTTKernel.R08529
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005040633178,[],[[354641028548900000,0,3,4],[597426107701900000,0,4,5],[4800487279460000000,1,6],[7200904540000000,1,0],[7200904540000000,1,1],[7200904540000000,1,2],[7200904540000000,1,3],[7200904540000000,1,4],[7200904540000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,26,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,10,[]⟩,⟨15,6,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08529

namespace NOTTKernel.R08530
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004200633269,[],[[367600242901600000,0,3,4],[587738991222400000,0,4,5],[4472077492270000000,1,6],[6000904670000000,1,0],[6000904670000000,1,1],[6000904670000000,1,2],[6000904670000000,1,3],[6000904670000000,1,4],[6000904670000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,26,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,9,[8]⟩,⟨15,6,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08530
