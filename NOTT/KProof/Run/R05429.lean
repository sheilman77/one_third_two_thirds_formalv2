import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,767],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018454691409,[],[[15922501973770000,7,4,5],[97101402881300000,4,7,8],[37183678869050000,7,8,9],[25649419254090000000,1,10],[1155103660715000000000,5,9,10],[16776992190000000,1,0],[16776992190000000,1,1],[16776992190000000,1,2],[16776992190000000,1,3],[16776992190000000,1,4],[16776992190000000,1,5],[16776992190000000,1,6],[16776992190000000,1,7],[16776992190000000,1,8],[16776992190000000,1,9]]⟩
def wire : List Int := (([11,2,-29670912603914,34,0,0,0,2581718917595,0,0,1,1,0,2580041218376,0,1,0,1677699219,2,1,1,2580041218376,0,1,0,1677699219,3,2,1,2974117305716,0,2,2,-788152174680,1,-788152174680,5,2,1,2578363519157,0,1,1,3355398438,7,3,1,2972439606497] ++ ([0,2,5,-1182228262020,3,5033097657,9,2,1,2578363519157,0,1,1,3355398438,11,3,1,2972439606497,0,2,9,-1182228262020,3,5033097657,13,3,1,2576685819938,0,2,9,5033097657,5,5033097657,15,4,1,2970761907278,0,3,13,-1576304349360,11,6710796876,7,6710796876,23,4] ++ [1,982757923343,0,1,7,7958726732616,31,5,1,1051770045422,0,2,23,-345060610395,15,9594959309280,35,3,1,4564689803874,0,1,3,-4771717494474,39,4,1,4563012104655,0,2,35,6710796876,7,-6362289992632,43,4,1,4563012104655,0,2,35,6710796876,11,-6362289992632,47,5,1,4561334405436])) ++ (([0,3,43,8388496095,39,8388496095,15,-7952862490790,55,5,1,2573330421501,0,2,39,9948408415770,23,-7952862490790,63,6,1,2642342543580,0,3,55,-414072732474,47,11513951171136,31,-9543434988948,95,6,1,3129396345209,0,1,31,-12465757798722,127,7,1,4790658664665,0,2,95,-11628836236192,63,-15038212847595] ++ [159,6,1,8388496093,0,1,31,6260289295974,191,7,1,1598960994251,0,2,159,-11134007487106,63,7303670845303,223,7,1,2086014795880,0,2,159,-14543384098509,95,7303670845303,255,8,1,3747277115336,0,3,223,-13290098555648,191,-17186528968680,127,8347052394632,383,8,1,1046736947767,0,1,127,29951373735184]) ++ ([511,9,1,3355398438,0,2,383,9390433943961,255,33695295452082,607,7,1,4535879211465,0,1,95,-9845380063792,639,8,1,6197141530921,0,2,607,-13290098555648,127,-11251862930048,735,8,1,3492497662136,0,2,607,8347052394632,223,-11251862930048,767,9,1,5153759981592,0,3,735,-14951360875104,639,9390433943961] ++ [255,-12658345796304,895,9,1,2453219814023,0,2,639,33695295452082,383,-12658345796304,1023,10,1,1409838264694,0,3,895,10433815493290,767,37439217168980,511,-14064828662560,1791,10,1,3743921716898,0,1,767,14098382646940,2047,11,1,0,0,2,1791,41183138885878,1023,15508220911634])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047],34,2047,-29670912603914,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2581718917595,0,19514911499202,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩] [⟨1,2580041218376,0,19513233799983,[(0, 1677699219)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend [⟨2,2580041218376,0,19908987586542,[(0, 1677699219)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩] [⟨3,2974117305716,0,20697139761222,[(2, -788152174680),(1, -788152174680)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2578363519157,0,19509878401545,[(1, 3355398438)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2972439606497,0,20692106663565,[(5, -1182228262020),(3, 5033097657)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2578363519157,0,21102128598921,[(1, 3355398438)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2972439606497,0,22680110647500,[(9, -1182228262020),(3, 5033097657)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2576685819938,0,21097095501264,[(9, 5033097657),(5, 5033097657)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2970761907278,0,22673399850624,[(13, -1576304349360),(11, 6710796876),(7, 6710796876)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,982757923343,0,12733379930949,[(7, 7958726732616)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1051770045422,0,13078440541344,[(23, -345060610395),(15, 9594959309280)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4564689803874,0,34796876057951,[(3, -4771717494474)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4563012104655,0,34790165261075,[(35, 6710796876),(7, -6362289992632)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4563012104655,0,36778169245010,[(35, 6710796876),(11, -6362289992632)],[43,47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4561334405436,0,36769780748915,[(43, 8388496095),(39, 8388496095),(15, -7952862490790)],[47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2573330421501,0,24841756845305,[(39, 9948408415770),(23, -7952862490790)],[55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2642342543580,0,25255829577779,[(55, -414072732474),(47, 11513951171136),(31, -9543434988948)],[63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,3129396345209,0,29152259990811,[(31, -12465757798722)],[95,127,223,255,383,511,607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4790658664665,0,40785199928219,[(95, -11628836236192),(63, -15038212847595)],[127,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,8388496093,0,6818151245370,[(31, 6260289295974)],[159,191,223,255,511,735,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1598960994251,0,17952158732476,[(159, -11134007487106),(63, 7303670845303)],[191,255,511,767,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2086014795880,0,21848589145508,[(159, -14543384098509),(95, 7303670845303)],[223,255,511,735,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,3747277115336,0,35138687701156,[(223, -13290098555648),(191, -17186528968680),(127, 8347052394632)],[255,511,767,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,1046736947767,0,10833826193035,[(127, 29951373735184)],[383,511,895,1023,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,3355398438,0,1443392249074,[(383, 9390433943961),(255, 33695295452082)],[511,1023,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,4535879211465,0,46343129600142,[(95, -9845380063792)],[607,639,735,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6197141530921,0,59637331857006,[(607, -13290098555648),(127, -11251862930048)],[639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,3492497662136,0,37996077205510,[(607, 8347052394632),(223, -11251862930048)],[735,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5153759981592,0,52947438080614,[(735, -14951360875104),(639, 9390433943961),(255, -12658345796304)],[767,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨30,2453219814023,0,25942036404924,[(639, 33695295452082),(383, -12658345796304)],[895,1023,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,1409838264694,0,15508220911634,[(895, 10433815493290),(767, 37439217168980),(511, -14064828662560)],[1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 767 (default : Site)) [⟨32,3743921716898,0,41183138885878,[(767, 14098382646940)],[1791,2047]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨33,0,0,0,[(1791, 41183138885878),(1023, 15508220911634)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1791]⟩
def initial : Sparse.Cells := [(33, 693, 1581849321364775),(32, 210, -7490182962551622),(31, 483, -7066897582437205),(30, 107, -2539712182516210),(29, 210, -10450843318409022),(28, 33, -1263318357189952),(27, 59, -3263797393793137),(26, 11, -483514327576554),(25, 166, -720234386794843),(24, 48, -656336622173319),(23, 118, -4490683457277328),(22, 22, -624080621493294),(21, 48, -1055923230543323),(20, 11, -169228628833186),(19, 48, -2094002561462151),(18, 11, -375215146874842),(17, 37, -1034456340628182),(16, 8, -223277654190940),(15, 18, -672047629690570),(14, 5, -181284473263555),(13, 5, -181284473263555),(12, 2, -70458209147698),(11, 11, -238091811088900),(10, 3, -67876635533865),(9, 8, -245939668198090),(8, 2, -59321692817200),(7, 3, -91752815731713),(6, 1, -29665879506257),(5, 3, -91752815731713),(4, 1, -29665879506257),(3, 2, -60914774158750),(2, 1, -29669234904695),(1, 1, -29669234904695),(0, 1, -29670912603914)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,70,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,46,[]⟩]
def batchB004 : List Choice := [⟨9,49,[]⟩,⟨11,31,[]⟩]
def batchB006 : List Choice := [⟨13,30,[]⟩,⟨15,23,[]⟩,⟨23,33,[]⟩]
def batchB009 : List Choice := [⟨31,18,[]⟩,⟨35,0,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,7,[]⟩,⟨63,6,[]⟩,⟨95,6,[]⟩,⟨127,4,[]⟩,⟨159,7,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1791,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB009)))⟩
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB009)))
end NOTTKernel.R05429

namespace NOTTKernel.R05429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,767],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05429
