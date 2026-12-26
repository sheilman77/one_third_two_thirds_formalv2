module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07387
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010648346100,[],[[806110763293100000,0,0,1],[7085593729700000,7,0,1],[7103340973200000000,1,5],[5217736211290000,7,4,5],[17747243500000000,1,0],[17747243500000000,1,1],[17747243500000000,1,2],[17747243500000000,1,3],[17747243500000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07387

namespace NOTTKernel.R07388
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008429116032,[],[[530451760227200000,0,0,1],[253047810196600000,0,2,3],[7310051550090000,7,0,1],[7324100076810000000,1,5],[7029939857440000,7,4,5],[14048526720000000,1,0],[14048526720000000,1,1],[14048526720000000,1,2],[14048526720000000,1,3],[14048526720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,15,[1,7,8,9,13]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07388
