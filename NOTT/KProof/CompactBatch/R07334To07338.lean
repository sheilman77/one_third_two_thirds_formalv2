module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07334
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048164994332,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[2500000000000000,12,3,5],[125000000000000000000,25,6,20,157],[68807134760000000,1,0],[68807134760000000,1,1],[68807134760000000,1,2],[68807134760000000,1,3],[68807134760000000,1,4],[68807134760000000,1,5],[68807134760000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07334

namespace NOTTKernel.R07335
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046194651664,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[2500000000000000,12,3,5],[125000000000000000000,25,6,20,157],[65992359520000000,1,0],[65992359520000000,1,1],[65992359520000000,1,2],[65992359520000000,1,3],[65992359520000000,1,4],[65992359520000000,1,5],[65992359520000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07335

namespace NOTTKernel.R07336
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039195405039,[],[[37632818637250000,7,4,5],[1331930964293000000000,5,5,6],[1236718136275000,12,3,5],[183403451785350000000,25,6,20,157],[55993435770000000,1,0],[55993435770000000,1,1],[55993435770000000,1,2],[55993435770000000,1,3],[55993435770000000,1,4],[55993435770000000,1,5],[55993435770000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07336

namespace NOTTKernel.R07337
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037571295762,[],[[20725066431380000,7,4,5],[1521804852377000000000,5,5,6],[2927493356862000,12,3,5],[173909757381150000000,25,6,20,157],[53673279660000000,1,0],[53673279660000000,1,1],[53673279660000000,1,2],[53673279660000000,1,3],[53673279660000000,1,4],[53673279660000000,1,5],[53673279660000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07337

namespace NOTTKernel.R07338
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032766366297,[],[[20033737317200000,7,4,5],[1869973434509000000000,5,5,6],[2996626268280000,12,3,5],[156501328274550000000,25,6,20,157],[46809094710000000,1,0],[46809094710000000,1,1],[46809094710000000,1,2],[46809094710000000,1,3],[46809094710000000,1,4],[46809094710000000,1,5],[46809094710000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,10,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07338
