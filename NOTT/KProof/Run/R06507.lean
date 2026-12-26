import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002974194386,[],[[184177739020500000,0,6,7],[23014221791060000,7,5,6],[213757296713200000,3,6,7,6],[18807114091190000,7,7,8],[183851605443700000,6,8],[3304660430000000,1,0],[3304660430000000,1,1],[3304660430000000,1,2],[3304660430000000,1,3],[3304660430000000,1,4],[3304660430000000,1,5],[3304660430000000,1,6],[3304660430000000,1,7],[3304660430000000,1,8]]⟩
def wire : List Int := (([9,2,-17586436289940,31,0,0,0,1841490248820,0,0,1,1,0,1841159782777,0,1,0,330466043,2,1,1,2479592596577,0,1,0,-638102347757,3,2,1,2479262130534,0,2,2,660932086,1,-1276204695514,5,2,1,1840829316734,0,1,1,660932086,7,3,1,2478931664491] ++ ([0,2,5,-1914307043271,3,991398129,9,2,1,1840829316734,0,1,1,660932086,11,3,1,2478931664491,0,2,9,-1914307043271,3,991398129,13,3,1,1840498850691,0,2,9,991398129,5,991398129,15,4,1,2478601198448,0,3,13,-2552409391028,11,1321864172,7,1321864172,23,4] ++ [1,3249413967009,0,1,7,-3081929210072,31,5,1,3249083500966,0,2,23,1652330215,15,-3852411512590,63,6,1,375312373201,0,1,31,17242626766590,87,5,1,3214138426997,0,1,23,176377700060,95,6,1,3213807960954,0,2,87,1982796258,31,211653240072,127,7,1,340036833189,0,2])) ++ (([95,20116397894355,63,246928780084,191,7,1,164392644435,0,1,63,3318215491567,255,8,1,129117104423,0,2,191,282204320096,127,1687357830128,258,2,1,2350475492154,0,1,2,258234208846,259,3,1,2350145026111,0,2,258,991398129,3,387351313269,263,4,1,2349814560068,0,2,259,1321864172] ++ [7,516468417692,267,4,1,2349814560068,0,2,259,1321864172,11,516468417692,271,5,1,2349484094025,0,3,267,1652330215,263,1652330215,15,645585522115,279,5,1,3120296862586,0,2,263,-3852411512590,23,645585522115,287,6,1,3119966396543,0,3,279,1982796258,271,-4622893815108,31,774702626538,319,7]) ++ ([1,246195268778,0,2,287,20116397894355,63,903819730961,343,6,1,3085021322574,0,2,279,211653240072,87,774702626538,351,7,1,3084690856531,0,3,343,2313262301,287,246928780084,95,903819730961,383,8,1,210919728766,0,3,351,22990169022120,319,282204320096,127,1032936835384,447,8,1,35275540012,0,2] ++ [319,3529135220333,191,1032936835384,511,9,1,0,0,3,447,317479860108,383,1898277558894,255,1162053939807])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511],31,511,-17586436289940,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1841490248820,0,13924090269181,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,1841159782777,0,13923759803138,[(0, 330466043)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] [⟨2,2479592596577,0,16477491058338,[(0, -638102347757)],[2,3,7,11,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2479262130534,0,16476830126252,[(2, 660932086),(1, -1276204695514)],[3,7,11,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1840829316734,0,13923098871052,[(1, 660932086)],[5,7,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2478931664491,0,16475838728123,[(5, -1914307043271),(3, 991398129)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1840829316734,0,13923098871052,[(1, 660932086)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2478931664491,0,16475838728123,[(9, -1914307043271),(3, 991398129)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1840498850691,0,13922107472923,[(9, 991398129),(5, 991398129)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2478601198448,0,16474516863951,[(13, -2552409391028),(11, 1321864172),(7, 1321864172)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3249413967009,0,20328580706756,[(7, -3081929210072)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3249083500966,0,20326928376541,[(23, 1652330215),(15, -3852411512590)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,375312373201,0,3084301609951,[(31, 17242626766590)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,3214138426997,0,22967792460548,[(23, 176377700060)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3213807960954,0,22965809664290,[(87, 1982796258),(31, 211653240072)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,340036833189,0,2849411769935,[(95, 20116397894355),(63, 246928780084)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,164392644435,0,1350416695492,[(63, 3318215491567)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,129117104423,0,1162053939807,[(191, 282204320096),(127, 1687357830128)],[255,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,2350475492154,0,17677951550753,[(2, 258234208846)],[258,259,263,267,271,279,287,319,343,351,383,447,511]⟩] [⟨19,2350145026111,0,17676960152624,[(258, 991398129),(3, 387351313269)],[259,263,267,271,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,2349814560068,0,17675638288452,[(259, 1321864172),(7, 516468417692)],[263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2349814560068,0,17675638288452,[(259, 1321864172),(11, 516468417692)],[267,271,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,2349484094025,0,17673985958237,[(267, 1652330215),(263, 1652330215),(15, 645585522115)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3120296862586,0,22298862569603,[(263, -3852411512590),(23, 645585522115)],[279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3119966396543,0,22296879773345,[(279, 1982796258),(271, -4622893815108),(31, 774702626538)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,246195268778,0,2180481878990,[(287, 20116397894355),(63, 903819730961)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,3085021322574,0,24890759843315,[(279, 211653240072),(87, 774702626538)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3084690856531,0,24888446581014,[(343, 2313262301),(287, 246928780084),(95, 903819730961)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,210919728766,0,1898277558894,[(351, 22990169022120),(319, 282204320096),(127, 1032936835384)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,35275540012,0,317479860108,[(319, 3529135220333),(191, 1032936835384)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 317479860108),(383, 1898277558894),(255, 1162053939807)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(30, 240, 168225720541445),(29, 62, 24453812902407),(28, 142, -119573492419058),(27, 66, -1445047249978798),(26, 12, -257386467504337),(25, 51, -142985863947310),(24, 40, -897174901778354),(23, 9, -196314842650717),(22, 20, -366863967467500),(21, 6, -109307385147460),(20, 6, -109307385147460),(19, 3, -54276798629206),(18, 1, -17966304428851),(17, 36, -67727706464600),(16, 11, -23908524576490),(15, 25, -89107375162366),(14, 14, -313044267280533),(13, 3, -65300611893882),(12, 11, -60408894983727),(11, 11, -250077789416217),(10, 3, -65829744994062),(9, 8, -153433709312080),(8, 2, -35168906987364),(7, 3, -56583957363846),(6, 1, -17585444891811),(5, 3, -56583957363846),(4, 1, -17585444891811),(3, 2, -37086188225022),(2, 1, -18224538637697),(1, 1, -17586105823897),(0, 1, -17586436289940)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,5,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨63,34,[1,9,10,11,12,15,17,18,19,20,22,24,25,26,28,29,30,31,32]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,5,[2,3,4]⟩]
def batchB014 : List Choice := [⟨191,15,[1,2,4,5,7,8,9,11,12,13,14]⟩,⟨255,5,[1,2,3,4]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,1,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R06507

namespace NOTTKernel.R06507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06507
