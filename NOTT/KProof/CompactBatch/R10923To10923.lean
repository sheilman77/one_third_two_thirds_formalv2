module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10923
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216309278643140016151407,[],[[88333408920805865007827600000,0,1,2],[1153615343190161647869720000,7,1,2],[1006546113240304915246970000,7,4,5],[94970294391600000,24,5,1214711769170000,7714446721778647],[2662515788364241624150000000,1,0],[2662515788364241624150000000,1,1],[2662515788364241624150000000,1,2],[2662515788364241624150000000,1,3],[2662515788364241624150000000,1,4],[2662515788364241624150000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,28,[]⟩,⟨1,14,[]⟩,⟨3,34,[1,2,9,12,17,20,21,24,27,28,32,33]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,10,[1,4,5,8,9]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10923
