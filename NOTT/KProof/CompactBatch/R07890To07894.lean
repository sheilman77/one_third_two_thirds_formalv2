module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07890
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027911912616,[],[[38406143682150000,7,4,5],[31612840755700000,7,5,6],[299810155621500000,6,6],[39874160880000000,1,0],[39874160880000000,1,1],[39874160880000000,1,2],[39874160880000000,1,3],[39874160880000000,1,4],[39874160880000000,1,5],[39874160880000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07890

namespace NOTTKernel.R07891
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027660917256,[],[[37359533980630000,7,4,5],[30759890775560000,7,5,6],[159402876219050000000,25,6,20,157],[39515596080000000,1,0],[39515596080000000,1,1],[39515596080000000,1,2],[39515596080000000,1,3],[39515596080000000,1,4],[39515596080000000,1,5],[39515596080000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,5,[1,2]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07891

namespace NOTTKernel.R07892
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023889907342,[],[[37458474904030000,7,4,5],[30767025579730000,7,5,6],[158872497581200000000,25,6,20,157],[34128439060000000,1,0],[34128439060000000,1,1],[34128439060000000,1,2],[34128439060000000,1,3],[34128439060000000,1,4],[34128439060000000,1,5],[34128439060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,7,[1,2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07892

namespace NOTTKernel.R07893
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020529548444,[],[[37556399477250000,7,4,5],[30788546512370000,7,5,6],[158275270051850000000,25,6,20,157],[29327926350000000,1,0],[29327926350000000,1,1],[29327926350000000,1,2],[29327926350000000,1,3],[29327926350000000,1,4],[29327926350000000,1,5],[29327926350000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,52,[1,2,3,4,5,6,7,8,9,11,14,17,18,20,22,23,24,26,28,29,30,32,33,35,36,37,39,40,42,43,44,46,48,49]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07893

namespace NOTTKernel.R07894
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015449504665,[],[[35873886082200000,7,4,5],[31686909497660000,7,5,6],[162196022100700000000,25,6,20,157],[22070720950000000,1,0],[22070720950000000,1,1],[22070720950000000,1,2],[22070720950000000,1,3],[22070720950000000,1,4],[22070720950000000,1,5],[22070720950000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,27,[1,2,3,5,6,7,8,9,11,12,13,14,15,16,18,19,20,21,22,24,25,26]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07894
