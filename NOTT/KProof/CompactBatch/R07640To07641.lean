module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07640
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032717818036,[],[[21100127286090000,7,0,1],[14461562669640000,7,3,4],[23514452892420000,7,4,5],[19823729865770000,7,5,6],[105500636430450000000,25,6,20,157],[46739740050000000,1,0],[46739740050000000,1,1],[46739740050000000,1,2],[46739740050000000,1,3],[46739740050000000,1,4],[46739740050000000,1,5],[46739740050000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨15,5,[]⟩,⟨23,2,[]⟩,⟨31,5,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07640

namespace NOTTKernel.R07641
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013480676783,[],[[24318677221360000,7,3,4],[27416100289840000,7,4,5],[23683023183480000,7,5,6],[122910996526600000000,25,6,20,157],[19258109690000000,1,0],[19258109690000000,1,1],[19258109690000000,1,2],[19258109690000000,1,3],[19258109690000000,1,4],[19258109690000000,1,5],[19258109690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,4,[2,3]⟩,⟨23,0,[]⟩,⟨31,4,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07641
