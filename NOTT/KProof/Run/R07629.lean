import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003950331188,[],[[242799427515900000,0,3,4],[413400383755400000,0,4,5],[315963667025400000,0,5,6],[2789295500590000000,1,6],[5643330270000000,1,0],[5643330270000000,1,1],[5643330270000000,1,2],[5643330270000000,1,3],[5643330270000000,1,4],[5643330270000000,1,5]]⟩
def wire : List Int := (([7,3,-5592416526641,20,0,0,0,282315548221,0,0,1,1,1,281751215194,0,1,0,564333027,2,1,1,281751215194,0,1,0,564333027,3,2,1,281186882167,0,2,2,1128666054,1,1128666054,5,2,1,281186882167,0,1,1,1128666054,7,3,1,280622549140] ++ [0,2,5,1692999081,3,1692999081,15,4,1,280058216113,0,1,7,2257332108,23,4,1,280058216113,0,1,7,2430251607267,31,5,1,279493883086,0,2,23,2821665135,15,2821665135,33,2,1,281186882167,0,1,1,4135132503608,35,3,1,280622549140,0,2,33,1692999081]) ++ ([3,4135696836635,37,3,1,280622549140,0,2,33,1692999081,5,4135696836635,39,4,1,280058216113,0,3,37,2257332108,35,2257332108,7,4136261169662,47,5,1,279493883086,0,2,39,2821665135,15,4136825502689,55,5,1,279493883086,0,2,39,2430815940294,23,2821665135,63,6,1,278929550059] ++ [0,3,55,3385998162,47,3385998162,31,3385998162,87,5,1,1128666054,0,1,23,4554284420549,95,6,1,564333027,0,2,87,3385998162,31,4833213970608,119,6,1,564333027,0,2,87,3385998162,55,1673577300354,127,7,1,0,0,3,119,3950331189,95,3950331189,63,1952506850413]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,87,95,119,127],20,127,-5592416526641,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,282315548221,0,1964357843980,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,87,95,119,127]⟩] [⟨1,281751215194,0,1963793510953,[(0, 564333027)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,281751215194,0,1963793510953,[(0, 564333027)],[2,3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩] [⟨3,281186882167,0,1962664844899,[(2, 1128666054),(1, 1128666054)],[3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,281186882167,0,1962664844899,[(1, 1128666054)],[5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,280622549140,0,1960971845818,[(5, 1692999081),(3, 1692999081)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,280058216113,0,1958714513710,[(7, 2257332108)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,280058216113,0,1680349296678,[(7, 2430251607267)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,279493883086,0,1955892848575,[(23, 2821665135),(15, 2821665135)],[31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,281186882167,0,1962664844899,[(1, 4135132503608)],[33,35,37,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,280622549140,0,1960971845818,[(33, 1692999081),(3, 4135696836635)],[35,39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,280622549140,0,1960971845818,[(33, 1692999081),(5, 4135696836635)],[37,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,280058216113,0,1958714513710,[(37, 2257332108),(35, 2257332108),(7, 4136261169662)],[39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,279493883086,0,1955892848575,[(39, 2821665135),(15, 4136825502689)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,279493883086,0,1677527631543,[(39, 2430815940294),(23, 2821665135)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,278929550059,0,1952506850413,[(55, 3385998162),(47, 3385998162),(31, 3385998162)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,1128666054,0,7336329351,[(23, 4554284420549)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,564333027,0,3950331189,[(87, 3385998162),(31, 4833213970608)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,564333027,0,3950331189,[(87, 3385998162),(55, 1673577300354)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 3950331189),(95, 3950331189),(63, 1952506850413)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(19, 51, 38981964902773),(18, 14, 20962525679976),(17, 9, 6976231954206),(16, 3, 4186516498011),(15, 28, -43717842160320),(14, 11, -1643499116415),(13, 11, -15949424630502),(12, 8, -11622154870536),(11, 2, -2910053381850),(10, 3, -4365080072775),(9, 1, -1456719690006),(8, 6, -26219726361939),(7, 3, -9476336763636),(6, 3, -16760319589113),(5, 3, -16767091585437),(4, 1, -5590723527560),(3, 2, -11181447055120),(2, 1, -5591852193614),(1, 1, -5591852193614),(0, 1, -5592416526641)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,87,[]⟩]
def batchB001 : List Choice := [⟨2,58,[57]⟩,⟨3,34,[33]⟩]
def batchB003 : List Choice := [⟨5,35,[]⟩,⟨7,14,[]⟩,⟨15,7,[4]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07629

namespace NOTTKernel.R07629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07629
