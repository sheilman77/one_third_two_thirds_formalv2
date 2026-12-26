import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003913124473,[],[[309539792982000000,0,1,2],[510215923084900000,0,2,3],[147252675205400000,0,5,6],[6959743454800000,4,1,2],[260318652728000000,27,7958],[5590177820000000,1,0],[5590177820000000,1,1],[5590177820000000,1,2],[5590177820000000,1,3],[5590177820000000,1,4],[5590177820000000,1,5],[5590177820000000,1,6]]⟩
def wire : List Int := (([7,6,-5292430754974,19,0,0,0,269298470436,-1561911916368,0,1,1,0,273806145890,-1561911916368,1,0,-4507675454,2,1,1,194075324871,0,1,0,75223145565,3,2,1,198583000325,0,2,2,-9015350908,1,150446291130,5,2,1,337777869421,-1561911916368,1,1,2967454482758,7,3,1,262554723856] ++ [0,2,5,225669436695,3,-191915170593,9,2,1,273247128108,-1561911916368,1,1,5103277266413,11,3,1,198023982543,0,2,9,225669436695,3,5103836284195,13,3,1,337218851639,-1561911916368,2,9,2903482759227,5,1677053346,15,4,1,261995706074,0,3,13,300892582260,11,-255886894124,7,2236071128,23,4]) ++ ([1,261995706074,0,1,7,2236071128,31,5,1,261436688292,0,2,23,2795088910,15,2795088910,43,4,1,197464964761,0,1,11,2236071128,47,5,1,261436688292,0,2,43,-319858617655,15,2795088910,63,6,1,260877670510,0,2,47,3354106692,31,3354106692,79,5,1,1118035564] ++ [0,1,15,2776915104604,95,6,1,559017782,0,2,79,3354106692,31,3037792775114,111,6,1,559017782,0,2,79,3354106692,47,1565266023060,127,7,1,0,0,3,111,3913124474,95,3913124474,63,1826143693570]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127],19,127,-5292430754974,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,269298470436,-1561911916368,1448502931636,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩] [⟨1,273806145890,-1561911916368,1532741428109,[(0, -4507675454)],[1,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,194075324871,0,1373279786071,[(0, 75223145565)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127]⟩] [⟨3,198583000325,0,1382295136979,[(2, -9015350908),(1, 150446291130)],[3,7,11,15,23,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,337777869421,-1561911916368,1799879744267,[(1, 2967454482758)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,262554723856,0,1574210307572,[(5, 225669436695),(3, -191915170593)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,273247128108,-1561911916368,1477226037702,[(1, 5103277266413)],[9,11,13,15,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,198023982543,0,1251556601007,[(9, 225669436695),(3, 5103836284195)],[11,15,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,337218851639,-1561911916368,1872866818704,[(9, 2903482759227),(5, 1677053346)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,261995706074,0,1571974236444,[(13, 300892582260),(11, -255886894124),(7, 2236071128)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,261995706074,0,1832292889172,[(7, 2236071128)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,261436688292,0,1829497800262,[(23, 2795088910),(15, 2795088910)],[31,63,95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,197464964761,0,1249320529879,[(11, 2236071128)],[43,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,261436688292,0,1569179147534,[(43, -319858617655),(15, 2795088910)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,260877670510,0,1826143693570,[(47, 3354106692),(31, 3354106692)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1118035564,0,7267231166,[(15, 2776915104604)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,559017782,0,3913124474,[(79, 3354106692),(31, 3037792775114)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,559017782,0,3913124474,[(79, 3354106692),(47, 1565266023060)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 3913124474),(95, 3913124474),(63, 1826143693570)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 60, 31119429718564),(17, 19, 12855445129380),(16, 19, 17293874828438),(15, 8, 9444774022931),(14, 22, -39353750227806),(13, 11, -13834088000747),(12, 3, -126326045161),(11, 11, -25593452574283),(10, 3, -12853651738392),(9, 8, -12770546813901),(8, 2, -2741809131848),(7, 3, -133034258545),(6, 1, -1755573080383),(5, 3, -12860359951776),(4, 1, -3891395864038),(3, 2, -10372715099615),(2, 1, -5217207609409),(1, 1, -6858850346796),(0, 1, -6854342671342)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,80,[47,48]⟩]
def batchB001 : List Choice := [⟨3,38,[20]⟩,⟨5,25,[]⟩,⟨7,15,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩]
def batchB011 : List Choice := [⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R06293

namespace NOTTKernel.R06293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06293
