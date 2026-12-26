module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06649
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004438085406,[],[[878535359373400000,0,0,1],[36736587407900000,0,5,6],[4277174618570000,7,5,6],[41956307032900000,6,6],[6340122010000000,1,0],[6340122010000000,1,1],[6340122010000000,1,2],[6340122010000000,1,3],[6340122010000000,1,4],[6340122010000000,1,5],[6340122010000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,37,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,17,[]⟩,⟨7,3,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,13,[]⟩,⟨67,2,[]⟩,⟨69,6,[]⟩,⟨71,2,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06649

namespace NOTTKernel.R06650
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016762786818,[],[[10786488203050000,7,0,1],[10100005296770000,7,5,6],[68327018297140000,14],[53932441015250000000,25,6,20,157],[23946838310000000,1,0],[23946838310000000,1,1],[23946838310000000,1,2],[23946838310000000,1,3],[23946838310000000,1,4],[23946838310000000,1,5],[23946838310000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,16,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨74,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06650

namespace NOTTKernel.R06651
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009449007169,[],[[843468293052300000,0,0,1],[5387844310120000,7,0,1],[4877482074530000,7,5,6],[26939221550600000000,25,6,20,157],[13498581670000000,1,0],[13498581670000000,1,1],[13498581670000000,1,2],[13498581670000000,1,3],[13498581670000000,1,4],[13498581670000000,1,5],[13498581670000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,35,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06651
