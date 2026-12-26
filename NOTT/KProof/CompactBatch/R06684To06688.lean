module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06684
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,10],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005676846300,[],[[943535299039000000,0,0,1],[2404788976310000000,1,4],[3260603940790000000,1,5],[9461410500000000,1,0],[9461410500000000,1,1],[9461410500000000,1,2],[9461410500000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨42,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,10],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06684

namespace NOTTKernel.R06685
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004775871120,[],[[946490051218100000,0,0,1],[1838834356130000000,1,4],[3528080092460000000,1,5],[7959785200000000,1,0],[7959785200000000,1,1],[7959785200000000,1,2],[7959785200000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,9,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06685

namespace NOTTKernel.R06686
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002795448180,[],[[944258193489900000,0,0,1],[2196943678850000000,1,4],[3386555132760000000,1,5],[4659080300000000,1,0],[4659080300000000,1,1],[4659080300000000,1,2],[4659080300000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06686

namespace NOTTKernel.R06687
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004825568921,[],[[585455808067800000,0,0,1],[338508562087100000,0,3,4],[3801781492250000,7,0,1],[3809824107120000000,1,5],[8042614870000000,1,0],[8042614870000000,1,1],[8042614870000000,1,2],[8042614870000000,1,3],[8042614870000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,41,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,13,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06687

namespace NOTTKernel.R06688
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003171806946,[],[[949137549756700000,0,0,1],[5091531369240000000,1,5],[5286344910000000,1,0],[5286344910000000,1,1],[5286344910000000,1,2],[5286344910000000,1,3],[5286344910000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06688
