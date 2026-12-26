module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00120
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,5,29],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042264559326,[],[[262574780075600000,4,1,2],[36871260996220000,7,2,3],[18506071430320000000,1,5],[1843563049811000000000,5,3,5],[70440932210000000,1,0],[70440932210000000,1,1],[70440932210000000,1,2],[70440932210000000,1,3],[70440932210000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,5,29],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00120

namespace NOTTKernel.R00121
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,5,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039525997032,[],[[268311514363200000,4,1,2],[36584424281840000,7,2,3],[24447878840840000000,1,5],[1220242210272000000000,5,3,5],[65876661720000000,1,0],[65876661720000000,1,1],[65876661720000000,1,2],[65876661720000000,1,3],[65876661720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,15,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,5,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00121
