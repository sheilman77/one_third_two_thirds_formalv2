import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,5],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010191290723,[],[[277209911643700000,4,1,2],[185111111178800000,3,5,6,5],[26046906553370000,7,7,8],[277209911643700000,6,8],[11323656360000000,1,0],[11323656360000000,1,1],[11323656360000000,1,2],[11323656360000000,1,3],[11323656360000000,1,4],[11323656360000000,1,5],[11323656360000000,1,6],[11323656360000000,1,7],[11323656360000000,1,8]]⟩
def wire : List Int := ((([9,6,-26483316779734,34,0,0,0,2984099222834,0,0,1,1,0,3184775672875,0,1,0,-200676450041,2,1,1,9058925085,0,1,0,2975040297749,3,2,1,209735375126,0,2,2,-401352900082,1,5950080595498,5,2,1,6659134688213,0,1,1,-6948718030676,7,3,1,3856247723861] ++ [0,2,5,8408660893056,3,-10939537046205,9,2,1,3183643307239,0,1,1,2264731272,11,3,1,208603009490,0,2,9,8925120893247,3,3397096908,13,3,1,6658002322577,0,2,9,-10423077046014,5,3397096908,15,4,1,3855115358225,0,3,13,11211547857408,11,-14586049394940,7,4529462544,23,4]) ++ ([1,3855115358225,0,1,7,4529462544,31,5,1,3853982992589,0,2,23,5661828180,15,5661828180,39,4,1,1831850913041,0,1,7,8097587243280,47,5,1,1830718547405,0,2,39,5661828180,15,10121984054100,55,5,1,1830718547405,0,2,39,5661828180,23,10121984054100,63,6,1,1829586181769] ++ [0,3,55,6794193816,47,6794193816,31,12146380864920,95,6,1,5703961738741,0,1,31,-11099872476912,127,7,1,3679564927921,0,2,95,14170777675740,63,-12949851223064,223,7,1,2450742855384,0,1,95,22772532183499,255,8,1,426346044564,0,2,223,16195174486560,127,26025751066856,261,3,1,6232788643649])) ++ (([0,1,5,1279038133692,263,4,1,3429901679297,0,2,261,11211547857408,7,1705384178256,269,4,1,6231656278013,0,2,261,4529462544,13,1705384178256,271,5,1,3428769313661,0,3,269,14014434821760,263,5661828180,15,2131730222820,279,5,1,3428769313661,0,2,263,5661828180,23,2131730222820,287,6] ++ [1,3427636948025,0,3,279,6794193816,271,6794193816,31,2558076267384,295,5,1,1405504868477,0,2,263,10121984054100,39,2131730222820,303,6,1,1404372502841,0,3,295,6794193816,271,12146380864920,47,2558076267384,311,6,1,1404372502841,0,3,295,6794193816,279,12146380864920,55,2558076267384,319,7,1,1403240137205]) ++ ([0,4,311,7926559452,303,7926559452,287,14170777675740,63,2984422311948,351,7,1,5277615694177,0,2,287,-12949851223064,95,2984422311948,383,8,1,3253218883357,0,3,351,16195174486560,319,-14799829969216,127,3410768356512,479,8,1,2024396810820,0,2,351,26025751066856,223,3410768356512,511,9,1,0,0,3] ++ [479,18219571297380,383,29278969950213,255,3837114401076])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,261,263,269,271,279,287,295,303,311,319,351,383,479,511],34,511,-26483316779734,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2984099222834,0,15032827592419,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,261,263,269,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨1,3184775672875,0,18409220790250,[(0, -200676450041)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,261,263,269,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,9058925085,0,12057787294670,[(0, 2975040297749)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨3,209735375126,0,12459140194752,[(2, -401352900082),(1, 5950080595498)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6659134688213,0,33131839093421,[(1, -6948718030676)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,261,263,269,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3856247723861,0,24723178200365,[(5, 8408660893056),(3, -10939537046205)],[7,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3183643307239,0,21380863991091,[(1, 2264731272)],[9,11,13,15,31,47,63,95,127,223,255,269,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,208603009490,0,12455743097844,[(9, 8925120893247),(3, 3397096908)],[11,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6658002322577,0,38253340350192,[(9, -10423077046014),(5, 3397096908)],[13,15,31,47,63,95,127,223,255,269,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3855115358225,0,27041792492784,[(13, 11211547857408),(11, -14586049394940),(7, 4529462544)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3855115358225,0,27041792492784,[(7, 4529462544)],[23,31,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3853982992589,0,29059395109788,[(23, 5661828180),(15, 5661828180)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1831850913041,0,16625590957085,[(7, 8097587243280)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1830718547405,0,16919808438684,[(39, 5661828180),(15, 10121984054100)],[47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1830718547405,0,16919808438684,[(39, 5661828180),(23, 10121984054100)],[55,63,127,255,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1829586181769,0,16913014244868,[(55, 6794193816),(47, 6794193816),(31, 12146380864920)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5703961738741,0,42804821071135,[(31, -11099872476912)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3679564927921,0,29862865467932,[(95, 14170777675740),(63, -12949851223064)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨18,2450742855384,0,20032288887636,[(95, 22772532183499)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,426346044564,0,3837114401076,[(223, 16195174486560),(127, 26025751066856)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6232788643649,0,35827392645773,[(5, 1279038133692)],[261,263,269,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3429901679297,0,24615844788365,[(261, 11211547857408),(7, 1705384178256)],[263,271,279,287,295,303,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,6231656278013,0,40647882227129,[(261, 4529462544),(13, 1705384178256)],[269,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,3428769313661,0,26633447405369,[(269, 14014434821760),(263, 5661828180),(15, 2131730222820)],[271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3428769313661,0,26633447405369,[(263, 5661828180),(23, 2131730222820)],[279,287,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3427636948025,0,28649917656737,[(279, 6794193816),(271, 6794193816),(31, 2558076267384)],[287,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1405504868477,0,14493860734265,[(263, 10121984054100),(39, 2131730222820)],[295,303,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1404372502841,0,14487066540449,[(295, 6794193816),(271, 12146380864920),(47, 2558076267384)],[303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1404372502841,0,14487066540449,[(295, 6794193816),(279, 12146380864920),(55, 2558076267384)],[311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1403240137205,0,14479139980997,[(311, 7926559452),(303, 7926559452),(287, 14170777675740),(63, 2984422311948)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,5277615694177,0,44245322364236,[(287, -12949851223064),(95, 2984422311948)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3253218883357,0,29278969950213,[(351, 16195174486560),(319, -14799829969216),(127, 3410768356512)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨32,2024396810820,0,18219571297380,[(351, 26025751066856),(223, 3410768356512)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 18219571297380),(383, 29278969950213),(255, 3837114401076)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,261,263,269,271,279,287,295,303,311,319,351,383,479]⟩
def initial : Sparse.Cells := [(33, 302, 303158257559273),(32, 55, -778484012031862),(31, 197, -5631647324762809),(30, 44, -1751668363994713),(29, 114, -1806122296283264),(28, 20, -349814658562780),(27, 33, -545138904684079),(26, 7, -128343417072181),(25, 33, -897186918146095),(24, 7, -193087879318069),(23, 15, -394520946360300),(22, 3, -99672495015763),(21, 4, -107772639210732),(20, 1, -32353673126759),(19, 50, -248599627247717),(18, 11, -209467146900445),(17, 39, -1232283691306816),(16, 11, -459965000918934),(15, 28, -565601410575230),(14, 6, -128804045187986),(13, 11, -232656652523334),(12, 3, -67453904746309),(11, 11, -337866403672902),(10, 3, -91733078088517),(9, 8, -246195605694365),(8, 2, -70734119708060),(7, 3, -62393355427784),(6, 1, -26681728498503),(5, 3, -91746666476149),(4, 1, -33632711260451),(3, 2, -44643542016344),(2, 1, -23508276481985),(1, 1, -26683993229775),(0, 1, -26483316779734)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,22,[]⟩,⟨5,5,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,7,[]⟩,⟨11,7,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨39,11,[6]⟩,⟨47,6,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,2,[1]⟩,⟨261,3,[]⟩,⟨263,4,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨279,2,[]⟩,⟨287,0,[]⟩,⟨295,4,[]⟩,⟨303,2,[]⟩]
def batchB026 : List Choice := [⟨311,2,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB026))⟩
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB026))
end NOTTKernel.R06248

namespace NOTTKernel.R06248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06248
