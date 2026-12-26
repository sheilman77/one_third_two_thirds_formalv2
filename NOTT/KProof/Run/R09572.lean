import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3216780000000000,32169516209144208720,[1,1,1,2,1,3,2,5,1,4,9,5,14,9,23,14,37,23,60],[[1391256242790435882000000,0,3,4],[125603954201528586000000,0,7,8],[551123786954636280000000,15],[4654844214444837000000000,32,8,100,953,9530,5],[1906899045546600000000,1,0],[1906899045546600000000,1,1],[1906899045546600000000,1,2],[1906899045546600000000,1,3],[1906899045546600000000,1,4],[1906899045546600000000,1,5],[1906899045546600000000,1,6],[1906899045546600000000,1,7],[1906899045546600000000,1,8],[1,33,5,0,16533713608639088400000000000],[1,34,5,1,16533713608639088400000000000],[1,33,7,0,16533713608639088400000000000],[1,34,7,1,5511237869546362800000000000],[1,33,15,0,16533713608639088400000000000],[1,34,15,1,3306742721727817680000000000],[1,33,21,0,16533713608639088400000000000],[1,34,21,1,16533713608639088400000000000],[1,33,23,0,33067427217278176800000000000],[1,34,23,1,8266856804319544200000000000],[1,33,31,0,49601140825917265200000000000],[1,34,31,1,5511237869546362800000000000],[1,33,47,0,16533713608639088400000000000],[1,34,47,1,3306742721727817680000000000],[1,33,63,0,66134854434556353600000000000],[1,34,63,1,4723918173896882400000000000],[1,33,95,0,49601140825917265200000000000],[1,34,95,1,5511237869546362800000000000],[1,33,127,0,115735995260473618800000000000],[1,34,127,1,5031999793933635600000000000],[1,33,191,0,66134854434556353600000000000],[1,34,191,1,4723918173896882400000000000],[1,33,255,0,181870849695029972400000000000],[1,34,255,1,4915428370135945200000000000],[1,33,383,0,115735995260473618800000000000],[1,34,383,1,5031999793933635600000000000],[1,33,511,0,297606844955503591200000000000],[1,34,511,1,4960114082591726520000000000]]⟩
def wire : List Int := (([9,7,-1246473488956,19,0,0,0,145238602138,0,0,1,1,0,145179322391,0,1,0,59279747,2,1,0,145179322391,0,1,0,59279747,3,2,1,145120042644,0,2,2,118559494,1,118559494,5,2,1,145120042644,-5139833500780,1,1,118559494,7,3,1,145060762897] ++ [-1713277833594,2,5,177839241,3,177839241,11,3,1,145060762897,0,1,3,177839241,15,4,1,145001483150,-1027966700156,2,11,237118988,7,237118988,21,3,1,145060762897,-5139833500780,1,5,4325174397260,23,4,1,145001483150,-2569916750390,2,21,237118988,7,4325233677007,31,5,1,144942203403,-1713277833594,2]) ++ ([23,296398735,15,296398735,47,5,1,144942203403,-1027966700156,1,15,296398735,63,6,1,144882923656,-1468523857366,2,47,355678482,31,355678482,95,6,1,144882923656,-1713277833594,1,31,355678482,127,7,1,144823643909,-1564297152412,2,95,414958229,63,414958229,191,7,1,144823643909,-1468523857366,1,63,414958229] ++ [255,8,1,144764364162,-1528058608340,2,191,474237976,127,474237976,383,8,1,59279747,-1564297152412,1,127,1548579770083,511,9,1,0,-1541950050234,2,383,533517723,255,1302879277458]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511],19,511,-1246473488956,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,145238602138,0,1305013348350,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511]⟩] [⟨1,145179322391,0,1304954068603,[(0, 59279747)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,145179322391,0,1304954068603,[(0, 59279747)],[2,3,7,11,15,23,31,47,63,95,127,191,255,383,511]⟩] [⟨3,145120042644,0,1304835509109,[(2, 118559494),(1, 118559494)],[3,7,11,15,23,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,145120042644,-5139833500780,1304835509109,[(1, 118559494)],[5,7,15,21,23,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,145060762897,-1713277833594,1304657669868,[(5, 177839241),(3, 177839241)],[7,15,23,31,47,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,145060762897,0,1304657669868,[(3, 177839241)],[11,15,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,145001483150,-1027966700156,1304420550880,[(11, 237118988),(7, 237118988)],[15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,145060762897,-5139833500780,1304657669868,[(5, 4325174397260)],[21,23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,145001483150,-2569916750390,1304420550880,[(21, 237118988),(7, 4325233677007)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,144942203403,-1713277833594,1304124152145,[(23, 296398735),(15, 296398735)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,144942203403,-1027966700156,1304124152145,[(15, 296398735)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,144882923656,-1468523857366,1303768473663,[(47, 355678482),(31, 355678482)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,144882923656,-1713277833594,1303768473663,[(31, 355678482)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,144823643909,-1564297152412,1303353515434,[(95, 414958229),(63, 414958229)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,144823643909,-1468523857366,1303353515434,[(63, 414958229)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,144764364162,-1528058608340,1302879277458,[(191, 474237976),(127, 474237976)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,59279747,-1564297152412,533517723,[(127, 1548579770083)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,-1541950050234,0,[(383, 533517723),(255, 1302879277458)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(18, 60, 3147794474536),(17, 23, 5607758581665),(16, 37, -50678768280720),(15, 14, -20686738955608),(14, 23, -30009576130244),(13, 9, -9326571798691),(12, 14, -20692548370814),(11, 5, -11367754964535),(10, 9, -9329772905029),(9, 4, 2036796464572),(8, 1, -2060954753235),(7, 5, -11369236958210),(6, 2, -2492235620948),(5, 3, -8878186932204),(4, 1, -6386129150495),(3, 2, -2492591299430),(2, 1, -1246414209209),(1, 1, -1246414209209),(0, 1, -1246473488956)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩]
def batchB001 : List Choice := [⟨5,150,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,23,[]⟩,⟨15,16,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 7004841141951925621493081634899098602969250572490001538436871632258708273139029781461889063878886072341483883125914500833290747817308958160164788695805241783543197594748167034800409725967305858290521285651927996565372420038911162553605565025021574491172209184055102490636380769210223461191071904425421868201632874960024101738115894687250092930674620689168273853195482444845963335245747027383994353872952699296129146812017013989662044068787020919698989735530500612114)] 12 678154290550525847385733357082668709893)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 7004841141951925621493081634899098602969250572490001538436871632258708273139029781461889063878886072341483883125914500833290747817308958160164788695805241783543197594748167034800409725967305858290521285651927996565372420038911162553605565025021574491172209184055102490636380769210223461191071904425421868201632874960024101738115894687250092930674620689168273853195482444845963335245747027383994353872952699296129146812017013989662044068787020919698989735530500612114)] 11 331130024682873948918815115763021831)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 150 :=
  Sparse.segment view sB001P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09572

namespace NOTTKernel.R09572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09572
