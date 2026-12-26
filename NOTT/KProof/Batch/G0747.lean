module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10502
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003791665416,[],[[909090909090900000,0,3,4],[9097228533270000000,1,5],[6319442360000000,1,0],[6319442360000000,1,1],[6319442360000000,1,2],[6319442360000000,1,3],[6319442360000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨15,4,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10502

namespace NOTTKernel.R10503
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540048166533684,[1,1,1,2,1,3,3,3,6,6],[[22241176470586800000,0,3,4],[185294117646000000,2,1,2],[234786159909180000000,1,5],[3226797385621200000,31],[80277556140000000,1,0],[80277556140000000,1,1],[80277556140000000,1,2],[80277556140000000,1,3],[80277556140000000,1,4],[1,34,3,1,145205882352954000000000],[1,34,5,1,290411764705908000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,15,[13]⟩,⟨5,15,[13]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10503
