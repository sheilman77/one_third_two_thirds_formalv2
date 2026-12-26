module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00297
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222703448676359065374021,[],[[21357654121957678465327700000,4,3,4],[5005676139752723432618200000,7,4,5],[412087564046000000,24,5,1214711769170000,7714446721778647],[13319465843729323661840000000,1,0],[13319465843729323661840000000,1,1],[13319465843729323661840000000,1,2],[13319465843729323661840000000,1,3],[13319465843729323661840000000,1,4],[13319465843729323661840000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00297

namespace NOTTKernel.R00298
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008790867217,[],[[29696348502620000,7,0,1],[114880964189900000,2,3,4],[23758979520450000,7,4,5],[235684791389600000,6,5],[14651445360000000,1,0],[14651445360000000,1,1],[14651445360000000,1,2],[14651445360000000,1,3],[14651445360000000,1,4],[14651445360000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,24,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,4,[3]⟩,⟨15,3,[2]⟩,⟨23,0,[]⟩,⟨31,2,[1]⟩,⟨32,8,[]⟩,⟨33,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00298

namespace NOTTKernel.R00299
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215847844515313985429854,[],[[17006319349796822543031850000,2,3,4],[4131429559027034080923070000,7,4,5],[379878122516800000,24,5,1214711769170000,7714446721778647],[1893458908856642383090000000,1,0],[1893458908856642383090000000,1,1],[1893458908856642383090000000,1,2],[1893458908856642383090000000,1,3],[1893458908856642383090000000,1,4],[1893458908856642383090000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[3]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,2,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00299

namespace NOTTKernel.R00300
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215971685736649499561993,[],[[91817258859958857725463300000,0,0,1],[929146167865182926931770000,7,0,1],[2065560782697408886759700000,2,3,4],[693987313433051884469020000,7,4,5],[76491081378100000,24,5,1214711769170000,7714446721778647],[2099860944618284564850000000,1,0],[2099860944618284564850000000,1,1],[2099860944618284564850000000,1,2],[2099860944618284564850000000,1,3],[2099860944618284564850000000,1,4],[2099860944618284564850000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,16,[]⟩,⟨1,13,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00300

namespace NOTTKernel.R00301
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215372024103768482736310,[],[[86764265020010886076044700000,0,0,1],[12684955041576912826716300000,0,4,5],[639748213657564975571510000,7,0,1],[5125924720461549221673900000,4,3,4],[410106786179935236413490000,7,4,5],[52666667920300000,24,5,1214711769170000,7714446721778647],[1100424889614137893850000000,1,0],[1100424889614137893850000000,1,1],[1100424889614137893850000000,1,2],[1100424889614137893850000000,1,3],[1100424889614137893850000000,1,4],[1100424889614137893850000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,25,[]⟩,⟨1,40,[1,22,25,33,39]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[10]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00301
