import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009952204716,[],[[64594776135500000,4,5,6],[29179476569850000,7,6,7],[31450250716120000,7,7,8],[164553975502400000000,26,8,20,177],[11058005240000000,1,0],[11058005240000000,1,1],[11058005240000000,1,2],[11058005240000000,1,3],[11058005240000000,1,4],[11058005240000000,1,5],[11058005240000000,1,6],[11058005240000000,1,7],[11058005240000000,1,8]]⟩
def wire : List Int := (([9,4,-26918261247006,32,0,0,0,3301031714761,0,0,1,1,1,3299925914237,0,1,0,1105800524,2,1,1,3299925914237,0,1,0,1105800524,3,2,1,3298820113713,0,2,2,2211601048,1,2211601048,5,2,1,3298820113713,0,1,1,2211601048,7,3,1,3344739310216] ++ ([0,2,5,-137757589509,3,-137757589509,9,2,1,3298820113713,0,1,1,2211601048,11,3,1,3297714313189,0,2,9,3317401572,3,3317401572,13,3,1,3297714313189,0,2,9,3317401572,5,3317401572,15,4,1,3343633509692,0,3,13,-183676786012,11,-183676786012,7,4423202096,23,4] ++ [1,4125329491242,0,1,7,-3122360724104,31,5,1,4896504577889,0,2,23,-3855875433235,15,-7764355340985,39,4,1,2650660751311,0,1,7,2776314235620,47,5,1,2649554950787,0,2,39,5529002620,15,3470392794525,55,5,1,3431250932337,0,2,39,-3902950905130,23,3470392794525,63,6,1,4202426018984])) ++ (([0,3,55,-4627050519882,47,-9317226409182,31,4164471353430,95,6,1,1851117994565,0,1,31,18272319499944,127,7,1,1157039435660,0,2,95,4858549912335,63,21317706083268,159,6,1,3886625381189,0,1,31,6059275180200,191,7,1,3192546822284,0,2,159,4858549912335,63,7069154376900,223,7,1,841238797865] ++ [0,2,159,21317706083268,95,7069154376900,255,8,1,147160238960,0,3,223,5552628471240,191,24363092666592,127,8079033573600,279,5,1,3978169252282,0,1,23,735801194800,287,6,1,4749344338929,0,2,279,-4627050519882,31,882961433760,311,6,1,3284090693377,0,2,279,4164471353430,55,882961433760,319,7]) ++ ([1,4055265780024,0,3,311,-5398225606529,287,4858549912335,63,1030121672720,351,7,1,1703957755605,0,2,287,21317706083268,95,1030121672720,383,8,1,1009879196700,0,3,351,5552628471240,319,24363092666592,127,1177281911680,415,7,1,3739465142229,0,2,287,7069154376900,159,1030121672720,447,8,1,3045386583324,0,3] ++ [415,5552628471240,319,8079033573600,191,1177281911680,479,8,1,694078558905,0,3,415,24363092666592,351,8079033573600,223,1177281911680,511,9,1,0,0,4,479,6246707030145,447,27408479249916,383,9088912770300,255,1324442150640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511],32,511,-26918261247006,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3301031714761,0,24051358448629,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3299925914237,0,24050252648105,[(0, 1105800524)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] [⟨2,3299925914237,0,24050252648105,[(0, 1105800524)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3298820113713,0,24048041047057,[(2, 2211601048),(1, 2211601048)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3298820113713,0,24048041047057,[(1, 2211601048)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3344739310216,0,24185798636566,[(5, -137757589509),(3, -137757589509)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3298820113713,0,24273829773299,[(1, 2211601048)],[9,11,13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3297714313189,0,24270512371727,[(9, 3317401572),(3, 3317401572)],[11,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3297714313189,0,24270512371727,[(9, 3317401572),(5, 3317401572)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3343633509692,0,24454189157739,[(13, -183676786012),(11, -183676786012),(7, 4423202096)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4125329491242,0,28362669065489,[(7, -3122360724104)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4896504577889,0,32218544498724,[(23, -3855875433235),(15, -7764355340985)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2650660751311,0,21409484400946,[(7, 2776314235620)],[39,47,55,63,127,191,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2649554950787,0,21403955398326,[(39, 5529002620),(15, 3470392794525)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3431250932337,0,26094131287626,[(39, -3902950905130),(23, 3470392794525)],[55,63,127,191,255,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4202426018984,0,30721181807508,[(55, -4627050519882),(47, -9317226409182),(31, 4164471353430)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1851117994565,0,13946224998780,[(31, 18272319499944)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1157039435660,0,9403475724240,[(95, 4858549912335),(63, 21317706083268)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3886625381189,0,28194776705148,[(31, 6059275180200)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3192546822284,0,25687534817232,[(159, 4858549912335),(63, 7069154376900)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,841238797865,0,6877070621880,[(159, 21317706083268),(95, 7069154376900)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,147160238960,0,1324442150640,[(223, 5552628471240),(191, 24363092666592),(127, 8079033573600)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3978169252282,0,31016396167131,[(23, 735801194800)],[279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4749344338929,0,35643446687013,[(279, -4627050519882),(31, 882961433760)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3284090693377,0,28053779830363,[(279, 4164471353430),(55, 882961433760)],[311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4055265780024,0,33452005436892,[(311, -5398225606529),(287, 4858549912335),(63, 1030121672720)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1703957755605,0,14325740603745,[(287, 21317706083268),(95, 1030121672720)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1009879196700,0,9088912770300,[(351, 5552628471240),(319, 24363092666592),(127, 1177281911680)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3739465142229,0,30609799696737,[(287, 7069154376900),(159, 1030121672720)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3045386583324,0,27408479249916,[(415, 5552628471240),(319, 8079033573600),(191, 1177281911680)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,694078558905,0,6246707030145,[(415, 24363092666592),(351, 8079033573600),(223, 1177281911680)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 6246707030145),(447, 27408479249916),(383, 9088912770300),(255, 1324442150640)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 402, 768557284837614),(30, 72, -365364126148908),(29, 115, -2586632787587296),(28, 25, -677192844727581),(27, 115, -889019627142880),(26, 25, -343369633321245),(25, 51, -1551809333094337),(24, 9, -235178622636816),(23, 14, -473315365033664),(22, 3, -88317782892741),(21, 100, -169833377842582),(20, 22, -181755006161842),(19, 39, -954391028355498),(18, 11, -314176979370437),(17, 39, -421088093060010),(16, 11, -179833491853253),(15, 28, -891594420573946),(14, 6, -164652022406925),(13, 11, -261670783081820),(12, 3, -72829161597969),(11, 11, -380829006352637),(10, 3, -90525186477141),(9, 8, -216621350847911),(8, 2, -53823252887724),(7, 3, -80734879331586),(6, 1, -26914943845434),(5, 3, -81158104304829),(4, 1, -26914943845434),(3, 2, -53829887690868),(2, 1, -26917155446482),(1, 1, -26917155446482),(0, 1, -26918261247006)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[4]⟩,⟨127,3,[2]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[2]⟩,⟨255,2,[1]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01205

namespace NOTTKernel.R01205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01205
