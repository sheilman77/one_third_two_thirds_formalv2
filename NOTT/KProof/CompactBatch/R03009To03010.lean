module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03009
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009294931876,[],[[157096344025800000,0,4,5],[66906899093600000,4,1,2],[34477024771110000,7,2,3],[2156132545847000000000,5,3,5],[12928977786750000000,1,6],[864562614583000000000,5,5,6],[13278474110000000,1,0],[13278474110000000,1,1],[13278474110000000,1,2],[13278474110000000,1,3],[13278474110000000,1,4],[13278474110000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,59,[]⟩,⟨7,21,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03009

namespace NOTTKernel.R03010
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009691040058,[],[[93257100902000000,4,1,2],[42300173692280000,7,2,3],[2418705810876000000000,5,3,5],[18126959926460000000,1,6],[607394252524000000000,5,5,6],[13844342940000000,1,0],[13844342940000000,1,1],[13844342940000000,1,2],[13844342940000000,1,3],[13844342940000000,1,4],[13844342940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,58,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03010
