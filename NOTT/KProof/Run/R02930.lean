import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,15,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001989448808,[],[[707769225972700000,0,2,3],[135670011650800000,0,4,5],[118505545525400000,0,5,6],[3808008496120000000,1,7],[2486811010000000,1,0],[2486811010000000,1,1],[2486811010000000,1,2],[2486811010000000,1,3],[2486811010000000,1,4],[2486811010000000,1,5],[2486811010000000,1,6]]⟩
def wire : List Int := (([8,2,-6783636218648,24,0,0,0,382541617319,0,0,1,1,0,382292936218,0,1,0,248681101,2,1,1,382292936218,0,1,0,248681101,3,2,1,382044255117,0,2,2,497362202,1,497362202,5,2,1,382044255117,0,1,1,497362202,7,3,1,381795574016] ++ [0,2,5,746043303,3,746043303,9,2,1,382044255117,0,1,1,7078189621929,11,3,1,381795574016,0,2,9,746043303,3,7078438303030,13,3,1,381795574016,0,2,9,746043303,5,746043303,15,4,1,381546892915,0,3,13,994724404,11,994724404,7,994724404,19,3]) ++ ([1,381795574016,0,1,3,746043303,23,4,1,381546892915,0,2,19,994724404,7,994724404,27,4,1,381546892915,0,2,19,7078686984131,11,994724404,31,5,1,381298211814,0,3,27,1243405505,23,1243405505,15,1243405505,39,4,1,381546892915,0,1,7,1357694840912,47,5] ++ ([1,381298211814,0,2,39,1243405505,15,1357943522013,55,5,1,381298211814,0,2,39,1243405505,23,1243405505,63,6,1,381049530713,0,3,55,1492086606,47,1492086606,31,1492086606,79,5,1,381298211814,0,1,15,1186298860759,95,6,1,381049530713,0,2,79,1492086606,31,1186547541860] ++ [111,6,1,381049530713,0,2,79,1358192203114,47,1492086606,127,7,1,380800849612,0,3,111,1740767707,95,1740767707,63,1740767707,239,7,1,248681101,0,1,111,2665605947284,255,8,1,0,0,2,239,1989448808,127,3046406796896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255],24,255,-6783636218648,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,382541617319,0,3053369867724,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,382292936218,0,3053121186623,[(0, 248681101)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,382292936218,0,3053121186623,[(0, 248681101)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,382044255117,0,3052623824421,[(2, 497362202),(1, 497362202)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,382044255117,0,3052623824421,[(1, 497362202)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,381795574016,0,3051877781118,[(5, 746043303),(3, 746043303)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,382044255117,0,3052623824421,[(1, 7078189621929)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,381795574016,0,3051877781118,[(9, 746043303),(3, 7078438303030)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,381795574016,0,3051877781118,[(9, 746043303),(5, 746043303)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,381546892915,0,3050883056714,[(13, 994724404),(11, 994724404),(7, 994724404)],[15,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,381795574016,0,3051877781118,[(3, 746043303)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,381546892915,0,3050883056714,[(19, 994724404),(7, 994724404)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,381546892915,0,3050883056714,[(19, 7078686984131),(11, 994724404)],[27,31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,381298211814,0,3049639651209,[(27, 1243405505),(23, 1243405505),(15, 1243405505)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,381546892915,0,2670330888203,[(7, 1357694840912)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,381298211814,0,2669087482698,[(39, 1243405505),(15, 1357943522013)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,381298211814,0,3049639651209,[(39, 1243405505),(23, 1243405505)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,381049530713,0,3048147564603,[(55, 1492086606),(47, 1492086606),(31, 1492086606)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,381298211814,0,3049639651209,[(15, 1186298860759)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,381049530713,0,3048147564603,[(79, 1492086606),(31, 1186547541860)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,381049530713,0,2667595396092,[(79, 1358192203114),(47, 1492086606)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,380800849612,0,3046406796896,[(111, 1740767707),(95, 1740767707),(63, 1740767707)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,248681101,0,1989448808,[(111, 2665605947284)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 1989448808),(127, 3046406796896)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 101, 33596417442585),(22, 19, 13735932536883),(21, 82, -229982671967122),(20, 19, -36910580461513),(19, 26, -53417320590647),(18, 8, -16448035336124),(17, 37, -139797513866936),(16, 8, -50169147667540),(15, 11, -31344495702967),(14, 3, -16273347873390),(13, 18, -58339077700851),(12, 5, 1482714260445),(11, 5, -33905747038190),(10, 2, -13564288264084),(9, 8, -25938426222196),(8, 2, -6486596004357),(7, 3, 886644383055),(6, 1, 294802084382),(5, 3, -20346432396126),(4, 1, -6782890175345),(3, 2, -13565780350690),(2, 1, -6783387537547),(1, 1, -6783387537547),(0, 1, -6783636218648)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,93,[]⟩]
def batchB001 : List Choice := [⟨3,57,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,18,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,10,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02930

namespace NOTTKernel.R02930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,15,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02930
