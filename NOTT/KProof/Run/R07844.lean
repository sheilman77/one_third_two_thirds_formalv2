import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049045895730,[],[[20502179426180000,7,7,8],[1136450203431400000,26,6,5000,37427],[113376552011250000000,26,8,20,177],[54495439700000000,1,0],[54495439700000000,1,1],[54495439700000000,1,2],[54495439700000000,1,3],[54495439700000000,1,4],[54495439700000000,1,5],[54495439700000000,1,6],[54495439700000000,1,7],[54495439700000000,1,8]]⟩
def wire : List Int := (([9,1,-61803412871680,21,0,0,0,7998827953111,0,0,1,1,1,7993378409141,0,1,0,5449543970,2,1,1,7993378409141,0,1,0,5449543970,3,2,1,7987928865171,0,2,2,10899087940,1,10899087940,5,2,1,7987928865171,0,1,1,10899087940,7,3,1,7982479321201] ++ [0,2,5,16348631910,3,16348631910,15,4,1,8486611446869,0,1,7,-2016528502672,23,4,1,7977029777231,0,1,7,21798175880,31,5,1,8481161902899,0,2,23,-2520660628340,15,27247719850,47,5,1,8481161902899,0,1,15,27247719850,63,6,1,8475712358929,0,2,47,32697263820]) ++ ([31,32697263820,127,7,1,2788011797802,0,1,63,39813903927889,191,7,1,5910463202704,0,1,63,17956744093575,255,8,1,222762641577,0,2,191,45501604489016,127,20521993249800,271,5,1,8263848805292,0,1,15,1113813207885,287,6,1,8258399261322,0,2,271,32697263820,31,1336575849462,303,6] ++ ([1,8258399261322,0,2,271,32697263820,47,1336575849462,319,7,1,8252949717352,0,3,303,38146807790,287,38146807790,63,1559338491039,383,8,1,2565249156225,0,2,319,45501604489016,127,1782101132616,447,8,1,5687700561127,0,2,319,20521993249800,191,1782101132616,511,9,1,0,0,3,447,51189305050143] ++ [383,23087242406025,255,2004863774193])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511],21,511,-61803412871680,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,7998827953111,0,59907293027062,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] [⟨1,7993378409141,0,59901843483092,[(0, 5449543970)],[1,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,7993378409141,0,59901843483092,[(0, 5449543970)],[2,3,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] [⟨3,7987928865171,0,59890944395152,[(2, 10899087940),(1, 10899087940)],[3,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7987928865171,0,59890944395152,[(1, 10899087940)],[5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,7982479321201,0,59874595763242,[(5, 16348631910),(3, 16348631910)],[7,15,23,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,8486611446869,0,62400705935552,[(7, -2016528502672)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,7977029777231,0,59852797587362,[(7, 21798175880)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,8481161902899,0,62373458215702,[(23, -2520660628340),(15, 27247719850)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8481161902899,0,62373458215702,[(15, 27247719850)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,8475712358929,0,62340760951882,[(47, 32697263820),(31, 32697263820)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2788011797802,0,22526857023993,[(63, 39813903927889)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨12,5910463202704,0,47506468263209,[(63, 17956744093575)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,222762641577,0,2004863774193,[(191, 45501604489016),(127, 20521993249800)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,8263848805292,0,68659690966651,[(15, 1113813207885)],[271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,8258399261322,0,68626993702831,[(271, 32697263820),(31, 1336575849462)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,8258399261322,0,68626993702831,[(271, 32697263820),(47, 1336575849462)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,8252949717352,0,68588846895041,[(303, 38146807790),(287, 38146807790),(63, 1559338491039)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2565249156225,0,23087242406025,[(319, 45501604489016),(127, 1782101132616)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,5687700561127,0,51189305050143,[(319, 20521993249800),(191, 1782101132616)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 51189305050143),(383, 23087242406025),(255, 2004863774193)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,271,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(20, 84, 438339834886044),(19, 33, -1404549112447080),(18, 33, -608324004197070),(17, 24, -1499652120327327),(16, 6, -375192462540141),(15, 9, -563991469172715),(14, 3, -188020292707941),(13, 18, -36000662458824),(12, 9, -413463740308497),(11, 9, -216749301799671),(10, 9, -575074437150672),(9, 3, -191279989172046),(8, 6, -384088723353006),(7, 3, -185246752295940),(6, 3, -191361732331596),(5, 3, -185312146823580),(4, 1, -61787064239770),(3, 2, -123574128479540),(2, 1, -61797963327710),(1, 1, -61797963327710),(0, 1, -61803412871680)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07844

namespace NOTTKernel.R07844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07844
