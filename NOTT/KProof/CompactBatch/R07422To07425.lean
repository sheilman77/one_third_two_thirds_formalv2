module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07422
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,2,18],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013689021960,[],[[542140454862800000,0,3,4],[156452945544900000,4,1,2],[156452945544900000,4,3,4],[12128196506300000000,1,5],[238998393504000000000,5,4,5],[22815036600000000,1,0],[22815036600000000,1,1],[22815036600000000,1,2],[22815036600000000,1,3],[22815036600000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,22,[]⟩,⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨50,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,2,18],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07422

namespace NOTTKernel.R07423
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,2,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013865187456,[],[[276329516731100000,4,1,2],[375640012078300000,4,3,4],[20032692275580000000,1,5],[1479346348924000000000,5,4,5],[23108645760000000,1,0],[23108645760000000,1,1],[23108645760000000,1,2],[23108645760000000,1,3],[23108645760000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,2,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,2,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07423

namespace NOTTKernel.R07424
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,2,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016311157236,[],[[140295500709300000,2,1,2],[373427977462400000,4,3,4],[17326236318010000000,1,5],[1729905105595000000000,5,4,5],[27185262060000000,1,0],[27185262060000000,1,1],[27185262060000000,1,2],[27185262060000000,1,3],[27185262060000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,2,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,20,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,2,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07424

namespace NOTTKernel.R07425
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,2,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009169163514,[],[[426074919843300000,0,3,4],[98741497515100000,2,1,2],[197482995030200000,3,3,4,4],[11395721753720000000,1,5],[651546919510000000000,5,4,5],[15281939190000000,1,0],[15281939190000000,1,1],[15281939190000000,1,2],[15281939190000000,1,3],[15281939190000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,11,[]⟩,⟨3,6,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,2,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07425
