module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09929
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003330256332,[],[[913247100802900000,0,1,2],[2726335440600000000,1,4],[5960055333550000000,1,5],[5550427220000000,1,0],[5550427220000000,1,1],[5550427220000000,1,2],[5550427220000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[1]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09929

namespace NOTTKernel.R09930
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001750952868,[],[[801330433670200000,0,1,2],[135601893309500000,0,4,5],[6309685556810000000,1,5],[2918254780000000,1,0],[2918254780000000,1,1],[2918254780000000,1,2],[2918254780000000,1,3],[2918254780000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09930

namespace NOTTKernel.R09931
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30182110244742,[],[[267823186398400000,18],[109826522040240000,7,3,4],[80650472994090000000,1,5],[2947956612072000000000,5,4,5],[303517074570000000,1,0],[303517074570000000,1,1],[303517074570000000,1,2],[303517074570000000,1,3],[303517074570000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09931

namespace NOTTKernel.R09932
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30141418257747,[],[[172679061318800000,16],[808438537173900000,4,1,2],[83676213943470000,7,3,4],[75137527565400000000,1,5],[877438347432000000000,5,4,5],[235697096250000000,1,0],[235697096250000000,1,1],[235697096250000000,1,2],[235697096250000000,1,3],[235697096250000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09932

namespace NOTTKernel.R09933
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,29],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30131856681006,[],[[1514396943200000,16],[953585088488100000,4,1,2],[102093586034100000,7,3,4],[88569419583450000000,1,5],[1374392758569000000000,5,4,5],[219761135010000000,1,0],[219761135010000000,1,1],[219761135010000000,1,2],[219761135010000000,1,3],[219761135010000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,29],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09933

namespace NOTTKernel.R09934
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30116544265503,[],[[89140500102300000,16],[825100738313700000,4,1,2],[95373888068970000,7,3,4],[76639823847270000000,1,5],[1892830466418000000000,5,4,5],[194240442510000000,1,0],[194240442510000000,1,1],[194240442510000000,1,2],[194240442510000000,1,3],[194240442510000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09934
