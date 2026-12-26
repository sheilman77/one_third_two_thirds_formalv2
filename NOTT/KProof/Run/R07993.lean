import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058847552226,[],[[21070541830000000,3,6,7,6],[47684960773950000,7,7,8],[50207985043050000000,25,8,100,943],[65386169140000000,1,0],[65386169140000000,1,1],[65386169140000000,1,2],[65386169140000000,1,3],[65386169140000000,1,4],[65386169140000000,1,5],[65386169140000000,1,6],[65386169140000000,1,7],[65386169140000000,1,8]]⟩
def wire : List Int := (([9,1,-43058895158143,22,0,0,0,5079646056529,0,0,1,1,1,5073107439615,0,1,0,6538616914,2,1,1,5073107439615,0,1,0,6538616914,3,2,1,6251778522738,0,2,2,-2357342166246,1,-2357342166246,5,2,1,5066568822701,0,1,1,13077233828,7,3,1,6245239905824] ++ [0,2,5,-3536013249369,3,19615850742,15,4,1,6238701288910,0,1,7,26154467656,31,5,1,6251758275898,0,1,15,-65284934940,63,6,1,6245219658984,0,1,31,39231701484,95,6,1,6014918636783,0,1,31,1421037834690,127,7,1,6008380019869,0,2,95,45770318398,63,1657877473805]) ++ ([191,7,1,495680682939,0,1,63,40246772832315,255,8,1,258841043824,0,2,191,1894717112920,127,45996311808360,259,3,1,5992937478914,0,1,3,776523131472,263,4,1,5986398862000,0,2,259,26154467656,7,1035364175296,271,5,1,5979860245086,0,2,263,32693084570,15,1294205219120,287,6] ++ ([1,5992917232074,0,2,271,-78341921928,31,1553046262944,319,7,1,5986378615160,0,2,287,45770318398,63,1811887306768,351,7,1,5756077592959,0,2,287,1657877473805,95,1811887306768,383,8,1,5749538976045,0,3,351,52308935312,319,1894717112920,127,2070728350592,447,8,1,236839639115,0,2,319,45996311808360] ++ [191,2070728350592,511,9,1,0,0,3,447,2131556752035,383,51745850784405,255,2329569394416])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511],22,511,-43058895158143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5079646056529,0,40932761770515,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] [⟨1,5073107439615,0,40926223153601,[(0, 6538616914)],[1,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5073107439615,0,42111432853638,[(0, 6538616914)],[2,3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6251778522738,0,44468775019884,[(2, -2357342166246),(1, -2357342166246)],[3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5066568822701,0,40913145919773,[(1, 13077233828)],[5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6245239905824,0,44449159169142,[(5, -3536013249369),(3, 19615850742)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6238701288910,0,44423004701486,[(7, 26154467656)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6251758275898,0,44488289636426,[(15, -65284934940)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6245219658984,0,44449057934942,[(31, 39231701484)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6014918636783,0,48371651521174,[(31, 1421037834690)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6008380019869,0,48325881202776,[(95, 45770318398),(63, 1657877473805)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,495680682939,0,4202285102627,[(63, 40246772832315)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,258841043824,0,2329569394416,[(191, 1894717112920),(127, 45996311808360)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5992937478914,0,48154144509091,[(3, 776523131472)],[259,263,271,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5986398862000,0,48127990041435,[(259, 26154467656),(7, 1035364175296)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5979860245086,0,48095296956865,[(263, 32693084570),(15, 1294205219120)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5992917232074,0,48173638878793,[(271, -78341921928),(31, 1553046262944)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5986378615160,0,48127868560395,[(287, 45770318398),(63, 1811887306768)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,5756077592959,0,51798159719717,[(287, 1657877473805),(95, 1811887306768)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5749538976045,0,51745850784405,[(351, 52308935312),(319, 1894717112920),(127, 2070728350592)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,236839639115,0,2131556752035,[(319, 45996311808360),(191, 2070728350592)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 2131556752035),(383, 51745850784405),(255, 2329569394416)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 60, 381155492135066),(20, 17, 11994927146391),(19, 34, -1446994189774618),(18, 14, -599672190042639),(17, 14, -621550787151734),(16, 11, -490134768006780),(15, 8, -356694321748100),(14, 5, -223463407961042),(13, 2, -89266351152006),(12, 9, -406761240816),(11, 3, -16614836070691),(10, 6, -265453947359045),(9, 3, -133209736168018),(8, 3, -137355154567636),(7, 3, -137472849672088),(6, 3, -137276994867268),(5, 3, -137355458270236),(4, 1, -43039279307401),(3, 2, -90819397414950),(2, 1, -43052356541229),(1, 1, -43052356541229),(0, 1, -43058895158143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07993

namespace NOTTKernel.R07993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07993
