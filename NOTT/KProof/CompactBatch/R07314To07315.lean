module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07314
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018112445358,[],[[168018584555100000,2,3,4],[32792566177960000,7,5,6],[168018584555100000000,25,6,20,157],[25874921940000000,1,0],[25874921940000000,1,1],[25874921940000000,1,2],[25874921940000000,1,3],[25874921940000000,1,4],[25874921940000000,1,5],[25874921940000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,13,[]⟩,⟨3,9,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,10,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07314

namespace NOTTKernel.R07315
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006007609468,[],[[783412402099200000,0,3,4],[8421434141900000,2,3,4],[9800977139260000,7,5,6],[50867479112200000000,25,6,20,157],[8582299240000000,1,0],[8582299240000000,1,1],[8582299240000000,1,2],[8582299240000000,1,3],[8582299240000000,1,4],[8582299240000000,1,5],[8582299240000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,16,[]⟩,⟨3,10,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,19,[1,5,6,7,12,13,14,15,16,17]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,2,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07315
