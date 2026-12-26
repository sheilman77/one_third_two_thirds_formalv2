import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,139],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019349748351,[],[[150111272176400000,4,5,6],[367632341333200000,4,6,7],[708225111226000000000,5,3,7],[29702482741450000000,1,8],[1146240451572000000000,5,7,8],[21499720390000000,1,0],[21499720390000000,1,1],[21499720390000000,1,2],[21499720390000000,1,3],[21499720390000000,1,4],[21499720390000000,1,5],[21499720390000000,1,6],[21499720390000000,1,7]]⟩
def wire : List Int := (([9,5,-28859057906412,34,0,0,0,2987448050454,0,0,1,1,0,3693523189641,0,1,0,-706075139187,2,1,0,2985298078415,0,1,0,2149972039,3,2,0,3691373217602,0,2,2,-1412150278374,1,4299944078,5,2,1,3691373217602,0,1,1,4299944078,7,3,1,3798504251708] ++ ([0,2,5,-321393102318,3,-321393102318,9,2,1,2274922995150,0,1,1,2837200388982,11,3,1,3686649819174,0,2,9,-4235180472072,3,14170195284,13,3,1,2272773023111,0,2,9,6449916117,5,4255800583473,15,4,1,3793780853280,0,3,13,-6084031320676,11,-428524136424,7,18893593712,23,4] ++ [1,4173271630304,0,1,7,-1499069514384,31,5,1,4168548231876,0,2,23,23616992140,15,-1873836892980,39,4,1,2185960551761,0,1,7,6450174799788,47,5,1,2181237153333,0,2,39,23616992140,15,8062718499735,55,5,1,2560727930357,0,2,39,-1873836892980,23,8062718499735,63,6,1,2556004531929])) ++ (([0,3,55,28340390568,47,-2248604271576,31,9675262199682,87,5,1,1618993616063,0,1,23,12771390071205,95,6,1,1614270217635,0,2,87,28340390568,31,15325668085446,119,6,1,6449916116,0,2,87,9675262199682,55,15325668085446,127,7,1,1726517688,0,3,119,33063788996,95,11287805899629,63,17879946099687] ++ [139,4,1,5508931124059,0,1,11,-7289125219540,143,5,1,5616062158165,0,2,139,-535655170530,15,-9111406524425,159,6,1,5990829536761,0,2,143,-2248604271576,31,-10933687829310,175,6,1,4003518458218,0,2,143,9675262199682,47,-10933687829310,191,7,1,4378285836814,0,3,175,-2623371650172,159,11287805899629]) ++ ([63,-12755969134195,223,7,1,3436551522520,0,2,159,17879946099687,95,-12755969134195,255,8,1,1824007822573,0,3,223,12900349599576,191,20434224113928,127,-14578250439080,395,5,1,3684923301486,0,1,139,9120039112865,399,6,1,3792054335592,0,2,395,-642786204636,143,10944046935438,415,7,1,4166821714188,0,2] ++ [399,-2623371650172,159,12768054758011,431,7,1,2179510635645,0,2,399,11287805899629,175,12768054758011,447,8,1,2554278014241,0,3,431,-2998139028768,415,12900349599576,191,14592062580584,479,8,1,1612543699947,0,2,415,20434224113928,223,14592062580584,511,9,1,0,0,3,479,14512893299523,447,22988502128169,255,16416070403157])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511],34,511,-28859057906412,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2987448050454,0,20041496336674,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨1,3693523189641,0,21455796587087,[(0, -706075139187)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,2985298078415,0,20039346364635,[(0, 2149972039)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨3,3691373217602,0,21451496643009,[(2, -1412150278374),(1, 4299944078)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3691373217602,0,21451496643009,[(1, 4299944078)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3798504251708,0,21772889745327,[(5, -321393102318),(3, -321393102318)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2274922995150,0,19454298887364,[(1, 2837200388982)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3686649819174,0,25103356155499,[(9, -4235180472072),(3, 14170195284)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2272773023111,0,19447848971247,[(9, 6449916117),(5, 4255800583473)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3793780853280,0,25531880291923,[(13, -6084031320676),(11, -428524136424),(7, 18893593712)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4173271630304,0,24317536023960,[(7, -1499069514384)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4168548231876,0,28451293949152,[(23, 23616992140),(15, -1873836892980)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2185960551761,0,15322714945539,[(7, 6450174799788)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2181237153333,0,17469161792188,[(39, 23616992140),(15, 8062718499735)],[47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2560727930357,0,17196551838519,[(39, -1873836892980),(23, 8062718499735)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2556004531929,0,19717766063764,[(55, 28340390568),(47, -2248604271576),(31, 9675262199682)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,1618993616063,0,11546145952755,[(23, 12771390071205)],[87,95,119,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1614270217635,0,13125625863706,[(87, 28340390568),(31, 15325668085446)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,6449916116,0,1870883753073,[(87, 9675262199682),(55, 15325668085446)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1726517688,0,1837819964077,[(119, 33063788996),(95, 11287805899629),(63, 17879946099687)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,5508931124059,0,39755421907259,[(11, -7289125219540)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5616062158165,0,42222215934468,[(139, -535655170530),(15, -9111406524425)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5990829536761,0,46984901979794,[(143, -2248604271576),(31, -10933687829310)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4003518458218,0,32758417857412,[(143, 9675262199682),(47, -10933687829310)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4378285836814,0,36850294517085,[(175, -2623371650172),(159, 11287805899629),(63, -12755969134195)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3436551522520,0,29104955880107,[(159, 17879946099687),(95, -12755969134195)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1824007822573,0,16416070403157,[(223, 12900349599576),(191, 20434224113928),(127, -14578250439080)],[255,511]⟩]) (HAppend.hAppend (List.replicate 139 (default : Site)) [⟨27,3684923301486,0,30635382794394,[(139, 9120039112865)],[395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3792054335592,0,31278168999030,[(395, -642786204636),(143, 10944046935438)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4166821714188,0,34947117413451,[(399, -2623371650172),(159, 12768054758011)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2179510635645,0,19990363099401,[(399, 11287805899629),(175, 12768054758011)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2554278014241,0,22988502128169,[(431, -2998139028768),(415, 12900349599576),(191, 14592062580584)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,1612543699947,0,14512893299523,[(415, 20434224113928),(223, 14592062580584)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 14512893299523),(447, 22988502128169),(255, 16416070403157)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 375, 755896943755797),(32, 72, -794770059338966),(31, 144, -2823008096247331),(30, 36, -662053366445945),(29, 36, -1091312559411233),(28, 14, -400489059417671),(27, 3, -85271922372414),(26, 159, -2591752718781861),(25, 36, -964403820930165),(24, 72, -2476750256741289),(23, 22, -700490794299322),(22, 22, -934993501567396),(21, 11, -433673294721167),(20, 3, -112632039711009),(19, 51, -342784590504879),(18, 9, -82847993709567),(17, 14, -244185565677153),(16, 3, -56537942052280),(15, 28, -674716378605165),(14, 6, -147289846769009),(13, 11, -252974817652247),(12, 3, -71004379323379),(11, 11, -356314993736483),(10, 3, -94852112265895),(9, 8, -246543037303168),(8, 2, -52026515258548),(7, 3, -90764664052389),(6, 1, -26727932656617),(5, 3, -90354903722743),(4, 1, -29560833101521),(3, 2, -59829891314268),(2, 1, -28856907934373),(1, 1, -29565133045599),(0, 1, -28859057906412)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,59,[]⟩]
def batchB001 : List Choice := [⟨7,48,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,28,[]⟩,⟨31,4,[]⟩,⟨39,25,[]⟩,⟨47,6,[]⟩,⟨55,12,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,5,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB006 batchB012))⟩
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB006 passB012))
end NOTTKernel.R01687

namespace NOTTKernel.R01687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,139],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01687
