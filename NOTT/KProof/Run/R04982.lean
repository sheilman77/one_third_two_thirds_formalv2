import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069813075987,[],[[25788245876600000,3,5,6,5],[48710587706170000,7,6,7],[25998517247920000000,1,8],[2278964054268000000000,5,7,8],[77570084430000000,1,0],[77570084430000000,1,1],[77570084430000000,1,2],[77570084430000000,1,3],[77570084430000000,1,4],[77570084430000000,1,5],[77570084430000000,1,6],[77570084430000000,1,7]]⟩
def wire : List Int := (([9,2,-25561438311501,30,0,0,0,2661907792334,0,0,1,1,0,2654150783891,0,1,0,7757008443,2,1,1,2654150783891,0,1,0,7757008443,3,2,1,2670376844114,0,2,2,-32452120446,1,-32452120446,5,2,1,2646393775448,0,1,1,15514016886,7,3,1,2662619835671] ++ ([0,2,5,-48678180669,3,23271025329,9,2,1,2646393775448,0,1,1,15514016886,11,3,1,2662619835671,0,2,9,-48678180669,3,23271025329,13,3,1,2638636767005,0,2,9,23271025329,5,23271025329,15,4,1,6144528538933,0,3,13,-14023567087712,11,-13927634813048,7,-13927634813048,23,4] ++ [1,2654862827228,0,1,7,31028033772,31,5,1,6136771530490,0,2,23,-17409543516310,15,38785042215,35,3,1,2380754308240,0,1,3,868867607622,39,4,1,2372997299797,0,2,35,31028033772,7,1158490143496,43,4,1,2372997299797,0,2,35,31028033772,11,1158490143496,47,5,1,5854906003059])) ++ (([0,3,43,-17409543516310,39,-17409543516310,15,1448112679370,55,5,1,2365240291354,0,2,39,38785042215,23,1448112679370,63,6,1,5847148994616,0,3,55,-20891452219572,47,46542050658,31,1737735215244,95,6,1,305136552760,0,1,31,34989809866380,127,7,1,15514016886,0,2,95,2027357751118,63,40821444844110] ++ [143,5,1,6449902192571,0,1,15,-1526868268190,159,6,1,6442145184128,0,2,143,46542050658,31,-1832241921828,175,6,1,6160279656697,0,2,143,1737735215244,47,-1832241921828,191,7,1,6152522648254,0,3,175,54299059101,159,2027357751118,63,-2137615575466,223,7,1,610510206398,0,2,159,40821444844110]) ++ ([95,-2137615575466,255,8,1,320887670524,0,3,223,2316980286992,191,46653079821840,127,-2442989229104,415,7,1,6121257513604,0,1,159,2246213693668,447,8,1,5831634977730,0,2,415,2316980286992,191,2567101364192,479,8,1,289622535874,0,2,415,46653079821840,223,2567101364192,511,9,1,0,0,3] ++ [479,2606602822866,447,52484714799570,255,2887989034716])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511],30,511,-25561438311501,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2661907792334,0,20058244785232,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2654150783891,0,20050487776789,[(0, 7757008443)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2654150783891,0,20074470845455,[(0, 7757008443)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2670376844114,0,20106922965901,[(2, -32452120446),(1, -32452120446)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2646393775448,0,20034973759903,[(1, 15514016886)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2662619835671,0,20083651940572,[(5, -48678180669),(3, 23271025329)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2646393775448,0,23500656402942,[(1, 15514016886)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2662619835671,0,23573317652277,[(9, -48678180669),(3, 23271025329)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2638636767005,0,23477385377613,[(9, 23271025329),(5, 23271025329)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6144528538933,0,37500952465325,[(13, -14023567087712),(11, -13927634813048),(7, -13927634813048)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2654862827228,0,20052623906800,[(7, 31028033772)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6136771530490,0,37462167423110,[(23, -17409543516310),(15, 38785042215)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2380754308240,0,20444805506137,[(3, 868867607622)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2372997299797,0,20413777472365,[(35, 31028033772),(7, 1158490143496)],[39,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2372997299797,0,23903443184070,[(35, 31028033772),(11, 1158490143496)],[43,47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5854906003059,0,41312986700380,[(43, -17409543516310),(39, -17409543516310),(15, 1448112679370)],[47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2365240291354,0,20374992430150,[(39, 38785042215),(23, 1448112679370)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5847148994616,0,41266444649722,[(55, -20891452219572),(47, 46542050658),(31, 1737735215244)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,305136552760,0,2472357556730,[(31, 34989809866380)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,15514016886,0,444999805612,[(95, 2027357751118),(63, 40821444844110)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6449902192571,0,46041691081826,[(15, -1526868268190)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6442145184128,0,45995149031168,[(143, 46542050658),(31, -1832241921828)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6160279656697,0,49595367915657,[(143, 1737735215244),(47, -1832241921828)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6152522648254,0,49541068856556,[(175, 54299059101),(159, 2027357751118),(63, -2137615575466)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,610510206398,0,5173704187058,[(159, 40821444844110),(95, -2137615575466)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,320887670524,0,2887989034716,[(223, 2316980286992),(191, 46653079821840),(127, -2442989229104)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6121257513604,0,49259682644706,[(159, 2246213693668)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5831634977730,0,52484714799570,[(415, 2316980286992),(191, 2567101364192)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,289622535874,0,2606602822866,[(415, 46653079821840),(223, 2567101364192)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 2606602822866),(447, 52484714799570),(255, 2887989034716)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(29, 310, 2322105599077435),(28, 49, 113133775569673),(27, 101, -3908730625529418),(26, 19, -749992799277317),(25, 160, 226944470405616),(24, 30, -100294982693730),(23, 82, -3413262763568693),(22, 26, -1071158855742018),(21, 19, -792670859457009),(20, 8, -328282822247300),(19, 48, -37296254335609),(18, 11, -59717803944685),(17, 37, -1510272844885292),(16, 8, -194690798309613),(15, 18, -723797560623766),(14, 5, -122609575396923),(13, 5, -122609575396923),(12, 2, -49434531631764),(11, 11, -444605712474865),(10, 3, -76619486161875),(9, 8, -316067876101780),(8, 2, -51029792521686),(7, 3, -76712570263191),(6, 1, -25538167286172),(5, 3, -76712570263191),(4, 1, -25538167286172),(3, 2, -51172266847008),(2, 1, -25553681303058),(1, 1, -25553681303058),(0, 1, -25561438311501)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04982

namespace NOTTKernel.R04982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04982
