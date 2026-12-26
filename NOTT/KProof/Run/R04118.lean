import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,23,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042451913970,[],[[37608397340900000,7,6,7],[31195801329550000,7,7,8],[16542466543310000000,1,9],[1469578670021000000000,5,8,9],[42451913970000000,1,0],[42451913970000000,1,1],[42451913970000000,1,2],[42451913970000000,1,3],[42451913970000000,1,4],[42451913970000000,1,5],[42451913970000000,1,6],[42451913970000000,1,7],[42451913970000000,1,8]]⟩
def wire : List Int := ((([10,2,-16743024880101,36,0,0,0,1692453376902,0,0,1,1,0,1688208185505,0,1,0,4245191397,2,1,1,1688208185505,0,1,0,4245191397,3,2,1,1683962994108,0,2,2,8490382794,1,8490382794,5,2,1,1683962994108,0,1,1,8490382794,7,3,1,1679717802711] ++ [0,2,5,12735574191,3,12735574191,9,2,1,1683962994108,0,1,1,8490382794,11,3,1,1679717802711,0,2,9,12735574191,3,12735574191,13,3,1,1679717802711,0,2,9,12735574191,5,12735574191,15,4,1,1675472611314,0,3,13,16980765588,11,16980765588,7,16980765588,23,4]) ++ ([1,3920422923381,0,1,7,-8962820482680,31,5,1,4850934447893,0,2,23,-4652557622560,15,-15877309182895,34,2,1,1683962994108,0,1,2,8490382794,35,3,1,1679717802711,0,2,34,12735574191,3,12735574191,39,4,1,1675472611314,0,2,35,16980765588,7,16980765588,43,4,1,1675472611314] ++ [0,2,35,16980765588,11,16980765588,47,5,1,1671227419917,0,3,43,21225956985,39,21225956985,15,21225956985,55,5,1,3916177731984,0,2,39,-11203525603350,23,21225956985,63,6,1,4846689256496,0,3,55,-5583069147072,47,-19052771019474,31,25471148382,95,6,1,151092806498,0,1,31,28199049848370])) ++ (([127,7,1,146847615101,0,2,95,29716339779,63,32898891489765,159,6,1,4712577215586,0,1,31,830143393842,191,7,1,4708332024189,0,2,159,29716339779,63,968500626149,223,7,1,12735574191,0,2,159,32898891489765,95,968500626149,255,8,1,8490382794,0,3,223,33961531176,191,37598733131160] ++ [127,1106857858456,279,5,1,4096600524897,0,1,23,-880888007580,287,6,1,5027112049409,0,2,279,-5583069147072,31,-1057065609096,311,6,1,4092355333500,0,2,279,25471148382,55,-1057065609096,319,7,1,5022866858012,0,3,311,-6513580671584,287,29716339779,63,-1233243210612,351,7,1,327270408014,0,2]) ++ ([287,32898891489765,95,-1233243210612,383,8,1,323025216617,0,3,351,33961531176,319,37598733131160,127,-1409420812128,415,7,1,4888754817102,0,2,287,968500626149,159,-1233243210612,447,8,1,4884509625705,0,3,415,33961531176,319,1106857858456,191,-1409420812128,479,8,1,188913175707,0,3,415,37598733131160,351,1106857858456] ++ [223,-1409420812128,511,9,1,184667984310,0,4,479,38206722573,447,42298574772555,383,1245215090763,255,-1585598413644,1023,10,1,0,0,1,511,1846679843100])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023],36,1023,-16743024880101,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1692453376902,0,13627736166226,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩] [⟨1,1688208185505,0,13623490974829,[(0, 4245191397)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1688208185505,0,13623490974829,[(0, 4245191397)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩] [⟨3,1683962994108,0,13615000592035,[(2, 8490382794),(1, 8490382794)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1683962994108,0,13615000592035,[(1, 8490382794)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1679717802711,0,13602265017844,[(5, 12735574191),(3, 12735574191)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1683962994108,0,13615000592035,[(1, 8490382794)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1679717802711,0,13602265017844,[(9, 12735574191),(3, 12735574191)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1679717802711,0,13602265017844,[(9, 12735574191),(5, 12735574191)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1675472611314,0,13585284252256,[(13, 16980765588),(11, 16980765588),(7, 16980765588)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3920422923381,0,24810035812591,[(7, -8962820482680)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4850934447893,0,29462593435151,[(23, -4652557622560),(15, -15877309182895)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1683962994108,0,15265002054967,[(2, 8490382794)],[34,35,39,43,47,55,63,127,191,255,311,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨13,1679717802711,0,15252266480776,[(34, 12735574191),(3, 12735574191)],[35,39,43,47,55,63,127,191,255,311,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1675472611314,0,15235285715188,[(35, 16980765588),(7, 16980765588)],[39,47,55,63,127,191,255,311,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1675472611314,0,15235285715188,[(35, 16980765588),(11, 16980765588)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1671227419917,0,15214059758203,[(43, 21225956985),(39, 21225956985),(15, 21225956985)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,3916177731984,0,28683761630605,[(39, -11203525603350),(23, 21225956985)],[55,63,127,191,255,311,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4846689256496,0,34266830777677,[(55, -5583069147072),(47, -19052771019474),(31, 25471148382)],[63,127,191,255,319,383,447,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,151092806498,0,1263543586781,[(31, 28199049848370)],[95,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,146847615101,0,1367939287912,[(95, 29716339779),(63, 32898891489765)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4712577215586,0,33193934450397,[(31, 830143393842)],[159,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4708332024189,0,37859814560616,[(159, 29716339779),(63, 968500626149)],[191,255,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,12735574191,0,295042960632,[(159, 32898891489765),(95, 968500626149)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,8490382794,0,261081429456,[(223, 33961531176),(191, 37598733131160),(127, 1106857858456)],[255,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,4096600524897,0,30307566766822,[(23, -880888007580)],[279,287,311,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,5027112049409,0,35890635913894,[(279, -5583069147072),(31, -1057065609096)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,4092355333500,0,34177047393439,[(279, 25471148382),(55, -1057065609096)],[311,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,5022866858012,0,40690628065023,[(311, -6513580671584),(287, 29716339779),(63, -1233243210612)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,327270408014,0,2991744424129,[(287, 32898891489765),(95, -1233243210612)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,323025216617,0,3091894933863,[(351, 33961531176),(319, 37598733131160),(127, -1409420812128)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,4888754817102,0,39483619696833,[(287, 968500626149),(159, -1233243210612)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,4884509625705,0,44145254615655,[(415, 33961531176),(319, 1106857858456),(191, -1409420812128)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,188913175707,0,1884886565673,[(415, 37598733131160),(351, 1106857858456),(223, -1409420812128)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,184667984310,0,1846679843100,[(479, 38206722573),(447, 42298574772555),(383, 1245215090763),(255, -1585598413644)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨35,0,0,0,[(511, 1846679843100)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(35, 480, 2402805569145120),(34, 480, 1516399244457120),(33, 72, 68975672633706),(32, 142, -4745131299940866),(31, 25, -802179510431763),(30, 142, -10310483307522),(29, 25, -54096067341331),(28, 66, -2280915925284718),(27, 12, -333522999891783),(26, 14, -459682568510294),(25, 3, -79683786665937),(24, 124, 213510513747246),(23, 22, -11381266466784),(22, 51, -1664057059743353),(21, 11, -342490275370823),(20, 51, -85783454198905),(19, 11, -41432304371015),(18, 40, -1360633689156059),(17, 9, -244402036189128),(16, 20, -333586940182920),(15, 6, -100203437796786),(14, 6, -100203437796786),(13, 3, -50152661195157),(12, 1, -16730289305910),(11, 11, -351621852703085),(10, 3, -77041122643197),(9, 8, -133604583729048),(8, 2, -33435107463438),(7, 3, -50152661195157),(6, 1, -16730289305910),(5, 3, -50152661195157),(4, 1, -16730289305910),(3, 2, -33460578611820),(2, 1, -16738779688704),(1, 1, -16738779688704),(0, 1, -16743024880101)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,5,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨95,24,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R04118

namespace NOTTKernel.R04118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,23,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04118
