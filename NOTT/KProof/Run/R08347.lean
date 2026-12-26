import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010374776200,[],[[320619679100600000,0,3,4],[252741591731800000,4,3,4],[96236822214000000,4,5,6],[776603152218000000000,5,4,6],[25287127643430000000,1,7],[12968470250000000,1,0],[12968470250000000,1,1],[12968470250000000,1,2],[12968470250000000,1,3],[12968470250000000,1,4],[12968470250000000,1,5],[12968470250000000,1,6]]⟩
def wire : List Int := (([8,7,-23430140001963,25,0,0,0,2537790693514,0,0,1,1,0,2536493846489,0,1,0,1296847025,2,1,0,2536493846489,0,1,0,1296847025,3,2,1,2719192878245,0,2,2,-365398063512,1,-365398063512,5,2,1,3565856437035,0,1,1,-2058725181092,7,3,1,3748555468791] ++ ([0,2,5,-548097095268,3,-3088087771638,11,3,1,6484235122,0,1,3,8138125929369,15,4,1,1035846825668,0,2,11,-4117450362184,7,10850834572492,21,3,1,4354773324112,0,1,5,839446129775,23,4,1,4607532762440,0,2,21,-1011037753312,7,-229712383590,31,5,1,1894824119317,0,2] ++ [23,13563543215615,15,-4294886468245,37,3,1,2532130961299,0,1,5,3101176427208,39,4,1,2714829993055,0,2,37,-730796127024,7,4134901902944,47,5,1,2121349932,0,2,39,13563543215615,15,5168627378680,53,4,1,3321047848376,0,2,37,50529242698,21,4134901902944,55,5,1,3573807286704,0,3])) ++ ([53,-1263797191640,39,-1088689677239,23,5168627378680,63,6,1,861098643581,0,3,55,16276251858738,47,-5153863761894,31,6202352854416,87,5,1,6275146883202,0,1,23,-8338070603810,95,6,1,3562438240079,0,2,87,16276251858738,31,-10005684724572,119,6,1,5241421407466,0,2,87,6202352854416,55,-10005684724572,127,7] ++ ([1,2528712764343,0,3,119,18988960501861,95,7236078330152,63,-11673298845334,215,6,1,3746434118859,0,1,87,15172276586058,223,7,1,1033725475736,0,2,215,18988960501861,95,17700989350401,247,7,1,2712708643123,0,2,215,7236078330152,119,17700989350401,255,8,1,0,0,3,247,21701669144984,223,8269803805888] ++ [127,20229702114744])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,215,223,247,255],25,255,-23430140001963,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2537790693514,0,12227741236894,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,215,223,247,255]⟩] [⟨1,2536493846489,0,12226444389869,[(0, 1296847025)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,2536493846489,0,12226444389869,[(0, 1296847025)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨3,2719192878245,0,12591842453381,[(2, -365398063512),(1, -365398063512)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3565856437035,0,18873904363420,[(1, -2058725181092)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3748555468791,0,19422001458688,[(5, -548097095268),(3, -3088087771638)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6484235122,0,4453716524012,[(3, 8138125929369)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1035846825668,0,8571166886196,[(11, -4117450362184),(7, 10850834572492)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4354773324112,0,27311261586129,[(5, 839446129775)],[21,23,31,53,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4607532762440,0,28322299339441,[(21, -1011037753312),(7, -229712383590)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1894824119317,0,14758756123826,[(23, 13563543215615),(15, -4294886468245)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2532130961299,0,16235286596107,[(5, 3101176427208)],[37,39,47,53,55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,2714829993055,0,16966082723131,[(37, -730796127024),(7, 4134901902944)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2121349932,0,3402539507516,[(39, 13563543215615),(15, 5168627378680)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,3321047848376,0,23568857936508,[(37, 50529242698),(21, 4134901902944)],[53,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3573807286704,0,24832655128148,[(53, -1263797191640),(39, -1088689677239),(23, 5168627378680)],[55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,861098643581,0,8556403269410,[(55, 16276251858738),(47, -5153863761894),(31, 6202352854416)],[63,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨17,6275146883202,0,42247045015027,[(23, -8338070603810)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3562438240079,0,25970793156289,[(87, 16276251858738),(31, -10005684724572)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,5241421407466,0,39218662616605,[(87, 6202352854416),(55, -10005684724572)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,2528712764343,0,20229702114744,[(119, 18988960501861),(95, 7236078330152),(63, -11673298845334)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨21,3746434118859,0,27258764307749,[(87, 15172276586058)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1033725475736,0,8269803805888,[(215, 18988960501861),(95, 17700989350401)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨23,2712708643123,0,21701669144984,[(215, 7236078330152),(119, 17700989350401)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(247, 21701669144984),(223, 8269803805888),(127, 20229702114744)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(24, 90, 261066826323799),(23, 18, -242520323938954),(22, 17, -97353982050513),(21, 4, -78811796592819),(20, 55, -1042909193307462),(19, 14, -440466691572357),(18, 13, -324610889020351),(17, 4, -139500902937051),(16, 28, -310893710363432),(15, 10, -225718352807250),(14, 2, -42849082969435),(13, 9, -97210446979156),(12, 4, -90512805738488),(11, 1, -22386391908822),(10, 9, -160163830997104),(9, 4, -106148620521811),(8, 1, -24648122206255),(7, 5, -86794950996528),(6, 2, -31312230578162),(5, 3, -79800323411474),(4, 1, -25487568336030),(3, 2, -47588482436900),(2, 1, -23428843154938),(1, 1, -23428843154938),(0, 1, -23430140001963)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,22,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,12,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,13,[]⟩,⟨39,8,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08347

namespace NOTTKernel.R08347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08347
