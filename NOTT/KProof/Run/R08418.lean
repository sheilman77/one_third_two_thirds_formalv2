import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016701482782,[],[[328754482387500000,4,3,4],[33562275880630000,7,6,7],[32894005441840000000,1,8],[68682764188000000000,5,7,8],[18557203090000000,1,0],[18557203090000000,1,1],[18557203090000000,1,2],[18557203090000000,1,3],[18557203090000000,1,4],[18557203090000000,1,5],[18557203090000000,1,6],[18557203090000000,1,7]]⟩
def wire : List Int := (([9,7,-31768532412881,25,0,0,0,3304246306653,0,0,1,1,0,3302390586344,0,1,0,1855720309,2,1,0,3302390586344,0,1,0,1855720309,3,2,1,3539868129214,0,2,2,-474955085740,1,-474955085740,5,2,1,3539868129214,0,1,1,-474955085740,7,3,1,3777345672084] ++ [0,2,5,-712432628610,3,-712432628610,11,3,1,11134321852,0,1,3,10586201422086,15,4,1,248611864722,0,2,11,-949910171480,7,14114935229448,21,3,1,6586223969602,0,1,5,-9139067521164,23,4,1,6823701512472,0,2,21,-949910171480,7,-12185423361552,31,5,1,4197840836312,0,2]) ++ ([23,13129303380800,15,-19746144857950,37,3,1,3538012408905,0,1,5,5567160927,39,4,1,3775489951775,0,2,37,-949910171480,7,7422881236,47,5,1,246756144413,0,2,39,17643669036810,15,9278601545,53,4,1,6584368249293,0,2,37,-12185423361552,21,7422881236,55,5,1,6821845792163,0,3] ++ ([53,-1187387714350,39,-15231779201940,23,9278601545,63,6,1,4195985116003,0,3,55,15755164056960,47,-23695373829540,31,11134321854,95,6,1,5567160927,0,1,31,25153642052310,127,7,1,3711440618,0,2,95,12990042163,63,29345915727695,159,6,1,7414847175690,0,1,31,-19302038036268,191,7,1,7412991455381] ++ [0,2,159,12990042163,63,-22519044375646,223,7,1,3222573500305,0,2,159,29345915727695,95,-22519044375646,255,8,1,3220717779996,0,3,223,14845762472,191,33538189403080,127,-25736050715024,447,8,1,4192273675385,0,1,191,25765742239968,511,9,1,0,0,2,447,37730463078465,255,28986460019964])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,447,511],25,511,-31768532412881,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3304246306653,0,17834088426638,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,447,511]⟩] [⟨1,3302390586344,0,17832232706329,[(0, 1855720309)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,3302390586344,0,17832232706329,[(0, 1855720309)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,3539868129214,0,18307187792069,[(2, -474955085740),(1, -474955085740)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3539868129214,0,22073399142301,[(1, -474955085740)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3777345672084,0,22785831770911,[(5, -712432628610),(3, -712432628610)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,11134321852,0,7720986369983,[(3, 10586201422086)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,248611864722,0,8670896541463,[(11, -949910171480),(7, 14114935229448)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6586223969602,0,40596434608733,[(5, -9139067521164)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6823701512472,0,41546344780213,[(21, -949910171480),(7, -12185423361552)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4197840836312,0,28417041399413,[(23, 13129303380800),(15, -19746144857950)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3538012408905,0,25594710068425,[(5, 5567160927)],[37,39,47,53,55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,3775489951775,0,26544620239905,[(37, -949910171480),(7, 7422881236)],[39,47,55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,246756144413,0,8900951203095,[(39, 17643669036810),(15, 9278601545)],[47,63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,6584368249293,0,47164101375245,[(37, -12185423361552),(21, 7422881236)],[53,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6821845792163,0,48351489089595,[(53, -1187387714350),(39, -15231779201940),(23, 9278601545)],[55,63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4195985116003,0,32596325032635,[(55, 15755164056960),(47, -23695373829540),(31, 11134321854)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,5567160927,0,3263399347103,[(31, 25153642052310)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,3711440618,0,3250409304940,[(95, 12990042163),(63, 29345915727695)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,7414847175690,0,58347221510131,[(31, -19302038036268)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,7412991455381,0,62524649423044,[(159, 12990042163),(63, -22519044375646)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3222573500305,0,29001305782436,[(159, 29345915727695),(95, -22519044375646)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3220717779996,0,28986460019964,[(223, 14845762472),(191, 33538189403080),(127, -25736050715024)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,4192273675385,0,37730463078465,[(191, 25765742239968)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 37730463078465),(255, 28986460019964)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(24, 129, 220835530859279),(23, 37, -1179757444015865),(22, 92, -2662188480864749),(21, 18, -537275025948705),(20, 37, -2133089906894681),(19, 9, -499408994457174),(18, 37, -280769903203931),(17, 9, -99307873659972),(16, 28, -1003264580298886),(15, 10, -458834514369758),(14, 2, -85794764397177),(13, 9, -163132898798792),(12, 4, -132025899365923),(11, 1, -32236064617385),(10, 9, -325690652130762),(9, 4, -177749072776378),(8, 1, -41380699299476),(7, 5, -101728068587834),(6, 2, -43310860712452),(5, 3, -98862193220766),(4, 1, -32241631778312),(3, 2, -64483263556624),(2, 1, -31766676692572),(1, 1, -31766676692572),(0, 1, -31768532412881)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,78,[]⟩]
def batchB001 : List Choice := [⟨5,34,[]⟩,⟨7,22,[]⟩]
def batchB003 : List Choice := [⟨11,56,[]⟩,⟨15,25,[]⟩,⟨21,6,[]⟩]
def batchB006 : List Choice := [⟨23,8,[]⟩,⟨31,6,[]⟩,⟨37,7,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨53,4,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R08418

namespace NOTTKernel.R08418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08418
