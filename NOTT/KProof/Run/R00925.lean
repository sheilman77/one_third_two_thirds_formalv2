import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024459397327,[],[[104857397934600000,3,3,4,3],[44757130103270000,7,4,5],[2049586642542000000000,5,5,7],[121306318389200000000,25,7,20,173],[30574246660000000,1,0],[30574246660000000,1,1],[30574246660000000,1,2],[30574246660000000,1,3],[30574246660000000,1,4],[30574246660000000,1,5],[30574246660000000,1,6],[30574246660000000,1,7]]⟩
def wire : List Int := (([8,4,-19175191101029,24,0,0,0,2450585765110,0,0,1,1,1,2545045720524,0,1,0,-94459955414,2,1,1,2447528340444,0,1,0,3057424666,3,2,1,5704013407117,0,2,2,-6512970133346,1,-6317935373186,5,2,1,2541988295858,0,1,1,6114849332,7,3,1,5700955982451] ++ [0,2,5,-9476903059779,3,9172273998,9,2,1,1395896936433,0,1,1,2298297568182,11,3,1,4554864623026,0,2,9,-9476903059779,3,3447446352273,13,3,1,1392839511767,0,2,9,9172273998,5,3447446352273,15,4,1,4551807198360,0,3,13,-12635870746372,11,12229698664,7,4596595136364,23,4]) ++ ([1,1158321058088,0,1,7,18170539697452,31,5,1,9172273997,0,2,23,5745743920455,15,22713174621815,35,3,1,6077495707694,0,1,3,-1120446901731,39,4,1,6074438283028,0,2,35,12229698664,7,-1493929202308,43,4,1,4928346923603,0,2,35,4596595136364,11,-1493929202308,47,5,1,4925289498937] ++ ([0,3,43,15287123330,39,5745743920455,15,-1867411502885,55,5,1,1531803358665,0,2,39,22713174621815,23,-1867411502885,63,6,1,382654574574,0,3,55,6894892704546,47,27255809546178,31,-2240893803462,87,5,1,1155263633422,0,1,23,15287123330,95,6,1,6114849331,0,2,87,6894892704546,31,18344547996] ++ [119,6,1,1528745933999,0,2,87,-2240893803462,55,18344547996,127,7,1,379597149908,0,3,119,8044041488637,95,-2614376104039,63,21401972662,191,7,1,3057424666,0,1,63,2657180049356,255,8,1,0,0,2,191,24459397328,127,3036777199264])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255],24,255,-19175191101029,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2450585765110,0,12731059405430,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] [⟨1,2545045720524,0,12825519360844,[(0, -94459955414)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,2447528340444,0,17853231401780,[(0, 3057424666)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,5704013407117,0,24366201535126,[(2, -6512970133346),(1, -6317935373186)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2541988295858,0,13965495870937,[(1, 6114849332)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5700955982451,0,24357029261128,[(5, -9476903059779),(3, 9172273998)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1395896936433,0,10527221792662,[(1, 2298297568182)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4554864623026,0,23166149963700,[(9, -9476903059779),(3, 3447446352273)],[11,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1392839511767,0,10518049518664,[(9, 9172273998),(5, 3447446352273)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4551807198360,0,23153920265036,[(13, -12635870746372),(11, 12229698664),(7, 4596595136364)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1158321058088,0,6186489563676,[(7, 18170539697452)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,9172273997,0,440745643221,[(23, 5745743920455),(15, 22713174621815)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6077495707694,0,32301936471709,[(3, -1120446901731)],[35,39,43,47,55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6074438283028,0,32289706773045,[(35, 12229698664),(7, -1493929202308)],[39,47,55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4928346923603,0,29952736116192,[(35, 4596595136364),(11, -1493929202308)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4925289498937,0,29937448992862,[(43, 15287123330),(39, 5745743920455),(15, -1867411502885)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1531803358665,0,9576532151230,[(39, 22713174621815),(23, -1867411502885)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,382654574574,0,2681639446684,[(55, 6894892704546),(47, 27255809546178),(31, -2240893803462)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1155263633422,0,7317293799771,[(23, 15287123330)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6114849331,0,422401095225,[(87, 6894892704546),(31, 18344547996)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,1528745933999,0,11080818687901,[(87, -2240893803462),(55, 18344547996)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,379597149908,0,3036777199264,[(119, 8044041488637),(95, -2614376104039),(63, 21401972662)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,3057424666,0,24459397328,[(63, 2657180049356)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 24459397328),(127, 3036777199264)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(23, 99, 237084297914443),(22, 37, 103586958179326),(21, 62, -55687844320387),(20, 11, -87498453998388),(19, 14, -26135750582108),(18, 3, -25437304495886),(17, 37, 5271296353154),(16, 8, -55485224476084),(15, 18, -438772446572436),(14, 5, -119628235459828),(13, 5, -137965697210628),(12, 2, -53513584042800),(11, 11, -21584914227816),(10, 3, -25483165865876),(9, 8, -195044377097825),(8, 2, -32778271069101),(7, 3, -70826054082832),(6, 1, -16971353488261),(5, 3, -79994784958232),(4, 1, -19263536207111),(3, 2, -51272690239338),(2, 1, -19172133676363),(1, 1, -19269651056443),(0, 1, -19175191101029)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00925

namespace NOTTKernel.R00925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00925
