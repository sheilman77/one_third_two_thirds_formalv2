module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10049
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006778435014,[],[[448486418349300000,0,3,4],[91471877492850000,2,1,2],[18294375498570000,7,3,4],[277915147960000000,1,5],[18304058977160000000,1,6],[9683478590000000,1,0],[9683478590000000,1,1],[9683478590000000,1,2],[9683478590000000,1,3],[9683478590000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,43,[]⟩,⟨5,18,[]⟩,⟨7,14,[]⟩,⟨15,14,[1,2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10049

namespace NOTTKernel.R10050
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006107360427,[],[[846541133823400000,0,3,4],[38364716544150000,2,1,2],[7681668109440000000,1,6],[8724800610000000,1,0],[8724800610000000,1,1],[8724800610000000,1,2],[8724800610000000,1,3],[8724800610000000,1,4],[8724800610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,40,[28]⟩,⟨5,18,[]⟩,⟨7,12,[]⟩,⟨15,9,[1,2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10050
