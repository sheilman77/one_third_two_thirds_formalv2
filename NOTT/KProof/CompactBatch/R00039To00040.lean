module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00039
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,3,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002881086325,[],[[327638333060300000,0,0,1],[375162589148800000,0,1,2],[281447280827600000,0,2,3],[1579981506880000000,1,5],[4801810540000000,1,0],[4801810540000000,1,1],[4801810540000000,1,2],[4801810540000000,1,3],[4801810540000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,46,[25]⟩,⟨2,18,[]⟩,⟨3,14,[]⟩,⟨4,0,[]⟩,⟨5,3,[]⟩,⟨6,0,[]⟩,⟨7,2,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,3,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00039

namespace NOTTKernel.R00040
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,3,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002509903668,[],[[308748443547200000,0,0,1],[389800171839600000,0,1,2],[286649402445900000,0,2,3],[1484381389510000000,1,5],[4183172780000000,1,0],[4183172780000000,1,1],[4183172780000000,1,2],[4183172780000000,1,3],[4183172780000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,48,[25]⟩,⟨2,18,[]⟩,⟨3,16,[]⟩,⟨4,0,[]⟩,⟨5,3,[]⟩,⟨6,0,[]⟩,⟨7,2,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,3,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00040
