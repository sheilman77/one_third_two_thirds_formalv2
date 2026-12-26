module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07573
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059580631607,[],[[850694444444000000000,5,5,6],[5000000000000000,12,3,5],[207465277777800000000,25,6,20,157],[85115188010000000,1,0],[85115188010000000,1,1],[85115188010000000,1,2],[85115188010000000,1,3],[85115188010000000,1,4],[85115188010000000,1,5],[85115188010000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07573

namespace NOTTKernel.R07574
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051358372044,[],[[1494175627240000000000,5,5,6],[5000000000000000,12,3,5],[175291218638000000000,25,6,20,157],[73369102920000000,1,0],[73369102920000000,1,1],[73369102920000000,1,2],[73369102920000000,1,3],[73369102920000000,1,4],[73369102920000000,1,5],[73369102920000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07574
