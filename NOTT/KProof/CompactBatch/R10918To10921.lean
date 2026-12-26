module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10918
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51033391428600335726084610,[1,1,1,1,2,1,3,1,3,6],[[3188618394071250000000000000000,0,1,2],[569396141798437500000000000000000,10,0],[2625000000000000000,24,4,1214711769170000,6827272709332647],[30994246920671452169220000000,1,0],[30994246920671452169220000000,1,1],[30994246920671452169220000000,1,2],[30994246920671452169220000000,1,3],[30994246920671452169220000000,1,4],[1,33,0,1,569396141798437500000000000000000],[1,34,0,1,15373695828557812500000000000000000],[1,33,1,1,569396141798437500000000000000000],[1,34,1,0,569396141798437500000000000000000],[1,33,3,1,569396141798437500000000000000000],[1,34,3,0,569396141798437500000000000000000],[1,33,5,1,569396141798437500000000000000000],[1,34,5,0,569396141798437500000000000000000],[1,33,7,1,1138792283596875000000000000000000],[1,34,7,0,569396141798437500000000000000000],[1,33,11,1,569396141798437500000000000000000],[1,34,11,0,569396141798437500000000000000000],[1,33,15,1,1708188425395312500000000000000000],[1,34,15,0,569396141798437500000000000000000],[1,33,21,1,569396141798437500000000000000000],[1,34,21,0,569396141798437500000000000000000],[1,33,23,1,1708188425395312500000000000000000],[1,34,23,0,569396141798437500000000000000000],[1,33,31,1,3416376850790625000000000000000000],[1,34,31,0,569396141798437500000000000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,33,[20,21,30]⟩,⟨1,8,[]⟩,⟨3,7,[1]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10918

namespace NOTTKernel.R10919
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222842925390390110021566,[],[[8206944076613382925140600000,2,3,4],[5252864438188661707485940000,7,4,5],[432437107428200000,24,5,1214711769170000,7714446721778647],[13551927033983516702610000000,1,0],[13551927033983516702610000000,1,1],[13551927033983516702610000000,1,2],[13551927033983516702610000000,1,3],[13551927033983516702610000000,1,4],[13551927033983516702610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10919

namespace NOTTKernel.R10920
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012883673850,[],[[42167752849170000,7,1,2],[1606664145513000000000,5,2,4],[20882559720020000,7,4,5],[208830459756800000,6,5],[21472789750000000,1,0],[21472789750000000,1,1],[21472789750000000,1,2],[21472789750000000,1,3],[21472789750000000,1,4],[21472789750000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨3,24,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨32,0,[]⟩,⟨33,3,[]⟩,⟨35,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10920

namespace NOTTKernel.R10921
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219321413278348334327194,[],[[8206944076613382925140600000,2,3,4],[5252864438188661707485940000,7,4,5],[432437107428200000,24,5,1214711769170000,7714446721778647],[7682740180580557211990000000,1,0],[7682740180580557211990000000,1,1],[7682740180580557211990000000,1,2],[7682740180580557211990000000,1,3],[7682740180580557211990000000,1,4],[7682740180580557211990000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,24,[2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23]⟩,⟨31,24,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10921
