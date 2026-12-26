import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033350166549,[],[[23706381348010000,7,6,7],[33302067505930000,7,7,8],[315255233353500000,6,8],[1146602781071000,13,5,7,8],[37055740610000000,1,0],[37055740610000000,1,1],[37055740610000000,1,2],[37055740610000000,1,3],[37055740610000000,1,4],[37055740610000000,1,5],[37055740610000000,1,6],[37055740610000000,1,7],[37055740610000000,1,8]]⟩
def wire : List Int := (([9,3,-29087997640690,30,0,0,0,3185902500081,0,0,1,1,1,4303107180899,0,1,0,-1117204680818,2,1,1,3182196926020,0,1,0,3705574061,3,2,1,4299401606838,0,2,2,-2234409361636,1,7411148122,5,2,1,4299401606838,0,1,1,7411148122,7,3,1,4295696032777] ++ ([0,2,5,11116722183,3,11116722183,15,4,1,4291990458716,0,1,7,14822296244,31,5,1,4877506993060,0,1,15,-2927582671720,47,5,1,3141682103584,0,1,15,5751541775660,63,6,1,3727198637928,0,2,47,-3513099206064,31,6901850130792,95,6,1,1913941175794,0,1,31,17781394903596] ++ [127,7,1,763632820662,0,2,95,8052158485924,63,20744960720862,159,6,1,4233112696419,0,1,31,3866365779846,191,7,1,3082804341287,0,2,159,8052158485924,63,4510760076487,223,7,1,1269546879153,0,2,159,20744960720862,95,4510760076487,255,8,1,119238524021,0,3,223,9202466841056,191,23708526538128])) ++ (([127,5155154373128,257,2,1,4183868656878,0,1,1,238477048042,259,3,1,4180163082817,0,2,257,11116722183,3,357715572063,261,3,1,4180163082817,0,2,257,11116722183,5,357715572063,263,4,1,4176457508756,0,3,261,14822296244,259,14822296244,7,476954096084,271,5,1,4172751934695,0,2] ++ [263,18527870305,15,596192620105,287,6,1,4758268469039,0,2,271,-3513099206064,31,715431144126,303,6,1,3022443579563,0,2,271,6901850130792,47,715431144126,319,7,1,3607960113907,0,3,303,-4098615740408,287,8052158485924,63,834669668147,351,7,1,1794702651773,0,2,287,20744960720862,95,834669668147,383,8]) ++ ([1,644394296641,0,3,351,9202466841056,319,23708526538128,127,953908192168,415,7,1,4113874172398,0,2,287,4510760076487,159,834669668147,447,8,1,2963565817266,0,3,415,9202466841056,319,5155154373128,191,953908192168,479,8,1,1150308355132,0,3,415,23708526538128,351,5155154373128,223,953908192168,511,9,1,0] ++ [0,4,479,10352775196188,447,26672092355394,383,5799548669769,255,1073146716189])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,257,259,261,263,271,287,303,319,351,383,415,447,479,511],30,511,-29087997640690,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3185902500081,0,26929507037969,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,257,259,261,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,4303107180899,0,29167621973666,[(0, -1117204680818)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,257,259,261,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3182196926020,0,26925801463908,[(0, 3705574061)],[2,3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4299401606838,0,29160210825544,[(2, -2234409361636),(1, 7411148122)],[3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4299401606838,0,29160210825544,[(1, 7411148122)],[5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4295696032777,0,29149094103361,[(5, 11116722183),(3, 11116722183)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4291990458716,0,29134271807117,[(7, 14822296244)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4877506993060,0,32061854478837,[(15, -2927582671720)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3141682103584,0,23460162604115,[(15, 5751541775660)],[47,63,127,191,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3727198637928,0,26973261810179,[(47, -3513099206064),(31, 6901850130792)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1913941175794,0,14280459575241,[(31, 17781394903596)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,763632820662,0,6228301089317,[(95, 8052158485924),(63, 20744960720862)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4233112696419,0,31020574278107,[(31, 3866365779846)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3082804341287,0,24781673254317,[(159, 8052158485924),(63, 4510760076487)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1269546879153,0,10275613557245,[(159, 20744960720862),(95, 4510760076487)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,119238524021,0,1073146716189,[(223, 9202466841056),(191, 23708526538128),(127, 5155154373128)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4183868656878,0,32278343914355,[(1, 238477048042)],[257,259,261,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4180163082817,0,32267227192172,[(257, 11116722183),(3, 357715572063)],[259,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,4180163082817,0,32267227192172,[(257, 11116722183),(5, 357715572063)],[261,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4176457508756,0,32252404895928,[(261, 14822296244),(259, 14822296244),(7, 476954096084)],[263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4172751934695,0,32233877025623,[(263, 18527870305),(15, 596192620105)],[271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4758268469039,0,35746976231687,[(271, -3513099206064),(31, 715431144126)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3022443579563,0,25409459467489,[(271, 6901850130792),(47, 715431144126)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3607960113907,0,29508075207897,[(303, -4098615740408),(287, 8052158485924),(63, 834669668147)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1794702651773,0,15002015510825,[(287, 20744960720862),(95, 834669668147)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,644394296641,0,5799548669769,[(351, 9202466841056),(319, 23708526538128),(127, 953908192168)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4113874172398,0,34061301734316,[(287, 4510760076487),(159, 834669668147)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,2963565817266,0,26672092355394,[(415, 9202466841056),(319, 5155154373128),(191, 953908192168)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1150308355132,0,10352775196188,[(415, 23708526538128),(351, 5155154373128),(223, 953908192168)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 10352775196188),(447, 26672092355394),(383, 5799548669769),(255, 1073146716189)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,257,259,261,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 184, 639362630618230),(28, 40, -275718983564183),(27, 60, -1250807341698360),(26, 17, -490510459786792),(25, 60, -211818500458360),(24, 17, -221486563394292),(23, 34, -898365355793192),(22, 14, -326743176419117),(21, 14, -467344992466673),(20, 11, -330427979897431),(19, 8, -240728314000430),(18, 2, -59795684152606),(17, 3, -90756670008808),(16, 1, -29966725273466),(15, 24, -10457534206703),(14, 6, -60127985027459),(13, 9, -202233884832192),(12, 3, -88820117395378),(11, 9, -63083593594692),(10, 3, -47075030024128),(9, 6, -164634803353508),(8, 3, -74381841392776),(7, 3, -100419214734916),(6, 3, -91636466719756),(5, 3, -91680933608488),(4, 1, -30197791173386),(3, 2, -61516492601651),(2, 1, -29084292066629),(1, 1, -30205202321508),(0, 1, -29087997640690)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07924

namespace NOTTKernel.R07924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07924
