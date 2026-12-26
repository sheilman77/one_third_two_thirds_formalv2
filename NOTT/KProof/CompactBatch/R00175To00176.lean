module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00175
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,0,29],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093437057309,[],[[23760382753120000,7,2,3],[34050817951370000,7,3,4],[17181137404530000000,1,5],[1702540897568000000000,5,4,5],[813798134414000,13,1,3,4],[155728428850000000,1,0],[155728428850000000,1,1],[155728428850000000,1,2],[155728428850000000,1,3],[155728428850000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,0,29],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00175

namespace NOTTKernel.R00176
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,0,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10092654723761,[],[[22358496442640000,7,2,3],[33995280098710000,7,3,4],[17152064588960000000,1,5],[1699764004936000000000,5,4,5],[965094335994000,13,1,3,4],[154424539600000000,1,0],[154424539600000000,1,1],[154424539600000000,1,2],[154424539600000000,1,3],[154424539600000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,0,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00176
