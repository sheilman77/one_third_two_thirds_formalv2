import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049302395695,[],[[120399280358700000,4,4,5],[43634197261470000,7,5,6],[746457880860000000,1,7],[22786590831260000000,1,8],[2090238686987000000000,5,6,8],[54780439660000000,1,0],[54780439660000000,1,1],[54780439660000000,1,2],[54780439660000000,1,3],[54780439660000000,1,4],[54780439660000000,1,5],[54780439660000000,1,6]]⟩
def wire : List Int := (([9,7,-22589222814244,33,0,0,0,2391651178971,0,0,1,1,0,2386173135005,0,1,0,5478043966,2,1,0,2386173135005,0,1,0,5478043966,3,2,1,2380695091039,0,2,2,10956087932,1,10956087932,5,2,1,5643112427062,0,1,1,-6513878584114,7,3,1,5637634383096] ++ ([0,2,5,16434131898,3,-9770817876171,11,3,1,2375217047073,0,1,3,16434131898,15,4,1,5719807015232,0,2,11,-13378359872636,7,-328690528544,21,3,1,4345990903408,0,1,5,3891364570962,23,4,1,4340512859442,0,2,21,21912175864,7,5188486094616,31,5,1,4422685491578,0,2] ++ [23,-410863160680,15,6485607618270,47,5,1,1382723399672,0,1,15,21685418077800,63,6,1,85601876018,0,2,47,7782729141924,31,26022501693360,69,3,1,5820576735269,0,1,5,-532392924621,71,4,1,5815098691303,0,2,69,21912175864,7,-709857232828,79,5,1,5897271323439,0,2,71,-410863160680])) ++ (([15,-887321541035,85,4,1,4523455211615,0,2,69,5188486094616,21,-709857232828,87,5,1,4517977167649,0,3,85,27390219830,71,6485607618270,23,-887321541035,95,6,1,4600149799785,0,3,87,-493035792816,79,7782729141924,31,-1064785849242,111,6,1,1560187707879,0,2,79,26022501693360,47,-1064785849242,127,7] ++ [1,263066184225,0,3,111,9079850665578,95,30359585308920,63,-1242250157449,175,6,1,1308077611586,0,1,47,447874728516,191,7,1,10956087932,0,2,175,9079850665578,63,522520516602,239,7,1,1485541919793,0,2,175,-1242250157449,111,522520516602,255,8,1,188420396139,0,3,239,10376972189232,191,-1419714465656]) ++ ([127,597166304688,327,5,1,5626678295164,0,1,71,942101980695,335,6,1,5708850927300,0,2,327,-493035792816,79,1130522376834,343,6,1,4329556771510,0,2,327,7782729141924,87,1130522376834,351,7,1,4411729403646,0,3,343,-575208424952,335,9079850665578,95,1318942772973,367,7,1,1371767311740,0,2] ++ [335,30359585308920,111,1318942772973,383,8,1,74645788086,0,3,367,10376972189232,351,34696668924480,127,1507363169112,495,8,1,1297121523654,0,2,367,597166304688,239,1507363169112,511,9,1,0,0,3,495,11674093712886,383,671812092774,255,1695783565251])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511],33,511,-22589222814244,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2391651178971,0,16921245227081,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] (HAppend.hAppend [⟨1,2386173135005,0,16915767183115,[(0, 5478043966)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] [⟨2,2386173135005,0,16915767183115,[(0, 5478043966)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2380695091039,0,16904811095183,[(2, 10956087932),(1, 10956087932)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5643112427062,0,29954480439275,[(1, -6513878584114)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5637634383096,0,29938046307377,[(5, 16434131898),(3, -9770817876171)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2375217047073,0,16888376963285,[(3, 16434131898)],[11,15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5719807015232,0,30266736835921,[(11, -13378359872636),(7, -328690528544)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4345990903408,0,26432140324741,[(5, 3891364570962)],[21,23,31,63,85,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4340512859442,0,26410228148877,[(21, 21912175864),(7, 5188486094616)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4422685491578,0,26821091309557,[(23, -410863160680),(15, 6485607618270)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1382723399672,0,8581318758121,[(15, 21685418077800)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,85601876018,0,798589616197,[(47, 7782729141924),(31, 26022501693360)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5820576735269,0,36892576636008,[(5, -532392924621)],[69,71,79,85,87,95,111,127,239,255,327,335,343,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,5815098691303,0,36870664460144,[(69, 21912175864),(7, -709857232828)],[71,79,87,95,111,127,239,255,327,335,343,351,367,383,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,5897271323439,0,37281527620824,[(71, -410863160680),(15, -887321541035)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,4523455211615,0,32073114997820,[(69, 5188486094616),(21, -709857232828)],[85,87,95,127,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4517977167649,0,32045724777990,[(85, 27390219830),(71, 6485607618270),(23, -887321541035)],[87,95,127,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4600149799785,0,32538760570806,[(87, -493035792816),(79, 7782729141924),(31, -1064785849242)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1560187707879,0,11259025927464,[(79, 26022501693360),(47, -1064785849242)],[111,127,239,255,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,263066184225,0,2179175261886,[(111, 9079850665578),(95, 30359585308920),(63, -1242250157449)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,1308077611586,0,9355919765173,[(47, 447874728516)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,10956087932,0,276069099595,[(175, 9079850665578),(63, 522520516602)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨23,1485541919793,0,12072755754483,[(175, -1242250157449),(111, 522520516602)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,188420396139,0,1695783565251,[(239, 10376972189232),(191, -1419714465656),(127, 597166304688)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨25,5626678295164,0,40915333798110,[(71, 942101980695)],[327,335,343,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,5708850927300,0,41408369590926,[(327, -493035792816),(79, 1130522376834)],[335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4329556771510,0,34793272592302,[(327, 7782729141924),(87, 1130522376834)],[343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,4411729403646,0,35368481017254,[(343, -575208424952),(335, 9079850665578),(95, 1318942772973)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1371767311740,0,11048784282006,[(335, 30359585308920),(111, 1318942772973)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,74645788086,0,671812092774,[(367, 10376972189232),(351, 34696668924480),(127, 1507363169112)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨31,1297121523654,0,11674093712886,[(367, 597166304688),(239, 1507363169112)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(495, 11674093712886),(383, 671812092774),(255, 1695783565251)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495]⟩
def initial : Sparse.Cells := [(32, 278, 1464699767733300),(31, 46, -263751892573166),(30, 138, 876381582408261),(29, 27, -126133613069623),(28, 55, -1339642842847712),(27, 14, -336104620138807),(26, 13, -411745153258523),(25, 4, -121737670218381),(24, 94, 62948043169043),(23, 19, -182381669943247),(22, 19, -27550157597842),(21, 5, -55957438739748),(20, 56, 69250660899660),(19, 14, -127528267648682),(18, 28, -738708607796812),(17, 10, -256803090256462),(16, 2, -50357646200655),(15, 9, -298210041260384),(14, 4, -125506078141161),(13, 1, -29630016279013),(12, 14, -24307259418412),(11, 5, -58196812382328),(10, 9, -239226607985944),(9, 4, -103387290663246),(8, 1, -25206258783430),(7, 5, -166623902771328),(6, 2, -45112709100896),(5, 3, -93768402339528),(4, 1, -29097623354392),(3, 2, -45145577364692),(2, 1, -22583744770278),(1, 1, -22583744770278),(0, 1, -22589222814244)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,3,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09073

namespace NOTTKernel.R09073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09073
