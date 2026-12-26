module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07310
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000723796914,[],[[640061891560800000,0,0,1],[331313261556300000,0,3,4],[2863691016480000000,1,5],[1206328190000000,1,0],[1206328190000000,1,1],[1206328190000000,1,2],[1206328190000000,1,3],[1206328190000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,56,[42,43,47,51]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,4,[1]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07310

namespace NOTTKernel.R07311
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032415787243,[],[[167076759134350000,2,3,4],[32734056157530000,7,5,6],[338505920156000000,6,6],[46308267490000000,1,0],[46308267490000000,1,1],[46308267490000000,1,2],[46308267490000000,1,3],[46308267490000000,1,4],[46308267490000000,1,5],[46308267490000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨65,3,[]⟩,⟨67,2,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,2,[]⟩,⟨79,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07311
