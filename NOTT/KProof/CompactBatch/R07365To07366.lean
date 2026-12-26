module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07365
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008581766242,[],[[868943299132100000,0,0,1],[4067602931400000,7,0,1],[8673904792550000,2,4,5],[3235683265480000,7,5,6],[20338014657000000000,25,6,20,157],[12259666060000000,1,0],[12259666060000000,1,1],[12259666060000000,1,2],[12259666060000000,1,3],[12259666060000000,1,4],[12259666060000000,1,5],[12259666060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,37,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07365

namespace NOTTKernel.R07366
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005660971007,[],[[875753107330300000,0,0,1],[3572808811930000,7,0,1],[9793190450800000,2,4,5],[3320433552940000,7,5,6],[17864044059650000000,25,6,20,157],[8087101440000000,1,0],[8087101440000000,1,1],[8087101440000000,1,2],[8087101440000000,1,3],[8087101440000000,1,4],[8087101440000000,1,5],[8087101440000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,77,[1]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,16,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07366
