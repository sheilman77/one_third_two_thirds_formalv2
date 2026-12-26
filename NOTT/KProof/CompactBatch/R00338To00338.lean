module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00338
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218152902714193455141214,[],[[20395897504322041865823400000,4,4,5],[4910190226561979939905280000,7,5,6],[427865922321300000,24,6,1214711769170000,8602688867880647],[4915905063307037597330000000,1,0],[4915905063307037597330000000,1,1],[4915905063307037597330000000,1,2],[4915905063307037597330000000,1,3],[4915905063307037597330000000,1,4],[4915905063307037597330000000,1,5],[4915905063307037597330000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[2]⟩,⟨63,4,[1,2,3]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00338
