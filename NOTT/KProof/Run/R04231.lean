import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048972965872,[],[[12951775787200000,4,3,4],[35319875623080000,7,4,5],[329016074737600000,4,5,6],[16739938030130000000,1,7],[1380461750165000000000,5,6,7],[61216207340000000,1,0],[61216207340000000,1,1],[61216207340000000,1,2],[61216207340000000,1,3],[61216207340000000,1,4],[61216207340000000,1,5],[61216207340000000,1,6]]⟩
def wire : List Int := (([8,2,-13391670589117,30,0,0,0,1716845148146,0,0,1,1,0,1720152420186,0,1,0,-3307272040,2,1,1,1710723527412,0,1,0,6121620734,3,2,1,2831430010473,0,2,2,-2241412966122,1,-2222555180574,5,2,1,3334016252026,0,1,1,-3227727663680,7,3,1,4454722735087] ++ ([0,2,5,-3362119449183,3,-4869878173842,9,2,1,1575084148807,0,1,1,290136542758,11,3,1,2686361739094,0,2,9,-3333832770861,3,435204814137,13,3,1,3188947980647,0,2,9,-4841591495520,5,435204814137,15,4,1,4309654463708,0,3,13,-4482825932244,11,-6493170898456,7,580273085516,23,4] ++ [1,158826908533,0,1,7,17183583306216,31,5,1,13758637154,0,2,23,725341356895,15,21479479132770,35,3,1,2827611502263,0,1,3,11455524630,39,4,1,4450904226877,0,2,35,-6493170898456,7,15274032840,43,4,1,2682543230884,0,2,35,580273085516,11,15274032840,47,5,1,4305835955498])) ++ (([0,3,43,-8116463623070,39,725341356895,15,19092541050,55,5,1,155008400323,0,2,39,21479479132770,23,19092541050,63,6,1,9940128944,0,3,55,870409628274,47,25775374959324,31,22911049260,69,3,1,3617608175930,0,1,5,-850775771712,71,4,1,4738314658991,0,2,69,-4482825932244,7,-1134367695616] ++ [77,4,1,3472539904551,0,2,69,580273085516,13,-1134367695616,79,5,1,4593246387612,0,3,77,-5603532415305,71,725341356895,15,-1417959619520,87,5,1,442418832437,0,2,71,21479479132770,23,-1417959619520,95,6,1,297350561058,0,3,87,870409628274,79,25775374959324,31,-1701551543424,103,5,1,4734496150781]) ++ ([0,2,71,19092541050,39,-1417959619520,111,6,1,4589427879402,0,3,103,870409628274,79,22911049260,47,-1701551543424,119,6,1,438600324227,0,3,103,25775374959324,87,22911049260,55,-1701551543424,127,7,1,293532052848,0,4,119,1015477899653,111,30071270785878,95,26729557470,63,-1985143467328,247,7,1,145068271379] ++ [0,1,119,2054724369936,255,8,1,0,0,2,247,1160546171032,127,2348256422784])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255],30,255,-13391670589117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1716845148146,0,11189779148597,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1720152420186,0,11202515313411,[(0, -3307272040)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1710723527412,0,11183657527863,[(0, 6121620734)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2831430010473,0,13425070493985,[(2, -2241412966122),(1, -2222555180574)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3334016252026,0,14932829218644,[(1, -3227727663680)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4454722735087,0,18294948667827,[(5, -3362119449183),(3, -4869878173842)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1575084148807,0,12038499468169,[(1, 290136542758)],[9,11,13,15,31,43,47,63,77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2686361739094,0,15372332239030,[(9, -3333832770861),(3, 435204814137)],[11,15,31,43,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3188947980647,0,17382677205242,[(9, -4841591495520),(5, 435204814137)],[13,15,31,47,63,77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4309654463708,0,21865503137486,[(13, -4482825932244),(11, -6493170898456),(7, 580273085516)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,158826908533,0,1111365361611,[(7, 17183583306216)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,13758637154,0,386024004716,[(23, 725341356895),(15, 21479479132770)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2827611502263,0,16219830818044,[(3, 11455524630)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4450904226877,0,22713001716500,[(35, -6493170898456),(7, 15274032840)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2682543230884,0,18022024291710,[(35, 580273085516),(11, 15274032840)],[43,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4305835955498,0,26138487914780,[(43, -8116463623070),(39, 725341356895),(15, 19092541050)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,155008400323,0,1233522583730,[(39, 21479479132770),(23, 19092541050)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9940128944,0,363112955456,[(55, 870409628274),(47, 25775374959324),(31, 22911049260)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3617608175930,0,20234834790754,[(5, -850775771712)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4738314658991,0,24717660722998,[(69, -4482825932244),(7, -1134367695616)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3472539904551,0,22546828524273,[(69, 580273085516),(13, -1134367695616)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4593246387612,0,28150360939578,[(77, -5603532415305),(71, 725341356895),(15, -1417959619520)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,442418832437,0,3238181590228,[(71, 21479479132770),(23, -1417959619520)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,297350561058,0,2374985980254,[(87, 870409628274),(79, 25775374959324),(31, -1701551543424)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4734496150781,0,28990645500292,[(71, 19092541050),(39, -1417959619520)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4589427879402,0,32419527208662,[(103, 870409628274),(79, 22911049260),(47, -1701551543424)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,438600324227,0,3215270540968,[(103, 25775374959324),(87, 22911049260),(55, -1701551543424)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,293532052848,0,2348256422784,[(119, 1015477899653),(111, 30071270785878),(95, 26729557470),(63, -1985143467328)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨28,145068271379,0,1160546171032,[(119, 2054724369936)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 1160546171032),(127, 2348256422784)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(29, 160, 762342221345266),(28, 24, 48189021703566),(27, 136, 366937218038308),(26, 24, -1124363174898),(25, 42, -941803197520122),(24, 9, -198473094470289),(23, 33, 22399678602176),(22, 7, -14082775320353),(21, 15, -333497387078049),(20, 3, -53295877126884),(19, 4, -86328486613581),(18, 1, -17473481296549),(17, 37, 72668490427230),(16, 8, -7094833015600),(15, 18, -387382140583518),(14, 5, -76827975094646),(13, 5, -105131179923308),(12, 2, -31221583926976),(11, 11, -4026583809536),(10, 3, -9418326379292),(9, 8, -168620114563089),(8, 2, -34133933524619),(7, 3, -46812759437222),(6, 1, -13104841318399),(5, 3, -60969076297940),(4, 1, -16622705524837),(3, 2, -31244494976236),(2, 1, -13385548968383),(1, 1, -13394977861157),(0, 1, -13391670589117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04231

namespace NOTTKernel.R04231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04231
