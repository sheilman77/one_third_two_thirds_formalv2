import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002274341000,[],[[714785217008200000,0,4,5],[192618591631200000,0,6,7],[46298095680300000000,25,7,20,173],[2842926250000000,1,0],[2842926250000000,1,1],[2842926250000000,1,2],[2842926250000000,1,3],[2842926250000000,1,4],[2842926250000000,1,5],[2842926250000000,1,6],[2842926250000000,1,7]]⟩
def wire : List Int := (([8,4,-11050904710384,23,0,0,0,928236254606,0,0,1,1,1,927951961981,0,1,0,284292625,2,1,1,927951961981,0,1,0,284292625,3,2,1,927667669356,0,2,2,568585250,1,568585250,5,2,1,927667669356,0,1,1,568585250,7,3,1,927383376731] ++ [0,2,5,852877875,3,852877875,9,2,1,927667669356,0,1,1,568585250,11,3,1,927383376731,0,2,9,852877875,3,852877875,13,3,1,927383376731,0,2,9,852877875,5,852877875,15,4,1,927099084106,0,3,13,1137170500,11,1137170500,7,1137170500,23,4]) ++ ([1,927099084106,0,1,7,1137170500,31,5,1,926814791481,0,2,23,1421463125,15,1421463125,39,4,1,927099084106,0,1,7,7148989340582,47,5,1,926814791481,0,2,39,1421463125,15,7149273633207,55,5,1,926814791481,0,2,39,1421463125,23,1421463125,63,6,1,926530498856] ++ ([0,3,55,1705755750,47,1705755750,31,1705755750,75,4,1,927099084106,0,1,11,1137170500,79,5,1,926814791481,0,2,75,1421463125,15,1421463125,95,6,1,926530498856,0,2,79,1705755750,31,1705755750,111,6,1,926530498856,0,2,79,7149557925832,47,1705755750,127,7] ++ [1,926246206231,0,3,111,1990048375,95,1990048375,63,1990048375,191,7,1,284292625,0,1,63,8409909359929,255,8,1,0,0,2,191,2274341000,127,7409969649848])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255],23,255,-11050904710384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,928236254606,0,7417929843348,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] [⟨1,927951961981,0,7417645550723,[(0, 284292625)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,927951961981,0,7417645550723,[(0, 284292625)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,927667669356,0,7417076965473,[(2, 568585250),(1, 568585250)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,927667669356,0,7417076965473,[(1, 568585250)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,927383376731,0,7416224087598,[(5, 852877875),(3, 852877875)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,927667669356,0,7417076965473,[(1, 568585250)],[9,11,13,15,31,47,63,75,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,927383376731,0,7416224087598,[(9, 852877875),(3, 852877875)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,927383376731,0,7416224087598,[(9, 852877875),(5, 852877875)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,927099084106,0,7415086917098,[(13, 1137170500),(11, 1137170500),(7, 1137170500)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,927099084106,0,7415086917098,[(7, 1137170500)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,926814791481,0,7413665453973,[(23, 1421463125),(15, 1421463125)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,927099084106,0,7415086917098,[(7, 7148989340582)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,926814791481,0,7413665453973,[(39, 1421463125),(15, 7149273633207)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,926814791481,0,7413665453973,[(39, 1421463125),(23, 1421463125)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,926530498856,0,7411959698223,[(55, 1705755750),(47, 1705755750),(31, 1705755750)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,927099084106,0,7415086917098,[(11, 1137170500)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,926814791481,0,7413665453973,[(75, 1421463125),(15, 1421463125)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,926530498856,0,7411959698223,[(79, 1705755750),(31, 1705755750)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,926530498856,0,7411959698223,[(79, 7149557925832),(47, 1705755750)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,926246206231,0,7409969649848,[(111, 1990048375),(95, 1990048375),(63, 1990048375)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,284292625,0,2274341000,[(63, 8409909359929)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2274341000),(127, 7409969649848)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 100, 22101393876268),(21, 28, 26289224631908),(20, 72, -537769327092696),(19, 22, -85735812693894),(18, 22, -242988560435698),(17, 11, -121513043531099),(16, 3, -33144185352402),(15, 28, -209188237446104),(14, 6, -44836285415808),(13, 11, -42886669660197),(12, 3, -11700628842156),(11, 11, -121513043531099),(10, 3, -33144185352402),(9, 8, -88384494273072),(8, 2, -22098397909268),(7, 3, -33147596863902),(6, 1, -11050051832509),(5, 3, -33147596863902),(4, 1, -11050051832509),(3, 2, -22100103665018),(2, 1, -11050620417759),(1, 1, -11050620417759),(0, 1, -11050904710384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩]
def batchB001 : List Choice := [⟨2,45,[]⟩,⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,31,[]⟩,⟨7,16,[]⟩,⟨9,31,[]⟩]
def batchB006 : List Choice := [⟨11,16,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R01053

namespace NOTTKernel.R01053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01053
