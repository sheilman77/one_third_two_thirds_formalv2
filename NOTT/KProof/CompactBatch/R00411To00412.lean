module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00411
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,7,55],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016985576013,[],[[141003069291400000,4,1,2],[26825865193780000,7,2,3],[29536913938540000,7,3,4],[15923631414620000000,1,6],[1363754763251000000000,5,4,6],[24265108590000000,1,0],[24265108590000000,1,1],[24265108590000000,1,2],[24265108590000000,1,3],[24265108590000000,1,4],[24265108590000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,11,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨9,5,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,7,55],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00411

namespace NOTTKernel.R00412
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,7,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015413991783,[],[[147680949145000000,4,1,2],[25778256819730000,7,2,3],[29726824132890000,7,3,4],[16133454784000000000,1,6],[1361538933715000000000,5,4,6],[22019988260000000,1,0],[22019988260000000,1,1],[22019988260000000,1,2],[22019988260000000,1,3],[22019988260000000,1,4],[22019988260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,12,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,7,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00412
