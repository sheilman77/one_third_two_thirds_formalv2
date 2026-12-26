module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03557
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002328714631,[],[[254902692150400000,0,1,2],[703063212244100000,0,2,3],[257527099640000000,1,4],[3953644843020000000,1,5],[3881191050000000,1,0],[3881191050000000,1,1],[3881191050000000,1,2],[3881191050000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨2,51,[25,26,27,33,38,39,46,47]⟩,⟨3,25,[7,14,20,21]⟩,⟨5,15,[6]⟩,⟨7,21,[1,2,3,11,16,17]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,4,[1]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03557

namespace NOTTKernel.R03558
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000409235191,[],[[333499969454400000,0,1,2],[592519961889500000,0,2,3],[32883987724600000,0,4,5],[4110290151810000000,1,5],[682058650000000,1,0],[682058650000000,1,1],[682058650000000,1,2],[682058650000000,1,3],[682058650000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,69,[1,20,29,45,46,47,53,58,64,65]⟩,⟨3,22,[7,13,19]⟩,⟨5,6,[]⟩,⟨7,14,[1,2,11]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03558
