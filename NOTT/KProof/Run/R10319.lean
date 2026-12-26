import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010879655805,[],[[87662082671900000,3,6,7,6],[43902247234650000,7,7,8],[23665772249080000000,32,8,200,1849,9245,3],[12088506450000000,1,0],[12088506450000000,1,1],[12088506450000000,1,2],[12088506450000000,1,3],[12088506450000000,1,4],[12088506450000000,1,5],[12088506450000000,1,6],[12088506450000000,1,7],[12088506450000000,1,8]]⟩
def wire : List Int := (([9,7,-41063004575881,27,0,0,0,4744034105619,0,0,1,1,0,4742825254974,0,1,0,1208850645,2,1,0,4742825254974,0,1,0,1208850645,3,2,1,4741616404329,0,2,2,2417701290,1,2417701290,5,2,1,4741616404329,0,1,1,2417701290,7,3,1,4740407553684] ++ ([0,2,5,3626551935,3,3626551935,15,4,1,5911914794942,0,1,7,-4686028965032,23,4,1,4739198703039,0,1,7,4835402580,31,5,1,5910705944297,0,2,23,-5857536206290,15,6044253225,47,5,1,5910705944297,0,1,15,6044253225,63,6,1,5909497093652,0,2,47,7253103870] ++ [31,7253103870,79,5,1,4952559380694,0,1,15,4796777071240,95,6,1,4951350530049,0,2,79,7253103870,31,5756132485488,111,6,1,4951350530049,0,2,79,7253103870,47,5756132485488,127,7,1,4950141679404,0,3,111,8461954515,95,8461954515,63,6715487899736,191,7,1,1303493991244,0,1])) ++ ([63,32242021716856,255,8,1,344138576996,0,2,191,7674843313984,127,36848024819264,271,5,1,5567776217946,0,1,15,1720692884980,287,6,1,5566567367301,0,2,271,7253103870,31,2064831461976,303,6,1,5566567367301,0,2,271,7253103870,47,2064831461976,319,7,1,5565358516656,0,3,303,8461954515] ++ ([287,8461954515,63,2408970038972,335,6,1,4608420803698,0,2,271,5756132485488,79,2064831461976,351,7,1,4607211953053,0,3,335,8461954515,287,6715487899736,95,2408970038972,367,7,1,4607211953053,0,3,335,8461954515,303,6715487899736,111,2408970038972,383,8,1,4606003102408,0,4,367,9670805160,351,9670805160] ++ [319,7674843313984,127,2753108615968,447,8,1,959355414248,0,2,319,36848024819264,191,2753108615968,511,9,1,0,0,3,447,8634198728232,383,41454027921672,255,3097247192964])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511],27,511,-41063004575881,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4744034105619,0,37175917627834,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,4742825254974,0,37174708777189,[(0, 1208850645)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,4742825254974,0,37174708777189,[(0, 1208850645)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,4741616404329,0,37172291075899,[(2, 2417701290),(1, 2417701290)],[3,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4741616404329,0,37172291075899,[(1, 2417701290)],[5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4740407553684,0,37168664523964,[(5, 3626551935),(3, 3626551935)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5911914794942,0,43027409580899,[(7, -4686028965032)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4739198703039,0,37163829121384,[(7, 4835402580)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5910705944297,0,43021365327674,[(23, -5857536206290),(15, 6044253225)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,5910705944297,0,43021365327674,[(15, 6044253225)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5909497093652,0,43014112223804,[(47, 7253103870),(31, 7253103870)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4952559380694,0,39960987070613,[(15, 4796777071240)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4951350530049,0,39953733966743,[(79, 7253103870),(31, 5756132485488)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4951350530049,0,39953733966743,[(79, 7253103870),(47, 5756132485488)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4950141679404,0,39945272012228,[(111, 8461954515),(95, 8461954515),(63, 6715487899736)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1303493991244,0,10772090506948,[(63, 32242021716856)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,344138576996,0,3097247192964,[(191, 7674843313984),(127, 36848024819264)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5567776217946,0,45497938605881,[(15, 1720692884980)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5566567367301,0,45490685502011,[(271, 7253103870),(31, 2064831461976)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5566567367301,0,45490685502011,[(271, 7253103870),(47, 2064831461976)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5565358516656,0,45482223547496,[(303, 8461954515),(287, 8461954515),(63, 2408970038972)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4608420803698,0,41472160681347,[(271, 5756132485488),(79, 2064831461976)],[335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4607211953053,0,41463698726832,[(335, 8461954515),(287, 6715487899736),(95, 2408970038972)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4607211953053,0,41463698726832,[(335, 8461954515),(303, 6715487899736),(111, 2408970038972)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4606003102408,0,41454027921672,[(367, 9670805160),(351, 9670805160),(319, 7674843313984),(127, 2753108615968)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,959355414248,0,8634198728232,[(319, 36848024819264),(191, 2753108615968)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 8634198728232),(383, 41454027921672),(255, 3097247192964)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(26, 156, 351187891210584),(25, 33, -269671861125702),(24, 90, -3362201102246148),(23, 18, -682444140942762),(22, 24, -913058588938572),(21, 6, -231435380911206),(20, 24, -1053906133788213),(19, 6, -263054217510105),(18, 9, -397585079951340),(17, 3, -132063262656189),(16, 33, -134939373767514),(15, 9, -124896300543537),(14, 24, -963469258712169),(13, 6, -242752061880789),(12, 9, -366209021251488),(11, 3, -122835010097409),(10, 9, -415074495995241),(9, 3, -137207208551454),(8, 6, -277932565378617),(7, 3, -123152748208293),(6, 3, -137225341311129),(5, 3, -123167254416033),(4, 1, -41059378023946),(3, 2, -82118756047892),(2, 1, -41061795725236),(1, 1, -41061795725236),(0, 1, -41063004575881)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[2,3]⟩,⟨255,2,[1]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10319

namespace NOTTKernel.R10319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10319
