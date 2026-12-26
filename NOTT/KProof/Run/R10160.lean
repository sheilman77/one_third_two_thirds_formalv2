import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011561146272,[],[[32768181452990000,7,3,4],[33615909273500000,7,4,5],[19594212823910000000,1,7],[1403614788244000000000,5,5,7],[14451432840000000,1,0],[14451432840000000,1,1],[14451432840000000,1,2],[14451432840000000,1,3],[14451432840000000,1,4],[14451432840000000,1,5],[14451432840000000,1,6]]⟩
def wire : List Int := (([8,7,-16182819006654,23,0,0,0,1969537285377,0,0,1,1,0,1968092142093,0,1,0,1445143284,2,1,0,1968092142093,0,1,0,1445143284,3,2,1,1966646998809,0,2,2,2890286568,1,2890286568,5,2,1,1966646998809,0,1,1,2890286568,7,3,1,5018793218777] ++ [0,2,5,-9156438659904,3,-9156438659904,15,4,1,926076780180,0,1,7,16370865754388,23,4,1,4097051868450,0,1,7,3686965401308,31,5,1,4335429853,0,2,23,20463582192985,15,4608706751635,39,4,1,5571709426355,0,1,7,-2211664830312,47,5,1,1478992987758,0,2,39,20463582192985]) ++ ([15,-2764581037890,55,5,1,4649968076028,0,2,39,4608706751635,23,-2764581037890,63,6,1,557251637431,0,3,55,24556298631582,47,5530448101962,31,-3317497245468,79,5,1,924631636896,0,1,15,7225716420,95,6,1,2890286569,0,2,79,5530448101962,31,8670859704,111,6,1,1477547844474,0,2] ++ ([79,-3317497245468,47,8670859704,127,7,1,555806494147,0,3,111,6452189452289,95,-3870413453046,63,10116002988,167,5,1,5015902932208,0,1,39,2779032470735,175,6,1,923186493611,0,2,167,24556298631582,47,3334838964882,183,6,1,4094161581881,0,2,167,5530448101962,55,3334838964882,191,7,1,1445143284] ++ [0,3,183,28649015070179,175,6452189452289,63,3890645459029,239,7,1,921741350327,0,2,175,10116002988,111,3890645459029,255,8,1,0,0,3,239,7373930802616,191,11561146272,127,4446451953176])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255],23,255,-16182819006654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1969537285377,0,12412178635804,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨1,1968092142093,0,12410733492520,[(0, 1445143284)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend [⟨2,1968092142093,0,12410733492520,[(0, 1445143284)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨3,1966646998809,0,12407843205952,[(2, 2890286568),(1, 2890286568)],[3,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1966646998809,0,12407843205952,[(1, 2890286568)],[5,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5018793218777,0,21564281865856,[(5, -9156438659904),(3, -9156438659904)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,926076780180,0,5193416111468,[(7, 16370865754388)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4097051868450,0,21048291552818,[(7, 3686965401308)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4335429853,0,584709359833,[(23, 20463582192985),(15, 4608706751635)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5571709426355,0,29896236900248,[(7, -2211664830312)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1478992987758,0,9432654707263,[(39, 20463582192985),(15, -2764581037890)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4649968076028,0,28458505236883,[(39, 4608706751635),(23, -2764581037890)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,557251637431,0,3902206605301,[(55, 24556298631582),(47, 5530448101962),(31, -3317497245468)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,924631636896,0,6106486602092,[(15, 7225716420)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2890286569,0,576038500130,[(79, 5530448101962),(31, 8670859704)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1477547844474,0,10898641405465,[(79, -3317497245468),(47, 8670859704)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,555806494147,0,4446451953176,[(111, 6452189452289),(95, -3870413453046),(63, 10116002988)],[127,255]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5015902932208,0,31020049230143,[(39, 2779032470735)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,923186493611,0,6463750598561,[(167, 24556298631582),(47, 3334838964882)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4094161581881,0,28660576216451,[(167, 5530448101962),(55, 3334838964882)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1445143284,0,11561146272,[(183, 28649015070179),(175, 6452189452289),(63, 3890645459029)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,921741350327,0,7373930802616,[(175, 10116002988),(111, 3890645459029)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 7373930802616),(191, 11561146272),(127, 4446451953176)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(22, 90, 161575963413120),(21, 18, -95158694187978),(20, 36, 114639399477948),(19, 9, -179753540259684),(18, 9, -37059661287534),(17, 3, -74302663788849),(16, 36, -151123967904066),(15, 9, -93205886058597),(14, 9, -26846295952872),(13, 3, -26870492297694),(12, 18, -54489857939568),(11, 6, -142051254566013),(10, 6, -56434927182723),(9, 3, -82639761201054),(8, 6, -16619173119288),(7, 3, -64943870506194),(6, 3, -26892169446954),(5, 3, -76004766710118),(4, 1, -16178483576802),(3, 2, -32356967153604),(2, 1, -16181373863370),(1, 1, -16181373863370),(0, 1, -16182819006654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,9,[]⟩,⟨7,6,[]⟩,⟨15,15,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10160

namespace NOTTKernel.R10160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10160
