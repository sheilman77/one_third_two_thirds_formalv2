import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002710763819,[],[[134039682847300000,0,6,7],[232751598886600000,4,1,2],[23319615236400000,4,6,7],[18806891089240000,7,7,8],[18906859325060000,7,8,9],[2327515988866000000,27,10450],[2710763820000000,1,0],[2710763820000000,1,1],[2710763820000000,1,2],[2710763820000000,1,3],[2710763820000000,1,4],[2710763820000000,1,5],[2710763820000000,1,6],[2710763820000000,1,7],[2710763820000000,1,8],[2710763820000000,1,9]]⟩
def wire : List Int := (([10,6,-22142303928602,32,0,0,0,2499669916670,-13965095933196,0,1,1,0,2668842004278,-13965095933196,1,0,-169172087608,2,1,1,2439687433,0,1,0,2497230229237,3,2,1,171611775041,0,2,2,-338344175216,1,4994460458474,5,2,1,4826643752773,-13965095933196,1,1,-4315603496990,7,3,1,2329413523536] ++ ([0,2,5,7491690687711,3,-6473405245485,9,2,1,2668570927896,-13965095933196,1,1,542152764,11,3,1,171340698659,0,2,9,7491690687711,3,813229146,13,3,1,4826372676391,-13965095933196,2,9,-6473405245485,5,813229146,15,4,1,2329142447154,0,3,13,9988920916948,11,-8631206993980,7,1084305528,23,4] ++ [1,2346119127047,0,1,7,-66822414044,31,5,1,2815778039190,0,2,23,-2348294560715,15,-2433177960180,63,6,1,3299928920725,0,1,31,-2904905289210,87,5,1,2095675218409,0,1,23,1252219543190,95,6,1,2565334130552,0,2,87,-2817953472858,31,1502663451828,127,7,1,3049485012087,0,2])) ++ (([95,-3389056170745,63,1753107360466,191,7,1,1167742929868,0,1,63,16265698764472,255,8,1,917299021230,0,2,191,2003551269104,127,17057487926856,319,7,1,2819731032237,0,1,63,3361385219416,383,8,1,2569287123599,0,2,319,2003551269104,127,3841583107904,447,8,1,687545041380,0,2,319,18397884755329] ++ [191,3841583107904,511,9,1,437101132742,0,3,447,2253995177742,383,19189673917713,255,4321780996392,543,6,1,2378676906448,0,1,31,2622606796452,575,7,1,2862827787983,0,2,543,-3389056170745,63,3059707929194,607,7,1,2128232997810,0,2,543,1753107360466,95,3059707929194,639,8,1,2612383879345,0,3]) ++ ([607,-3873207052280,575,2003551269104,127,3496809061936,703,8,1,730641797126,0,2,575,18397884755329,191,3496809061936,767,9,1,480197888488,0,3,703,2253995177742,639,19189673917713,255,3933910194678,831,8,1,2382629899495,0,2,575,3841583107904,319,3496809061936,895,9,1,2132185990857,0,3,831,2253995177742,639,4321780996392] ++ [383,3933910194678,959,9,1,250443908638,0,3,831,20530070746186,703,4321780996392,447,3933910194678,1023,10,1,0,0,4,959,2504439086380,895,21321859908570,767,4801978884880,511,4371011327420])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023],32,1023,-22142303928602,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2499669916670,-13965095933196,14736040193231,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (HAppend.hAppend [⟨1,2668842004278,-13965095933196,17571614597684,[(0, -169172087608)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] [⟨2,2439687433,0,12238809963994,[(0, 2497230229237)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,171611775041,0,12577154139210,[(2, -338344175216),(1, 4994460458474)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4826643752773,-13965095933196,28220358423922,[(1, -4315603496990)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2329413523536,0,20728667736211,[(5, 7491690687711),(3, -6473405245485)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2668570927896,-13965095933196,20068031597775,[(1, 542152764)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,171340698659,0,12576340910064,[(9, 7491690687711),(3, 813229146)],[11,15,31,63,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4826372676391,-13965095933196,31196468820992,[(9, -6473405245485),(5, 813229146)],[13,15,31,63,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2329142447154,0,21207547904044,[(13, 9988920916948),(11, -8631206993980),(7, 1084305528)],[15,31,63,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2346119127047,0,20795490150255,[(7, -66822414044)],[23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2815778039190,0,23640725864224,[(23, -2348294560715),(15, -2433177960180)],[31,63,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3299928920725,0,26545631153434,[(31, -2904905289210)],[63,127,191,255,319,383,447,511,575,639,703,767,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2095675218409,0,19543270607065,[(23, 1252219543190)],[87,95,127,255,383,511,607,639,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2565334130552,0,22361224079923,[(87, -2817953472858),(31, 1502663451828)],[95,127,255,383,511,607,639,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3049485012087,0,25750280250668,[(95, -3389056170745),(63, 1753107360466)],[127,255,383,511,639,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1167742929868,0,10279932388962,[(63, 16265698764472)],[191,255,447,511,703,767,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,917299021230,0,8692792323812,[(191, 2003551269104),(127, 17057487926856)],[255,511,767,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2819731032237,0,24836234036387,[(63, 3361385219416)],[319,383,447,511,831,895,959,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,2569287123599,0,23560685245133,[(319, 2003551269104),(127, 3841583107904)],[383,511,895,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,687545041380,0,6438349281058,[(319, 18397884755329),(191, 3841583107904)],[447,511,959,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨21,437101132742,0,4371011327420,[(447, 2253995177742),(383, 19189673917713),(255, 4321780996392)],[511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2378676906448,0,21835048667356,[(31, 2622606796452)],[543,575,607,639,703,767,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,2862827787983,0,25224104838101,[(543, -3389056170745),(63, 3059707929194)],[575,639,703,767,831,895,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2128232997810,0,20118445750313,[(543, 1753107360466),(95, 3059707929194)],[607,639,767,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2612383879345,0,23991652802593,[(607, -3873207052280),(575, 2003551269104),(127, 3496809061936)],[639,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,730641797126,0,6826220082772,[(575, 18397884755329),(191, 3496809061936)],[703,767,959,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,480197888488,0,4801978884880,[(703, 2253995177742),(639, 19189673917713),(255, 3933910194678)],[767,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,2382629899495,0,23034509832566,[(575, 3841583107904),(319, 3496809061936)],[831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,2132185990857,0,21321859908570,[(831, 2253995177742),(639, 4321780996392),(383, 3933910194678)],[895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,250443908638,0,2504439086380,[(831, 20530070746186),(703, 4321780996392),(447, 3933910194678)],[959,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(959, 2504439086380),(895, 21321859908570),(767, 4801978884880),(511, 4371011327420)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,543,575,607,639,703,767,831,895,959]⟩
def initial : Sparse.Cells := [(31, 464, 140437594574372),(30, 88, -223324617617023),(29, 141, -2750040316639046),(28, 33, -715478772422371),(27, 141, -745020871595552),(26, 33, -253292687183405),(25, 72, -1730213071671963),(24, 25, -524616680829938),(23, 22, -564562557832347),(22, 11, -250068547116502),(21, 94, -455903573829377),(20, 22, -161210289799237),(19, 36, -831519312158830),(18, 11, -273895942645208),(17, 36, -359174242689414),(16, 11, -131948493649592),(15, 25, -675702011171366),(14, 14, -336668225687278),(13, 3, -65826441361338),(12, 11, -310871180058784),(11, 11, -278917221877474),(10, 3, -69583099990908),(9, 8, -182823814522981),(8, 2, -83340797259377),(7, 3, -52118050149760),(6, 1, -36276029796642),(5, 3, -69382632748776),(4, 1, -40592175446396),(3, 2, -37300433432317),(2, 1, -19645073699365),(1, 1, -36276571949406),(0, 1, -36107399861798)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,25,[]⟩,⟨3,12,[]⟩,⟨5,7,[]⟩,⟨7,3,[]⟩,⟨9,12,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,7,[]⟩,⟨255,3,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def batchB018 : List Choice := [⟨447,2,[]⟩,⟨511,1,[]⟩,⟨543,0,[]⟩,⟨575,0,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨703,1,[]⟩,⟨767,1,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R06526

namespace NOTTKernel.R06526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06526
