import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034357355253,[],[[49386504106020000,7,7,8],[5061349589398000000,27,9418],[38174839170000000,1,0],[38174839170000000,1,1],[38174839170000000,1,2],[38174839170000000,1,3],[38174839170000000,1,4],[38174839170000000,1,5],[38174839170000000,1,6],[38174839170000000,1,7],[38174839170000000,1,8]]⟩
def wire : List Int := (([9,6,-45212270957574,26,0,0,0,5095706944650,-30368097536388,0,1,1,0,5091889460733,-30368097536388,1,0,3817483917,2,1,1,5091889460733,0,1,0,3817483917,3,2,1,5088071976816,0,2,2,7634967834,1,7634967834,5,2,1,5088071976816,-30368097536388,1,1,7634967834,7,3,1,5084254492899] ++ ([0,2,5,11452451751,3,11452451751,9,2,1,5088071976816,-30368097536388,1,1,7634967834,11,3,1,5084254492899,0,2,9,11452451751,3,11452451751,13,3,1,5084254492899,-30368097536388,2,9,11452451751,5,11452451751,15,4,1,5080437008982,0,3,13,15269935668,11,15269935668,7,15269935668,23,4] ++ [1,6307938568538,0,1,7,-4894736302556,31,5,1,6304121084621,0,2,23,19087419585,15,-6118420378195,39,4,1,5080437008982,0,1,7,15269935668,47,5,1,5076619525065,0,2,39,19087419585,15,19087419585,55,5,1,6304121084621,0,2,39,-6118420378195,23,19087419585,63,6,1,6300303600704])) ++ ([0,3,55,22904903502,47,-7342104453834,31,22904903502,95,6,1,6300303600704,0,1,31,22904903502,127,7,1,6296486116787,0,2,95,26722387419,63,26722387419,255,8,1,126516662713,0,1,127,49359755632592,279,5,1,6181421905825,0,1,23,632583313565,287,6,1,6177604421908,0,2] ++ ([279,22904903502,31,759099976278,311,6,1,6177604421908,0,2,279,22904903502,55,759099976278,319,7,1,6173786937991,0,3,311,26722387419,287,26722387419,63,885616638991,351,7,1,6173786937991,0,2,287,26722387419,95,885616638991,383,8,1,6169969454074,0,3,351,30539871336,319,30539871336,127,1012133301704] ++ [511,9,1,0,0,2,383,55529725086666,255,1138649964417])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511],26,511,-45212270957574,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5095706944650,-30368097536388,43240285789349,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5091889460733,-30368097536388,43236468305432,[(0, 3817483917)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩] [⟨2,5091889460733,0,43236468305432,[(0, 3817483917)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,5088071976816,0,43228833337598,[(2, 7634967834),(1, 7634967834)],[3,7,11,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5088071976816,-30368097536388,43228833337598,[(1, 7634967834)],[5,7,13,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5084254492899,0,43217380885847,[(5, 11452451751),(3, 11452451751)],[7,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5088071976816,-30368097536388,43228833337598,[(1, 7634967834)],[9,11,13,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5084254492899,0,43217380885847,[(9, 11452451751),(3, 11452451751)],[11,15,31,47,63,95,127,255,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5084254492899,-30368097536388,43217380885847,[(9, 11452451751),(5, 11452451751)],[13,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5080437008982,0,43202110950179,[(13, 15269935668),(11, 15269935668),(7, 15269935668)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6307938568538,0,50567120307515,[(7, -4894736302556)],[23,31,55,63,95,127,255,279,287,311,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6304121084621,0,50548032887930,[(23, 19087419585),(15, -6118420378195)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,5080437008982,0,43202110950179,[(7, 15269935668)],[39,47,55,63,127,255,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5076619525065,0,43183023530594,[(39, 19087419585),(15, 19087419585)],[47,63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6304121084621,0,50548032887930,[(39, -6118420378195),(23, 19087419585)],[55,63,127,255,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6300303600704,0,50525127984428,[(55, 22904903502),(47, -7342104453834),(31, 22904903502)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6300303600704,0,50525127984428,[(31, 22904903502)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6296486116787,0,50498405597009,[(95, 26722387419),(63, 26722387419)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨18,126516662713,0,1138649964417,[(127, 49359755632592)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,6181421905825,0,55609892248923,[(23, 632583313565)],[279,287,311,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6177604421908,0,55586987345421,[(279, 22904903502),(31, 759099976278)],[287,319,351,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨21,6177604421908,0,55586987345421,[(279, 22904903502),(55, 759099976278)],[311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6173786937991,0,55560264958002,[(311, 26722387419),(287, 26722387419),(63, 885616638991)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6173786937991,0,55560264958002,[(287, 26722387419),(95, 885616638991)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,6169969454074,0,55529725086666,[(351, 30539871336),(319, 30539871336),(127, 1012133301704)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 55529725086666),(255, 1138649964417)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,279,287,311,319,351,383]⟩
def initial : Sparse.Cells := [(25, 154, 580107314173049),(24, 115, -5774321206936338),(23, 25, -1250638245856178),(22, 51, -2564549507927598),(21, 9, -447803836861941),(20, 14, -700470919463546),(19, 3, -148354557129189),(18, 39, -75897212469466),(17, 39, -2000927682140554),(16, 11, -560283222845399),(15, 28, -1441686632404496),(14, 6, -304072594300926),(13, 11, -496705095687009),(12, 3, -135522288355212),(11, 11, -560535176783921),(10, 3, -150252307069884),(9, 8, -361392768947232),(8, 2, -151114927180920),(7, 3, -135568098162216),(6, 1, -75568916042211),(5, 3, -135568098162216),(4, 1, -75568916042211),(3, 2, -90401637011646),(2, 1, -45208453473657),(1, 1, -75576551010045),(0, 1, -75580368493962)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,6,[1,2,3,4,5]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06272

namespace NOTTKernel.R06272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06272
