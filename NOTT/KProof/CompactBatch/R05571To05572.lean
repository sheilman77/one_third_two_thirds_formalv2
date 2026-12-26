module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R05571
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031363923066,[],[[193366892646500000,4,1,2],[31044385150550000,7,4,5],[1312894254686000000000,5,5,6],[928727021712000,12,3,5],[2720271282082000000,27,7958],[44805604380000000,1,0],[44805604380000000,1,1],[44805604380000000,1,2],[44805604380000000,1,3],[44805604380000000,1,4],[44805604380000000,1,5],[44805604380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,19,[]⟩,⟨3,10,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,19,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05571

namespace NOTTKernel.R05572
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031619856352,[],[[289337360876400000,4,1,2],[33406502353740000,7,4,5],[659939586854000000000,5,5,6],[212662960244000,12,3,5],[2893373608764000000,27,7958],[45171223360000000,1,0],[45171223360000000,1,1],[45171223360000000,1,2],[45171223360000000,1,3],[45171223360000000,1,4],[45171223360000000,1,5],[45171223360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,42,[]⟩,⟨3,16,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,13,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05572
