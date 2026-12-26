import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004675535973,[],[[442550819817400000,0,4,5],[86960199989900000,0,6,7],[402089162818400000,0,7,8],[6839981737430000000,32,8,100,997,9970,5],[5195039970000000,1,0],[5195039970000000,1,1],[5195039970000000,1,2],[5195039970000000,1,3],[5195039970000000,1,4],[5195039970000000,1,5],[5195039970000000,1,6],[5195039970000000,1,7],[5195039970000000,1,8]]⟩
def wire : List Int := (([9,7,-9957948020433,31,0,0,0,688673709716,0,0,1,1,0,688154205719,0,1,0,519503997,2,1,0,688154205719,0,1,0,519503997,3,2,1,687634701722,0,2,2,1039007994,1,1039007994,5,2,1,687634701722,0,1,1,1039007994,7,3,1,687115197725] ++ ([0,2,5,1558511991,3,1558511991,11,3,1,687115197725,0,1,3,1558511991,15,4,1,686595693728,0,2,11,2078015988,7,2078015988,21,3,1,687115197725,0,1,5,1558511991,23,4,1,686595693728,0,2,21,2078015988,7,2078015988,31,5,1,686076189731,0,2] ++ [23,2597519985,15,2597519985,43,4,1,686595693728,0,1,11,4427586214162,47,5,1,686076189731,0,2,43,2597519985,15,4428105718159,63,6,1,685556685734,0,2,47,3117023982,31,3117023982,79,5,1,686076189731,0,1,15,2597519985,95,6,1,685556685734,0,2,79,3117023982])) ++ (([31,3117023982,111,6,1,685556685734,0,2,79,4428625222156,47,3117023982,127,7,1,685037181737,0,3,111,3636527979,95,3636527979,63,3636527979,171,5,1,686076189731,0,1,43,872199519884,175,6,1,685556685734,0,2,171,3117023982,47,872719023881,191,7,1,685037181737,0,2] ++ [175,3636527979,63,873238527878,239,7,1,685037181737,0,2,175,3636527979,111,3636527979,255,8,1,684517677740,0,3,239,4156031976,191,4156031976,127,4156031976,303,6,1,1558511991,0,1,47,8127997694624,319,7,1,1039007994,0,2,303,3636527979,63,8812515372364,367,7,1,1039007994]) ++ ([0,2,303,3636527979,111,8812515372364,383,8,1,519503997,0,3,367,4156031976,319,4156031976,127,9497033050104,431,7,1,1039007994,0,2,303,873238527878,175,4791623744180,447,8,1,519503997,0,3,431,4156031976,319,873758031875,191,5476141421920,495,8,1,519503997,0,3,431,4156031976] ++ [367,4156031976,239,5476141421920,511,9,1,0,0,4,495,4675535973,447,4675535973,383,4675535973,255,6160659099660])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511],31,511,-9957948020433,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,688673709716,0,6179361243552,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,688154205719,0,6178841739555,[(0, 519503997)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩] [⟨2,688154205719,0,6178841739555,[(0, 519503997)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,687634701722,0,6177802731561,[(2, 1039007994),(1, 1039007994)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,687634701722,0,6177802731561,[(1, 1039007994)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,687115197725,0,6176244219570,[(5, 1558511991),(3, 1558511991)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,687115197725,0,6176244219570,[(3, 1558511991)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,686595693728,0,6174166203582,[(11, 2078015988),(7, 2078015988)],[15,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,687115197725,0,6176244219570,[(5, 1558511991)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,686595693728,0,6174166203582,[(21, 2078015988),(7, 2078015988)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,686076189731,0,6171568683597,[(23, 2597519985),(15, 2597519985)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,686595693728,0,5490168029839,[(11, 4427586214162)],[43,47,63,111,127,171,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,686076189731,0,5487570509854,[(43, 2597519985),(15, 4428105718159)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,685556685734,0,6168451659615,[(47, 3117023982),(31, 3117023982)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,686076189731,0,6171568683597,[(15, 2597519985)],[79,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,685556685734,0,6168451659615,[(79, 3117023982),(31, 3117023982)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,685556685734,0,5484453485872,[(79, 4428625222156),(47, 3117023982)],[111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,685037181737,0,6164815131636,[(111, 3636527979),(95, 3636527979),(63, 3636527979)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨18,686076189731,0,4803572336111,[(43, 872199519884)],[171,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,685556685734,0,4800455312129,[(171, 3117023982),(47, 872719023881)],[175,191,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,685037181737,0,5480816957893,[(175, 3636527979),(63, 873238527878)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,685037181737,0,5480816957893,[(175, 3636527979),(111, 3636527979)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,684517677740,0,6160659099660,[(239, 4156031976),(191, 4156031976),(127, 4156031976)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1558511991,0,12468095928,[(47, 8127997694624)],[303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1039007994,0,8831567949,[(303, 3636527979),(63, 8812515372364)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,1039007994,0,8831567949,[(303, 3636527979),(111, 8812515372364)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,519503997,0,4675535973,[(367, 4156031976),(319, 4156031976),(127, 9497033050104)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,1039007994,0,8831567949,[(303, 873238527878),(175, 4791623744180)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,519503997,0,4675535973,[(431, 4156031976),(319, 873758031875),(191, 5476141421920)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,519503997,0,4675535973,[(431, 4156031976),(367, 4156031976),(239, 5476141421920)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 4675535973),(447, 4675535973),(383, 4675535973),(255, 6160659099660)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,303,319,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(30, 292, 248287917805659),(29, 56, 90429193665164),(28, 64, 57698079604473),(27, 16, 25593382273199),(26, 84, 154327544468748),(25, 19, 57740730330597),(24, 23, 31075097083199),(23, 7, 18223453026240),(22, 88, -597258710041298),(21, 21, -108049349918112),(20, 25, -156036866544666),(19, 9, -41867354145807),(18, 2, -9310090524810),(17, 42, -333538224392408),(16, 12, -66258362859864),(15, 14, -139258538110944),(14, 5, -49750777302390),(13, 16, -128174057596718),(12, 7, -38672530836128),(11, 2, -11054489564578),(10, 9, -89551399144302),(9, 4, -39811011921852),(8, 1, -9954830996451),(7, 5, -49763764902315),(6, 2, -19909661992902),(5, 3, -29864492989353),(4, 1, -9956389508442),(3, 2, -19912779016884),(2, 1, -9957428516436),(1, 1, -9957428516436),(0, 1, -9957948020433)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,83,[]⟩]
def batchB001 : List Choice := [⟨5,67,[]⟩]
def batchB002 : List Choice := [⟨7,44,[]⟩,⟨11,25,[]⟩,⟨15,18,[]⟩]
def batchB005 : List Choice := [⟨21,73,[1,29,31,33,52,54,69,72]⟩]
def batchB006 : List Choice := [⟨23,38,[1,17,19,34,37]⟩,⟨31,17,[14,16]⟩,⟨43,5,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,3,[]⟩,⟨111,2,[]⟩,⟨127,2,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def batchB020 : List Choice := [⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB020)))⟩
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB006 passB020)))
end NOTTKernel.R08719

namespace NOTTKernel.R08719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08719
