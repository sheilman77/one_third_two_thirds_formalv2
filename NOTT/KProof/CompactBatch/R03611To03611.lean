module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03611
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,5],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042418617101,[],[[338726646363100000,4,1,2],[33933262660740000000,1,6],[32254670727380000,7,5,6],[60598024430000000,1,0],[60598024430000000,1,1],[60598024430000000,1,2],[60598024430000000,1,3],[60598024430000000,1,4],[60598024430000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,22,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03611
