module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03365
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004240850957,[],[[666770444711200000,0,1,2],[180373850093100000,0,3,4],[81909532979900000,0,5,6],[287774352170000000,1,5],[681290122792000000,27,7958],[6058358510000000,1,0],[6058358510000000,1,1],[6058358510000000,1,2],[6058358510000000,1,3],[6058358510000000,1,4],[6058358510000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,35,[]⟩,⟨3,18,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,20,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,2,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03365

namespace NOTTKernel.R03366
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001260984200,[],[[257126605951500000,0,0,1],[534739772263200000,0,1,2],[96303751925700000,0,3,4],[75274987660100000,0,5,6],[3657289625950000000,1,6],[1801406000000000,1,0],[1801406000000000,1,1],[1801406000000000,1,2],[1801406000000000,1,3],[1801406000000000,1,4],[1801406000000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,44,[27]⟩,⟨3,33,[17]⟩,⟨5,2,[]⟩,⟨7,4,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,2,[]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03366

namespace NOTTKernel.R03367
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003519714863,[],[[742240385388500000,0,1,2],[161409523238700000,0,5,6],[963500913728000000,27,7958],[5028164090000000,1,0],[5028164090000000,1,1],[5028164090000000,1,2],[5028164090000000,1,3],[5028164090000000,1,4],[5028164090000000,1,5],[5028164090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,27,[]⟩,⟨3,12,[]⟩,⟨5,14,[]⟩,⟨7,2,[]⟩,⟨9,17,[]⟩,⟨11,2,[]⟩,⟨13,5,[]⟩,⟨15,1,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,0,[]⟩,⟨45,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,0,[]⟩,⟨61,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03367
