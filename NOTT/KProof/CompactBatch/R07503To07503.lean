module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07503
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018171423600,[],[[114991201581100000,0,1,2],[281181795606900000,4,1,2],[57108293005850000,2,4,5],[20842862119350000,7,5,6],[209000271875800000,6,6],[7218152373110000,14],[25959176570000000,1,0],[25959176570000000,1,1],[25959176570000000,1,2],[25959176570000000,1,3],[25959176570000000,1,4],[25959176570000000,1,5],[25959176570000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,25,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,2,[]⟩,⟨67,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07503
