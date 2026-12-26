module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10870
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,16],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[129962359889400000,4,2,3],[43501882005530000,7,3,4],[40297356953250000000,1,5],[341285838561000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨3,4,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨48,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,16],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10870

namespace NOTTKernel.R10871
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[129532784555500000,4,2,3],[12353463459800000,4,3,4],[42333413404460000,7,3,4],[962079340075000000000,5,4,5],[338571683932600000,6,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4],[208333333330000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10871

namespace NOTTKernel.R10872
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨619080000000000,6268184999998761840,[1,1,1,1,2,1,3,1,2,3,3,8,4,15,3,11,7,33],[[62791612171438920000000,4,2,3],[26627125508567614800000,8,3,4],[19812014725890802800000000,1,5],[694408578266855760000000000,5,4,5],[221510052773047500000000,9,23,5],[128974999997936400000000,1,0],[128974999997936400000000,1,1],[128974999997936400000000,1,2],[128974999997936400000000,1,3],[128974999997936400000000,1,4],[1,34,23,0,2768875659663093750000000],[1,34,55,1,21587161506609720000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10872

namespace NOTTKernel.R10873
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[132687757402100000,3,2,3,2],[43365612129890000,7,3,4],[39421031954510000000,1,5],[415291350872000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,2,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10873

namespace NOTTKernel.R10874
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999997,[],[[136635570769100000,3,2,3,2],[39576816753720000,7,3,4],[23588146418010000000,1,5],[2337981308468000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10874

namespace NOTTKernel.R10875
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999999,[],[[118844478829300000,3,2,3,2],[44057776058540000,8,3,4],[22237221362600000000,1,5],[2202888802927000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10875
