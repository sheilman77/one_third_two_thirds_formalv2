module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11008
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224602436882128331100666,[],[[3760260375113346713991540000,7,4,5],[4051600194324977796320260000,7,5,6],[28365692793548298159877000,13,3,5,6],[333544162257800000,24,6,1214711769170000,8602688867880647],[14129525303214003253690000000,1,0],[14129525303214003253690000000,1,1],[14129525303214003253690000000,1,2],[14129525303214003253690000000,1,3],[14129525303214003253690000000,1,4],[14129525303214003253690000000,1,5],[14129525303214003253690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11008

namespace NOTTKernel.R11009
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017516576553,[],[[23936157879350000,7,4,5],[33618095006310000,7,5,6],[332204645254400000,6,6],[922528258890000,13,3,5,6],[25023680790000000,1,0],[25023680790000000,1,1],[25023680790000000,1,2],[25023680790000000,1,3],[25023680790000000,1,4],[25023680790000000,1,5],[25023680790000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11009

namespace NOTTKernel.R11010
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222369537529658397056187,[],[[3920868372915661120409660000,7,4,5],[3422212934512033709948650000,7,5,6],[227514622782600000,24,3,607355884585000,2931574707435773],[281730450084500000,24,6,1214711769170000,8602688867880647],[10939669085052751256100000000,1,0],[10939669085052751256100000000,1,1],[10939669085052751256100000000,1,2],[10939669085052751256100000000,1,3],[10939669085052751256100000000,1,4],[10939669085052751256100000000,1,5],[10939669085052751256100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11010

namespace NOTTKernel.R11011
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219632480392017787494746,[],[[3527570005643966570991120000,7,4,5],[3289848201456468355152710000,7,5,6],[306017757155400000,24,3,607355884585000,2931574707435773],[285753601532400000,24,6,1214711769170000,8602688867880647],[7029587460025410706780000000,1,0],[7029587460025410706780000000,1,1],[7029587460025410706780000000,1,2],[7029587460025410706780000000,1,3],[7029587460025410706780000000,1,4],[7029587460025410706780000000,1,5],[7029587460025410706780000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,6,[1,3,5]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11011

namespace NOTTKernel.R11012
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,7,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215847699395278047989875,[],[[22328636127938976937603300000,4,3,4],[3006836124470087334223800000,7,4,5],[3098604185799773697806030000,7,5,6],[313556998895100000,24,6,1214711769170000,8602688867880647],[1622757464856455952560000000,1,0],[1622757464856455952560000000,1,1],[1622757464856455952560000000,1,2],[1622757464856455952560000000,1,3],[1622757464856455952560000000,1,4],[1622757464856455952560000000,1,5],[1622757464856455952560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,4,[]⟩,⟨1,3,[]⟩,⟨3,2,[]⟩,⟨7,0,[]⟩,⟨11,7,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,7,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11012
