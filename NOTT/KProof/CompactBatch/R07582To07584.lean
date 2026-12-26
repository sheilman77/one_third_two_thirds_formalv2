module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07582
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,15,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023103850063,[],[[50000000000000000,7,3,4],[2028229305471000000000,5,4,6],[148588534726450000000,25,6,20,157],[33005500090000000,1,0],[33005500090000000,1,1],[33005500090000000,1,2],[33005500090000000,1,3],[33005500090000000,1,4],[33005500090000000,1,5],[33005500090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,15,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07582

namespace NOTTKernel.R07583
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,15,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019863810624,[],[[50000000000000000,7,3,4],[2043141379310000000000,5,4,6],[147842931034500000000,25,6,20,157],[28376872320000000,1,0],[28376872320000000,1,1],[28376872320000000,1,2],[28376872320000000,1,3],[28376872320000000,1,4],[28376872320000000,1,5],[28376872320000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,15,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07583

namespace NOTTKernel.R07584
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011210645249,[],[[22047312634790000,7,0,1],[38976343682600000,7,3,4],[1692903104781000000000,5,4,6],[110236563173950000000,25,6,20,157],[16015207500000000,1,0],[16015207500000000,1,1],[16015207500000000,1,2],[16015207500000000,1,3],[16015207500000000,1,4],[16015207500000000,1,5],[16015207500000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07584
