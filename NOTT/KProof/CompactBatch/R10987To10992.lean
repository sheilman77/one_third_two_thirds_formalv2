module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10987
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001673495795,[],[[566874865388800000,0,2,3],[396295498600000000,0,3,4],[89498186940000000,1,3],[3600159397360000000,1,4],[3346991590000000,1,0],[3346991590000000,1,1],[3346991590000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[13,14]⟩,⟨3,6,[4,5]⟩,⟨7,5,[1,2]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,11,[1,2,3,4,5,6,7,8,9,10]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10987

namespace NOTTKernel.R10988
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨3540000000000,35905714285706700,[1,1,1,1,1,2,3,4,1,3,6,10],[[160909092518178600000,8,2,3],[129738702585949200000000,1,4],[3218181850364280000000000,5,3,4],[6818181136365000000000,9,25,1],[1011428571413400000000,1,0],[1011428571413400000000,1,1],[1011428571413400000000,1,2],[1011428571413400000000,1,3],[1,34,25,0,227272704545500000000000],[1,34,27,1,536363582727380000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10988

namespace NOTTKernel.R10989
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10142857142855,[],[[50000000000000000,8,2,3],[47061437158620000000,1,4],[322427712709000000000,5,3,4],[285714285710000000,1,0],[285714285710000000,1,1],[285714285710000000,1,2],[285714285710000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10989

namespace NOTTKernel.R10990
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10142857142855,[],[[50000000000000000,8,2,3],[46716122116520000000,1,4],[356959216919000000000,5,3,4],[285714285710000000,1,0],[285714285710000000,1,1],[285714285710000000,1,2],[285714285710000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10990

namespace NOTTKernel.R10991
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨2316000000000,23490857142852180,[1,1,1,1,1,2,3,4,4],[[112611169282580520000,8,2,3],[72098170715568000000000,1,4],[4117471285271688000000000,5,3,4],[826121947518000000000,9,15,4],[661714285704360000000,1,0],[661714285704360000000,1,1],[661714285704360000000,1,2],[661714285704360000000,1,3],[1,34,15,0,20653048687950000000000],[1,34,31,1,159441535870974000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10991

namespace NOTTKernel.R10992
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,1,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221950297308797934863003,[],[[4671738331288771572841550000,7,2,3],[3737689680205006857694640000,7,3,4],[307701775439200000,24,4,1214711769170000,6827272709332647],[14477056277838812079840000000,1,0],[14477056277838812079840000000,1,1],[14477056277838812079840000000,1,2],[14477056277838812079840000000,1,3],[14477056277838812079840000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,6,[1,2,3,4,5]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,1,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10992
