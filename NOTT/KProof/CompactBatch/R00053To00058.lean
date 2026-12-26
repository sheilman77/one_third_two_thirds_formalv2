module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00053
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003272122044,[],[[598268143800800000,0,0,1],[53575584866000000,0,2,3],[298629359646100000,0,3,4],[1746333956700000000,1,3],[3219445700180000000,1,4],[6544244090000000,1,0],[6544244090000000,1,1],[6544244090000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,65,[1,2,13,16,30,33,42,48,54,56]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨4,12,[]⟩,⟨5,13,[1]⟩,⟨6,0,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨17,9,[1,8]⟩,⟨19,0,[]⟩,⟨21,2,[1]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00053

namespace NOTTKernel.R00054
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019752139135,[],[[528654038559700000,0,0,1],[22264501247260000,7,0,1],[2645097927780000000,1,2],[17475106507530000000,1,3],[4868403296270000000,1,4],[39504278270000000,1,0],[39504278270000000,1,1]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[1]⟩,⟨2,0,[]⟩,⟨3,1,[]⟩,⟨4,4,[]⟩,⟨5,2,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨30,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00054

namespace NOTTKernel.R00055
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008345087215,[],[[942920379291400000,0,0,1],[830264312070000000,1,2],[2871550996160000000,1,3],[2056217285920000000,1,4],[16690174430000000,1,0],[16690174430000000,1,1]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,6,[]⟩,⟨5,3,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00055

namespace NOTTKernel.R00056
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025602874066,[],[[32213098999130000,7,0,1],[33555168501190000,7,1,2],[727769746630000000,1,3],[20682470759880000000,1,4],[1292390348944000000000,5,2,4],[51205748130000000,1,0],[51205748130000000,1,1],[51205748130000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,4,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,1,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩,⟨30,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00056

namespace NOTTKernel.R00057
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015470402210,[],[[33186036688710000,7,0,1],[32815446267250000,7,1,2],[1214011581220000000,1,3],[18636217741180000000,1,4],[1421016933048000000000,5,2,4],[30940804420000000,1,0],[30940804420000000,1,1],[30940804420000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,2,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,1,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00057

namespace NOTTKernel.R00058
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,2,6],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025658755215,[],[[43075236988390000,7,0,1],[18463572887900000,7,1,2],[13895821750610000000,1,3],[15436216950010000000,1,4],[923178644395000000000,5,2,4],[51317510430000000,1,0],[51317510430000000,1,1],[51317510430000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨4,2,[]⟩,⟨5,1,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨14,0,[]⟩,⟨15,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩,⟨30,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,2,6],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00058
