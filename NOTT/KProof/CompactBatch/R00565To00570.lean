module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00565
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019199285161,[],[[50000000000000000,7,2,3],[2230950512984000000000,5,3,5],[138452474350800000000,25,6,20,157],[27427550230000000,1,0],[27427550230000000,1,1],[27427550230000000,1,2],[27427550230000000,1,3],[27427550230000000,1,4],[27427550230000000,1,5],[27427550230000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,60,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00565

namespace NOTTKernel.R00566
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,18],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007981302145,[],[[488031117305800000,0,3,4],[16733834157220000,7,2,3],[155881082042100000,4,3,4],[18888248078240000000,1,5],[13302170240000000,1,0],[13302170240000000,1,1],[13302170240000000,1,2],[13302170240000000,1,3],[13302170240000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,25,[17]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,5,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,18],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00566

namespace NOTTKernel.R00567
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007665452652,[],[[485866428872500000,0,3,4],[16860328526920000,7,2,3],[157059418043000000,4,3,4],[18859862535950000000,1,5],[12775754420000000,1,0],[12775754420000000,1,1],[12775754420000000,1,2],[12775754420000000,1,3],[12775754420000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,25,[17]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,5,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00567

namespace NOTTKernel.R00568
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005512284349,[],[[400394131146900000,0,2,3],[546625180516300000,0,3,4],[5307255974270000000,1,5],[9187140580000000,1,0],[9187140580000000,1,1],[9187140580000000,1,2],[9187140580000000,1,3],[9187140580000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,26,[]⟩,⟨2,16,[]⟩,⟨3,10,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00568

namespace NOTTKernel.R00569
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005534684136,[],[[105555369968800000,0,2,3],[742023600712200000,0,3,4],[7621051465950000,7,2,3],[7630275939510000000,1,5],[9224473560000000,1,0],[9224473560000000,1,1],[9224473560000000,1,2],[9224473560000000,1,3],[9224473560000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,26,[]⟩,⟨2,16,[]⟩,⟨3,8,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00569

namespace NOTTKernel.R00570
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003949692798,[],[[830016560852000000,0,3,4],[8499171957400000,7,2,3],[8505754778730000000,1,5],[6582821330000000,1,0],[6582821330000000,1,1],[6582821330000000,1,2],[6582821330000000,1,3],[6582821330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,28,[]⟩,⟨2,16,[]⟩,⟨3,10,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00570
