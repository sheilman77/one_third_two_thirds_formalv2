module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06678
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064749498282,[],[[37354097614050000,7,4,5],[1921565814375000000000,5,5,6],[1264590238595000,12,3,5],[153921709281250000000,25,6,20,157],[92499283260000000,1,0],[92499283260000000,1,1],[92499283260000000,1,2],[92499283260000000,1,3],[92499283260000000,1,4],[92499283260000000,1,5],[92499283260000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,4,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06678

namespace NOTTKernel.R06679
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055054088726,[],[[32568966330450000,7,4,5],[2124776999962000000000,5,5,6],[1743103366955000,12,3,5],[143761150001900000000,25,6,20,157],[78648698180000000,1,0],[78648698180000000,1,1],[78648698180000000,1,2],[78648698180000000,1,3],[78648698180000000,1,4],[78648698180000000,1,5],[78648698180000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,4,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06679

namespace NOTTKernel.R06680
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034490925084,[],[[39084080582230000,7,4,5],[1283765026483000000000,5,5,6],[1091591941777000,12,3,5],[185811748675850000000,25,6,20,157],[49272750120000000,1,0],[49272750120000000,1,1],[49272750120000000,1,2],[49272750120000000,1,3],[49272750120000000,1,4],[49272750120000000,1,5],[49272750120000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,10,[]⟩,⟨3,8,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06680

namespace NOTTKernel.R06681
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027807611888,[],[[25055320839040000,7,4,5],[1508894593434000000000,5,5,6],[2494467916096000,12,3,5],[174555270328300000000,25,6,20,157],[39725159840000000,1,0],[39725159840000000,1,1],[39725159840000000,1,2],[39725159840000000,1,3],[39725159840000000,1,4],[39725159840000000,1,5],[39725159840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,19,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨10,13,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06681

namespace NOTTKernel.R06682
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026417859966,[],[[39851246129510000,7,4,5],[1820704668129000000000,5,5,6],[1014875387050000,12,3,5],[158964766593550000000,25,6,20,157],[37739799950000000,1,0],[37739799950000000,1,1],[37739799950000000,1,2],[37739799950000000,1,3],[37739799950000000,1,4],[37739799950000000,1,5],[37739799950000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,6,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06682
