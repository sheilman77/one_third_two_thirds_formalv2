import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010504928817,[],[[95773669138000000,0,7,8],[44695867545860000,7,3,4],[5154489972400000,4,7,8],[680299581667400000,26,6,5000,37427],[55981687298650000000,26,8,20,177],[11672143130000000,1,0],[11672143130000000,1,1],[11672143130000000,1,2],[11672143130000000,1,3],[11672143130000000,1,4],[11672143130000000,1,5],[11672143130000000,1,6],[11672143130000000,1,7],[11672143130000000,1,8]]⟩
def wire : List Int := (([9,1,-34247650547334,23,0,0,0,4531636583124,0,0,1,1,1,4530469368811,0,1,0,1167214313,2,1,1,4530469368811,0,1,0,1167214313,3,2,1,4529302154498,0,2,2,2334428626,1,2334428626,5,2,1,4529302154498,0,1,1,2334428626,7,3,1,5639050728038] ++ [0,2,5,-3329245720620,3,-3329245720620,15,4,1,57380971287,0,1,7,22326679027004,23,4,1,10111222737011,0,1,7,-17888688035892,31,5,1,4529552980260,0,2,23,27908348783755,15,-22360860044865,47,5,1,59966225674,0,1,15,-12926271935,63,6,1,4532138234647,0,2,47,-26833032053838]) ++ ([31,-15511526322,95,6,1,1126887857610,0,1,31,20415990735900,127,7,1,1129473111997,0,2,95,-18096780709,63,23818655858550,175,6,1,3501642938,0,1,47,338787496416,191,7,1,4475673651911,0,2,175,-31305204062811,63,395252079152,255,8,1,1073008529261,0,2,191,27221320981200,127,451716661888] ++ ([279,5,1,9038214207750,0,1,23,6322779337685,287,6,1,3456544450999,0,2,279,33490018540506,31,7395787866946,319,7,1,3459129705386,0,2,287,-18096780709,63,8468796396207,351,7,1,53879328349,0,2,287,23818655858550,95,8468796396207,383,8,1,56464582736,0,3,351,-20682035096,319,27221320981200] ++ [127,9541804925468,447,8,1,3402665122650,0,2,319,451716661888,191,8584068234088,511,9,1,0,0,3,447,30623986103850,383,508181244624,255,9657076763349])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511],23,511,-34247650547334,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4531636583124,0,24899989855542,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] [⟨1,4530469368811,0,24898822641229,[(0, 1167214313)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4530469368811,0,24898822641229,[(0, 1167214313)],[2,3,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4529302154498,0,24896488212603,[(2, 2334428626),(1, 2334428626)],[3,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4529302154498,0,24896488212603,[(1, 2334428626)],[5,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5639050728038,0,28225733933223,[(5, -3329245720620),(3, -3329245720620)],[7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,57380971287,0,5899054906219,[(7, 22326679027004)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,10111222737011,0,57280635125390,[(7, -17888688035892)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4529552980260,0,29372286341635,[(23, 27908348783755),(15, -22360860044865)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,59966225674,0,5911981178154,[(15, -12926271935)],[47,63,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4532138234647,0,33868642028642,[(47, -26833032053838),(31, -15511526322)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1126887857610,0,8956295605735,[(31, 20415990735900)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1129473111997,0,10049986170092,[(95, -18096780709),(63, 23818655858550)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,3501642938,0,5573193681738,[(47, 338787496416)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4475673651911,0,36878397744549,[(175, -31305204062811),(63, 395252079152)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1073008529261,0,9657076763349,[(191, 27221320981200),(127, 451716661888)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,9038214207750,0,57796173608584,[(23, 6322779337685)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3456544450999,0,24306155068078,[(279, 33490018540506),(31, 7395787866946)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,3459129705386,0,27729502225824,[(287, -18096780709),(63, 8468796396207)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,53879328349,0,487499209528,[(287, 23818655858550),(95, 8468796396207)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,56464582736,0,508181244624,[(351, -20682035096),(319, 27221320981200),(127, 9541804925468)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,3402665122650,0,30623986103850,[(319, 451716661888),(191, 8584068234088)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 30623986103850),(383, 508181244624),(255, 9657076763349)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 105, 112530165496125),(21, 30, -789691986019425),(20, 48, 2496802022334),(19, 15, -5864358747048),(18, 18, -443855778656442),(17, 9, -198057055706556),(16, 3, -147417909969666),(15, 27, -304128005974659),(14, 12, -456975926086023),(13, 3, -44762563120590),(12, 15, -180583681591356),(11, 6, -72987984144684),(10, 9, -321855019489368),(9, 3, -45778925609838),(8, 6, -195483928560084),(7, 3, -166386247982721),(6, 3, -45740146794033),(5, 3, -112720183875045),(4, 1, -34244148904395),(3, 2, -68488297808790),(2, 1, -34246483333021),(1, 1, -34246483333021),(0, 1, -34247650547334)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,58,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,38,[]⟩]
def batchB003 : List Choice := [⟨5,42,[]⟩,⟨7,27,[]⟩,⟨15,20,[15]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩]
def batchB008 : List Choice := [⟨47,8,[]⟩,⟨63,0,[]⟩,⟨95,27,[1,4,5,6,7,8,13,19,20,21,22]⟩,⟨127,2,[]⟩,⟨175,3,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R07793

namespace NOTTKernel.R07793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07793
