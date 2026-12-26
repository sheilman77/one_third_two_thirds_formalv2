module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01313
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003315175002,[],[[38670270872210000,7,2,3],[1488529138393000000000,5,3,5],[22659458255570000,7,5,6],[118924897441400000000,25,6,20,157],[4735964290000000,1,0],[4735964290000000,1,1],[4735964290000000,1,2],[4735964290000000,1,3],[4735964290000000,1,4],[4735964290000000,1,5],[4735964290000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,57,[1,29,30,31,48,49,50,51,52]⟩,⟨7,14,[11]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,8,[5,6]⟩,⟨31,0,[]⟩,⟨63,6,[1,2,3,4,5]⟩,⟨67,0,[]⟩,⟨71,2,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01313

namespace NOTTKernel.R01314
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,31,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006173170905,[],[[460828425032400000,0,1,2],[181604059393400000,4,1,2],[17596345618070000,7,5,6],[90802029696700000000,25,6,20,157],[8818815580000000,1,0],[8818815580000000,1,1],[8818815580000000,1,2],[8818815580000000,1,3],[8818815580000000,1,4],[8818815580000000,1,5],[8818815580000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,32,[22,23,24,25,26,27,28,29,30,31]⟩,⟨3,13,[9,10,11,12]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,14,[1,2,3,4,5,6,7,8,9,10,11,12,13]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01314
