import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013378743080,[],[[304011840382200000,4,6,7],[32420196210870000,7,7,8],[18589309875450000000,32,8,200,1849,9245,3],[14865270090000000,1,0],[14865270090000000,1,1],[14865270090000000,1,2],[14865270090000000,1,3],[14865270090000000,1,4],[14865270090000000,1,5],[14865270090000000,1,6],[14865270090000000,1,7],[14865270090000000,1,8]]⟩
def wire : List Int := (([9,7,-31519029204632,25,0,0,0,3731240718168,0,0,1,1,0,3729754191159,0,1,0,1486527009,2,1,0,3729754191159,0,1,0,1486527009,3,2,1,3728267664150,0,2,2,2973054018,1,2973054018,5,2,1,3728267664150,0,1,1,2973054018,7,3,1,3726781137141] ++ [0,2,5,4459581027,3,4459581027,15,4,1,4531098586954,0,1,7,-3217269799252,23,4,1,3725294610132,0,1,7,5946108036,31,5,1,4750932679744,0,2,23,-5128190348060,15,-1099170463950,47,5,1,4750932679744,0,1,15,-1099170463950,63,6,1,4970766772534,0,2,47,-1319004556740]) ++ ([31,-1319004556740,95,6,1,1488007129115,0,1,31,19577553303774,127,7,1,1707841221905,0,2,95,-1538838649530,63,22840478854403,175,6,1,3520420338851,0,1,47,7383074045358,191,7,1,3740254431641,0,2,175,-1538838649530,63,8613586386251,255,8,1,477328881012,0,2,191,26103404405032,127,9844098727144] ++ ([271,5,1,4053769705942,0,1,15,2386644405060,287,6,1,4273603798732,0,2,271,-1319004556740,31,2863973286072,303,6,1,4273603798732,0,2,271,-1319004556740,47,2863973286072,319,7,1,4493437891522,0,3,303,-1538838649530,287,-1538838649530,63,3341302167084,351,7,1,1010678248103,0,2,287,22840478854403] ++ [95,3341302167084,383,8,1,1230512340893,0,3,351,-1758672742320,319,26103404405032,127,3818631048096,431,7,1,3043091457839,0,2,303,8613586386251,175,3341302167084,447,8,1,3262925550629,0,3,431,-1758672742320,319,9844098727144,191,3818631048096,511,9,1,0,0,3,447,29366329955661,383,11074611068037,255,4295959929108])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511],25,511,-31519029204632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3731240718168,0,27065448232526,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨1,3729754191159,0,27063961705517,[(0, 1486527009)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3729754191159,0,27063961705517,[(0, 1486527009)],[2,3,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3728267664150,0,27060988651499,[(2, 2973054018),(1, 2973054018)],[3,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3728267664150,0,27060988651499,[(1, 2973054018)],[5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3726781137141,0,27056529070472,[(5, 4459581027),(3, 4459581027)],[7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4531098586954,0,31079602846546,[(7, -3217269799252)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3725294610132,0,27050582962436,[(7, 5946108036)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4750932679744,0,32178773310496,[(23, -5128190348060),(15, -1099170463950)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4750932679744,0,35661532953915,[(15, -1099170463950)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4970766772534,0,36980537510655,[(47, -1319004556740),(31, -1319004556740)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1488007129115,0,12601220006722,[(31, 19577553303774)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,1707841221905,0,14140058656252,[(95, -1538838649530),(63, 22840478854403)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3520420338851,0,28860525684610,[(47, 7383074045358)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3740254431641,0,30399364334140,[(175, -1538838649530),(63, 8613586386251)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,477328881012,0,4295959929108,[(191, 26103404405032),(127, 9844098727144)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4053769705942,0,30837412623380,[(15, 2386644405060)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,4273603798732,0,32156417180120,[(271, -1319004556740),(31, 2863973286072)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4273603798732,0,35639176823539,[(271, -1319004556740),(47, 2863973286072)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4493437891522,0,37178015473069,[(303, -1538838649530),(287, -1538838649530),(63, 3341302167084)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,1010678248103,0,9315938325717,[(287, 22840478854403),(95, 3341302167084)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1230512340893,0,11074611068037,[(351, -1758672742320),(319, 26103404405032),(127, 3818631048096)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,3043091457839,0,27607657213341,[(303, 8613586386251),(175, 3341302167084)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3262925550629,0,29366329955661,[(431, -1758672742320),(319, 9844098727144),(191, 3818631048096)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 29366329955661),(383, 11074611068037),(255, 4295959929108)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(24, 126, 180604933323198),(23, 45, -1137167451602415),(22, 9, -223491955002162),(21, 54, -589175117816646),(20, 15, -175471365279615),(19, 24, -830777311001238),(18, 6, -199866951039654),(17, 9, -301172094029244),(16, 3, -97022206310310),(15, 27, -128557261022400),(14, 12, -349152072946743),(13, 3, -85330428781266),(12, 15, -240307521843201),(11, 6, -99911393942502),(10, 9, -336727405693146),(9, 3, -107479650917340),(8, 6, -217376713765146),(7, 3, -94512491803626),(6, 3, -104182139525490),(5, 3, -94530330127734),(4, 1, -31514569623605),(3, 2, -63029139247210),(2, 1, -31517542677623),(1, 1, -31517542677623),(0, 1, -31519029204632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10382

namespace NOTTKernel.R10382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10382
