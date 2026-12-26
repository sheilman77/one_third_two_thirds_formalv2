import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043457500764,[],[[49021638483290000,7,7,8],[5097836151671000000,27,9418],[48286111960000000,1,0],[48286111960000000,1,1],[48286111960000000,1,2],[48286111960000000,1,3],[48286111960000000,1,4],[48286111960000000,1,5],[48286111960000000,1,6],[48286111960000000,1,7],[48286111960000000,1,8]]⟩
def wire : List Int := (([9,6,-45633533975663,27,0,0,0,5141293652434,-30587016910026,0,1,1,0,5136465041238,-30587016910026,1,0,4828611196,2,1,1,5136465041238,0,1,0,4828611196,3,2,1,5131636430042,0,2,2,9657222392,1,9657222392,5,2,1,5131636430042,-30587016910026,1,1,9657222392,7,3,1,5126807818846] ++ ([0,2,5,14485833588,3,14485833588,9,2,1,5131636430042,-30587016910026,1,1,9657222392,11,3,1,6345240643349,0,2,9,-3640812639921,3,-3640812639921,13,3,1,5126807818846,-30587016910026,2,9,14485833588,5,14485833588,15,4,1,6340412032153,0,3,13,-4854416853228,11,19314444784,7,-4854416853228,23,4] ++ [1,5121979207650,0,1,7,19314444784,31,5,1,6335583420957,0,2,23,-6068021066535,15,24143055980,39,4,1,5121979207650,0,1,7,19314444784,47,5,1,6335583420957,0,2,39,-6068021066535,15,24143055980,55,5,1,5117150596454,0,2,39,24143055980,23,24143055980,63,6,1,6330754809761])) ++ ([0,3,55,-7281625279842,47,28971667176,31,28971667176,95,6,1,6330754809761,0,1,31,28971667176,127,7,1,6325926198565,0,2,95,33800278372,63,33800278372,255,8,1,200500914538,0,1,127,49003402272216,267,4,1,6144739728811,0,1,11,802003658152,271,5,1,6139911117615,0,2] ++ ([267,24143055980,15,1002504572690,287,6,1,6135082506419,0,2,271,28971667176,31,1203005487228,303,6,1,6135082506419,0,2,271,28971667176,47,1203005487228,319,7,1,6130253895223,0,3,303,33800278372,287,33800278372,63,1403506401766,351,7,1,6130253895223,0,2,287,33800278372,95,1403506401766,383,8] ++ [1,6125425284027,0,3,351,38628889568,319,38628889568,127,1604007316304,511,9,1,0,0,2,383,55128827556243,255,1804508230842])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383,511],27,511,-45633533975663,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5141293652434,-30587016910026,43632514669528,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5136465041238,-30587016910026,43627686058332,[(0, 4828611196)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383,511]⟩] [⟨2,5136465041238,0,43627686058332,[(0, 4828611196)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,5131636430042,0,43618028835940,[(2, 9657222392),(1, 9657222392)],[3,7,11,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5131636430042,-30587016910026,43618028835940,[(1, 9657222392)],[5,7,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5126807818846,0,43603543002352,[(5, 14485833588),(3, 14485833588)],[7,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5131636430042,-30587016910026,46054894484946,[(1, 9657222392)],[9,11,13,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6345240643349,0,50914139949370,[(9, -3640812639921),(3, -3640812639921)],[11,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5126807818846,-30587016910026,46040408651358,[(9, 14485833588),(5, 14485833588)],[13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6340412032153,0,50894825504586,[(13, -4854416853228),(11, 19314444784),(7, -4854416853228)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5121979207650,0,43584228557568,[(7, 19314444784)],[23,31,55,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6335583420957,0,50870682448606,[(23, -6068021066535),(15, 24143055980)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5121979207650,0,43584228557568,[(7, 19314444784)],[39,47,55,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6335583420957,0,50870682448606,[(39, -6068021066535),(15, 24143055980)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5117150596454,0,43560085501588,[(39, 24143055980),(23, 24143055980)],[55,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6330754809761,0,50841710781430,[(55, -7281625279842),(47, 28971667176),(31, 28971667176)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,6330754809761,0,50841710781430,[(31, 28971667176)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6325926198565,0,50807910503058,[(95, 33800278372),(63, 33800278372)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,200500914538,0,1804508230842,[(127, 49003402272216)],[255,511]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,6144739728811,0,55254371447339,[(11, 802003658152)],[267,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6139911117615,0,55230228391359,[(267, 24143055980),(15, 1002504572690)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6135082506419,0,55201256724183,[(271, 28971667176),(31, 1203005487228)],[287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6135082506419,0,55201256724183,[(271, 28971667176),(47, 1203005487228)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6130253895223,0,55167456445811,[(303, 33800278372),(287, 33800278372),(63, 1403506401766)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,6130253895223,0,55167456445811,[(287, 33800278372),(95, 1403506401766)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6125425284027,0,55128827556243,[(351, 38628889568),(319, 38628889568),(127, 1604007316304)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 55128827556243),(255, 1804508230842)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,267,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(26, 183, 869338998498909),(25, 144, -7071588983078016),(24, 33, -1616811421187463),(23, 72, -3542258184489720),(22, 22, -1078529088906924),(21, 22, -1078529088906924),(20, 11, -537297640442283),(19, 3, -145373571371532),(18, 39, -67999007524905),(17, 39, -1979131696141329),(16, 11, -554464508824149),(15, 28, -1425985398173688),(14, 6, -273366628846338),(13, 11, -554783197163085),(12, 3, -136755743591109),(11, 11, -554783197163085),(10, 3, -136755743591109),(9, 8, -400016534820211),(8, 2, -152383158437026),(7, 3, -147779582345988),(6, 1, -76206065052101),(5, 3, -136813686925461),(4, 1, -76206065052101),(3, 2, -91238096284150),(2, 1, -45628705364467),(1, 1, -76215722274493),(0, 1, -76220550885689)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,9,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06269

namespace NOTTKernel.R06269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06269
