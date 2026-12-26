module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07868
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031915461075,[],[[38278564275200000,7,4,5],[31627350963350000,7,5,6],[300940847614600000,6,6],[45593515820000000,1,0],[45593515820000000,1,1],[45593515820000000,1,2],[45593515820000000,1,3],[45593515820000000,1,4],[45593515820000000,1,5],[45593515820000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,3,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07868

namespace NOTTKernel.R07869
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040125492975,[],[[37128452873860000,7,4,5],[30756948437210000,7,5,6],[160572993444700000000,25,6,20,157],[57322132820000000,1,0],[57322132820000000,1,1],[57322132820000000,1,2],[57322132820000000,1,3],[57322132820000000,1,4],[57322132820000000,1,5],[57322132820000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07869

namespace NOTTKernel.R07870
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035992242965,[],[[37161810127340000,7,4,5],[30770177543920000,7,5,6],[160340061643700000000,25,6,20,157],[51417489950000000,1,0],[51417489950000000,1,1],[51417489950000000,1,2],[51417489950000000,1,3],[51417489950000000,1,4],[51417489950000000,1,5],[51417489950000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07870

namespace NOTTKernel.R07871
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018860609754,[],[[34924910283150000,7,4,5],[333300222795900000,4,5,6],[158725337186300000000,25,6,20,157],[26943728220000000,1,0],[26943728220000000,1,1],[26943728220000000,1,2],[26943728220000000,1,3],[26943728220000000,1,4],[26943728220000000,1,5],[26943728220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,69,(steps [(4,50,0,749386927205089974942114862421)])⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07871

namespace NOTTKernel.R07872
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012973361688,[],[[31953625928950000,7,4,5],[349145734069000000,4,5,6],[165659003320750000000,25,6,20,157],[18533373840000000,1,0],[18533373840000000,1,1],[18533373840000000,1,2],[18533373840000000,1,3],[18533373840000000,1,4],[18533373840000000,1,5],[18533373840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,17,[1,5,6,7,8,9,10,12,13,14,15,16]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07872
