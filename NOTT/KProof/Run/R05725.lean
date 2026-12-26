import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001603706408,[],[[114869157763700000,0,3,4],[745967304794600000,0,4,5],[66688947536200000,0,6,7],[724745899055000000,27,8688],[2004633010000000,1,0],[2004633010000000,1,1],[2004633010000000,1,2],[2004633010000000,1,3],[2004633010000000,1,4],[2004633010000000,1,5],[2004633010000000,1,6],[2004633010000000,1,7]]⟩
def wire : List Int := (([8,6,-9401142394028,24,0,0,0,726349605463,-4348475394330,0,1,1,0,726149142162,-4348475394330,1,0,200463301,2,1,1,726149142162,0,1,0,200463301,3,2,1,725948678861,0,2,2,400926602,1,400926602,5,2,1,725948678861,-4348475394330,1,1,400926602,7,3,1,725748215560] ++ [0,2,5,601389903,3,601389903,9,2,1,725948678861,-4348475394330,1,1,400926602,11,3,1,725748215560,0,2,9,601389903,3,601389903,13,3,1,725748215560,-4348475394330,2,9,601389903,5,601389903,15,4,1,725547752259,0,3,13,801853204,11,801853204,7,801853204,23,4]) ++ ([1,725547752259,0,1,7,1149493430841,31,5,1,725347288958,0,2,23,1002316505,15,1002316505,39,4,1,725547752259,0,1,7,7460474901150,47,5,1,725347288958,0,2,39,1002316505,15,7460675364451,55,5,1,725347288958,0,2,39,1149693894142,23,1002316505,63,6,1,725146825657] ++ ([0,3,55,1202779806,47,1202779806,31,1202779806,75,4,1,725547752259,0,1,11,801853204,79,5,1,725347288958,0,2,75,1002316505,15,1002316505,95,6,1,725146825657,0,2,79,1202779806,31,1202779806,111,6,1,725146825657,0,2,79,7460875827752,47,1202779806,127,7] ++ [1,724946362356,0,3,111,1403243107,95,1403243107,63,1403243107,183,6,1,400926602,0,1,55,5016567649498,191,7,1,200463301,0,2,183,1403243107,63,5741514011854,255,8,1,0,0,2,191,1603706408,127,5799570898848])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255],24,255,-9401142394028,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,726349605463,-4348475394330,5747327447583,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] [⟨1,726149142162,-4348475394330,5747126984282,[(0, 200463301)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,726149142162,0,5747126984282,[(0, 200463301)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,725948678861,0,5746726057680,[(2, 400926602),(1, 400926602)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,725948678861,-4348475394330,5746726057680,[(1, 400926602)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,725748215560,0,5746124667777,[(5, 601389903),(3, 601389903)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,725948678861,-4348475394330,5746726057680,[(1, 400926602)],[9,11,13,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,725748215560,0,5746124667777,[(9, 601389903),(3, 601389903)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,725748215560,-4348475394330,5746124667777,[(9, 601389903),(5, 601389903)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,725547752259,0,5745322814573,[(13, 801853204),(11, 801853204),(7, 801853204)],[15,31,47,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,725547752259,0,5020576915518,[(7, 1149493430841)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,725347288958,0,5744320498068,[(23, 1002316505),(15, 1002316505)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,725547752259,0,5745322814573,[(7, 7460474901150)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,725347288958,0,5744320498068,[(39, 1002316505),(15, 7460675364451)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,725347288958,0,5019574599013,[(39, 1149693894142),(23, 1002316505)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,725146825657,0,5743117718262,[(55, 1202779806),(47, 1202779806),(31, 1202779806)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,725547752259,0,5803179238266,[(11, 801853204)],[75,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,725347288958,0,5802176921761,[(75, 1002316505),(15, 1002316505)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,725146825657,0,5800974141955,[(79, 1202779806),(31, 1202779806)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,725146825657,0,5800974141955,[(79, 7460875827752),(47, 1202779806)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,724946362356,0,5799570898848,[(111, 1403243107),(95, 1403243107),(63, 1403243107)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,400926602,0,3006949515,[(55, 5016567649498)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,200463301,0,1603706408,[(183, 1403243107),(63, 5741514011854)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 1603706408),(127, 5799570898848)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(23, 106, 38890146925733),(22, 34, 15412105888305),(21, 6, 2981761839570),(20, 72, -394145589697500),(19, 22, -42619711568742),(18, 22, -203286443890643),(17, 11, -103379489889643),(16, 3, -28197413283054),(15, 28, -148340467741819),(14, 6, -27117644057418),(13, 11, -21323086362237),(12, 3, -5818394139216),(11, 11, -99933415156732),(10, 3, -24751338550143),(9, 8, -75193102088144),(8, 2, -27496830017104),(7, 3, -28199818842666),(6, 1, -13749016398455),(5, 3, -28199818842666),(4, 1, -13749016398455),(3, 2, -18801082008250),(2, 1, -9400941930727),(1, 1, -13749417325057),(0, 1, -13749617788358)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,53,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩,⟨7,19,[]⟩]
def batchB004 : List Choice := [⟨9,75,[]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,19,[]⟩,⟨15,8,[]⟩,⟨23,9,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB005)))⟩
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB005)))
end NOTTKernel.R05725

namespace NOTTKernel.R05725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05725
