module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10004
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042077281484,[],[[35783333333330000,7,3,4],[333333333333300000,4,4,5],[15501777068790000000,1,6],[1544166666667000000000,5,5,6],[60110402120000000,1,0],[60110402120000000,1,1],[60110402120000000,1,2],[60110402120000000,1,3],[60110402120000000,1,4],[60110402120000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10004

namespace NOTTKernel.R10005
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035638704044,[],[[35783333333330000,7,3,4],[333333333333300000,4,4,5],[24459061700330000000,1,6],[647518406735000000000,5,5,6],[50912434350000000,1,0],[50912434350000000,1,1],[50912434350000000,1,2],[50912434350000000,1,3],[50912434350000000,1,4],[50912434350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10005
