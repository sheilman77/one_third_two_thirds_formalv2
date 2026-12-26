import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014067302804,[],[[259753148876800000,4,4,5],[94438673644700000,4,6,7],[31712326488940000,7,7,8],[328684912589000000,6,8],[15630336450000000,1,0],[15630336450000000,1,1],[15630336450000000,1,2],[15630336450000000,1,3],[15630336450000000,1,4],[15630336450000000,1,5],[15630336450000000,1,6],[15630336450000000,1,7],[15630336450000000,1,8]]⟩
def wire : List Int := ((([9,7,-32221517875677,37,0,0,0,3300916428689,0,0,1,1,0,3299353395044,0,1,0,1563033645,2,1,0,3299353395044,0,1,0,1563033645,3,2,1,4391677204990,0,2,2,-2184647619892,1,-2184647619892,5,2,1,3486890653782,0,1,1,-375074517476,7,3,1,4579214463728] ++ [0,2,5,-3276971429838,3,-562611776214,11,3,1,4390114171345,0,1,3,4689100935,15,4,1,4835503076880,0,2,11,-1781555622140,7,-1025154452608,21,3,1,698695838987,0,1,5,8364584444385,23,4,1,1791019648933,0,2,21,-4369295239784,7,11152779259180,31,5,1,2047308262085,0,2]) ++ ([23,-1281443065760,15,13940974073975,47,5,1,7311122594035,0,1,15,-12378097585775,63,6,1,4522927779240,0,2,47,16729168888770,31,-14853717102930,79,5,1,3820801952375,0,1,15,5073505622525,95,6,1,1032607137580,0,2,79,16729168888770,31,6088206747030,111,6,1,6296421469530,0,2,79,-14853717102930] ++ [47,6088206747030,127,7,1,3508226654735,0,3,111,19517363703565,95,-17329336620085,63,7102907871535,175,6,1,4225752418648,0,1,47,18512221052322,191,7,1,1437557603853,0,2,175,19517363703565,63,21597591227709,239,7,1,3211051294143,0,2,175,7102907871535,111,21597591227709,255,8,1,422856479348,0,3])) ++ (([239,22305558518360,191,8117608996040,127,24682961403096,259,3,1,3968820725642,0,1,3,1268569438044,263,4,1,4156357984380,0,2,259,-750149034952,7,1691425917392,267,4,1,3967257691997,0,2,259,6252134580,11,1691425917392,271,5,1,4412646597532,0,3,267,-2226944527675,263,-1281443065760,15,2114282396740,279,5] ++ [1,1368163169585,0,2,263,13940974073975,23,2114282396740,287,6,1,1624451782737,0,3,279,-1537731678912,271,16729168888770,31,2537138876088,303,6,1,6888266114687,0,2,271,-14853717102930,47,2537138876088,319,7,1,4100071299892,0,3,303,19517363703565,287,-17329336620085,63,2959995355436,335,6,1,3397945473027,0,2]) ++ ([271,6088206747030,79,2537138876088,351,7,1,609750658232,0,3,335,19517363703565,287,7102907871535,95,2959995355436,367,7,1,5873564990182,0,3,335,-17329336620085,303,7102907871535,111,2959995355436,383,8,1,3085370175387,0,4,367,22305558518360,351,-19804956137240,319,8117608996040,127,3382851834784,431,7,1,3802895939300,0,2] ++ [303,21597591227709,175,2959995355436,447,8,1,1014701124505,0,3,431,22305558518360,319,24682961403096,191,3382851834784,495,8,1,2788194814795,0,3,431,8117608996040,367,24682961403096,239,3382851834784,511,9,1,0,0,4,495,25093753333155,447,9132310120545,383,27768331578483,255,3805708314132])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511],37,511,-32221517875677,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3300916428689,0,19264611751376,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,3299353395044,0,19263048717731,[(0, 1563033645)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,3299353395044,0,24048353893680,[(0, 1563033645)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,4391677204990,0,26233001513572,[(2, -2184647619892),(1, -2184647619892)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3486890653782,0,19638123235207,[(1, -375074517476)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4579214463728,0,26795613289786,[(5, -3276971429838),(3, -562611776214)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4390114171345,0,29170995995544,[(3, 4689100935)],[11,15,31,47,63,79,95,111,127,175,191,239,255,267,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4835503076880,0,30952551617684,[(11, -1781555622140),(7, -1025154452608)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,698695838987,0,11273538790822,[(5, 8364584444385)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1791019648933,0,15642834030606,[(21, -4369295239784),(7, 11152779259180)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2047308262085,0,17011577543709,[(23, -1281443065760),(15, 13940974073975)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,7311122594035,0,49952902066059,[(15, -12378097585775)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4522927779240,0,33520908537881,[(47, 16729168888770),(31, -14853717102930)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3820801952375,0,27652539685449,[(15, 5073505622525)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1032607137580,0,10923370796679,[(79, 16729168888770),(31, 6088206747030)],[95,127,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6296421469530,0,47708858060201,[(79, -14853717102930),(47, 6088206747030)],[111,127,239,255,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3508226654735,0,28488669717228,[(111, 19517363703565),(95, -17329336620085),(63, 7102907871535)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,4225752418648,0,31440681013737,[(47, 18512221052322)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1437557603853,0,11923317310172,[(175, 19517363703565),(63, 21597591227709)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,3211051294143,0,26111266832492,[(175, 7102907871535),(111, 21597591227709)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,422856479348,0,3805708314132,[(239, 22305558518360),(191, 8117608996040),(127, 24682961403096)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3968820725642,0,26719376672889,[(3, 1268569438044)],[259,263,267,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,4156357984380,0,27469525707841,[(259, -750149034952),(7, 1691425917392)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3967257691997,0,29568507673873,[(259, 6252134580),(11, 1691425917392)],[267,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,4412646597532,0,31795452201548,[(267, -2226944527675),(263, -1281443065760),(15, 2114282396740)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,1368163169585,0,13528551633866,[(263, 13940974073975),(23, 2114282396740)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,1624451782737,0,15066283312778,[(279, -1537731678912),(271, 16729168888770),(31, 2537138876088)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6888266114687,0,53035459866614,[(271, -14853717102930),(47, 2537138876088)],[303,319,367,383,431,447,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4100071299892,0,33815271523641,[(303, 19517363703565),(287, -17329336620085),(63, 2959995355436)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3397945473027,0,27480739144808,[(271, 6088206747030),(79, 2537138876088)],[335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,609750658232,0,7963375441243,[(335, 19517363703565),(287, 7102907871535),(95, 2959995355436)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,5873564990182,0,49776714736251,[(335, -17329336620085),(303, 7102907871535),(111, 2959995355436)],[367,383,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,3085370175387,0,27768331578483,[(367, 22305558518360),(351, -19804956137240),(319, 8117608996040),(127, 3382851834784)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨33,3802895939300,0,31437868638905,[(303, 21597591227709),(175, 2959995355436)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,1014701124505,0,9132310120545,[(431, 22305558518360),(319, 24682961403096),(191, 3382851834784)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨35,2788194814795,0,25093753333155,[(431, 8117608996040),(367, 24682961403096),(239, 3382851834784)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,0,0,0,[(495, 25093753333155),(447, 9132310120545),(383, 27768331578483),(255, 3805708314132)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,267,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(36, 483, 759120718755676),(35, 87, -1637807196042361),(34, 108, -936895553365855),(33, 24, -649991131074885),(32, 216, -5794357930569574),(31, 48, -2076239671345442),(30, 65, -791484788751651),(29, 19, -544126177980627),(28, 65, -2229496893115571),(27, 19, -924571127921567),(26, 32, -651870346568166),(25, 9, -191290347317264),(24, 14, -486169464342408),(23, 4, -131676536665794),(22, 5, -168504515631110),(21, 2, -66272066047760),(20, 72, -313235253839711),(19, 15, -341923934397362),(18, 19, -261407609678175),(17, 5, -150574213256969),(16, 38, -1136674191781982),(15, 10, -442840172775158),(14, 14, -235051161435817),(13, 5, -155877302477079),(12, 14, -510786492126957),(11, 5, -243135318518579),(10, 9, -217613564125858),(9, 4, -100947831642989),(8, 1, -24230444915123),(7, 5, -181244830589704),(6, 2, -68799826721978),(5, 3, -105806429265622),(4, 1, -32595029359508),(3, 2, -68809204923848),(2, 1, -32219954842032),(1, 1, -32219954842032),(0, 1, -32221517875677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,40,[]⟩,⟨7,22,[]⟩]
def batchB003 : List Choice := [⟨11,10,[]⟩,⟨15,8,[]⟩,⟨21,53,[44]⟩]
def batchB006 : List Choice := [⟨23,27,[]⟩,⟨31,16,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,2,[]⟩,⟨239,0,[]⟩,⟨255,1,[]⟩,⟨259,8,[]⟩,⟨263,9,[]⟩,⟨267,5,[]⟩,⟨271,4,[]⟩]
def batchB022 : List Choice := [⟨279,8,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB022))⟩
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB022))
end NOTTKernel.R09301

namespace NOTTKernel.R09301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09301
