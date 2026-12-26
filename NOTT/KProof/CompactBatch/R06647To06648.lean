module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06647
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,10],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001098682962,[],[[947368421052600000,0,0,1],[5264989033010000000,1,5],[1831138270000000,1,0],[1831138270000000,1,1],[1831138270000000,1,2],[1831138270000000,1,3],[1831138270000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,56,[1,2,3,21,36,37,51]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,20,[1,2,15]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[1]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,10],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06647

namespace NOTTKernel.R06648
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000414602712,[],[[950495049505000000,0,0,1],[4951186054020000000,1,5],[691004520000000,1,0],[691004520000000,1,1],[691004520000000,1,2],[691004520000000,1,3],[691004520000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,77,[1,2,3,14,30,40,50,51,59,70,74]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,25,[1,2,8,18,22]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[1,5]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06648
